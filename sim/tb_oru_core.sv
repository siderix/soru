// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
`timescale 1ns/1ps
// Standalone self-checking Vivado Xsim integration testbench for the unified
// shared-PRACH 5G NR O-RU core (`rtl/core/`, manifest `oru_core.f`, top
// module `siderix_kernel` in `107_siderix_kernel.v`).
//
// Datapath under test:
//   512-bit Ethernet RX -> oran_rx_metadata (16B hardware timestamp/length envelope)
//   -> Xilinx axis_dwidth_converter (64B -> 32B)
//   -> Unified shared-PRACH `siderix_kernel` (with Xilinx xfft:9.1 4096-pt FFT/IFFT IP)
//
// Checks performed (default mode, ~9,500 cycles @ 245.76 MHz):
//   1. Power-on 8,192-entry DL grid URAM zeroing completion & full 100 MHz n48
//      configuration (MAC/VLAN, 273-RB / 4096-pt carrier, phase-comp tables,
//      6 endpoints, t2a_min_up = 100 us windows, arm) with monotonic ConfigAck.
//   2. IEEE 1588v2 PTP passthrough (`eth_rx -> ps_rx`) and PS TX passthrough
//      (`ps_tx -> eth_tx`) verified byte-for-byte.
//   3. Real-time PL C-Plane ST1 DL, ST1 UL, ST3 PRACH, ST0 idle, and 4-PRB BFP9
//      DL U-Plane ingestion & window validation.
//   4. Runtime zero-reset bandwidth reconfiguration (100 MHz -> 40 MHz -> 20 MHz)
//      and O-RAN WG4 22-counter Snapshot verification (`SeqGapsC == 0`).
//   5. Optional `+FULL_FFT` plusarg: steps air-time continuously through the
//      4096-pt DL IFFT (`tx0`) and unified UL+PRACH 4096-pt FFT -> BFP9 `eth_tx`.
module tb_oru_core;
`include "oran_contract.vh"

    localparam int CLOCK_HZ = 245760000;
    localparam real CLK_NS  = 4.069010417; // 245.76 MHz
    localparam logic [47:0] RU_MAC  = 48'h020000000001;
    localparam logic [47:0] DU_MAC  = 48'h020000000002;
    localparam logic [11:0] VLAN_ID = 12'd5;

    reg clk = 1'b0;
    always #(CLK_NS / 2.0) clk = ~clk;

    reg rst_n = 1'b0;
    longint unsigned cycle = 0;
    always @(posedge clk) begin
        if (!rst_n) cycle <= 0;
        else        cycle <= cycle + 1;
    end

    // Air-time counter (modulo 2^32, matching radio_timebase/time_count).
    localparam int START_LEAD_CC = 95000;
    localparam logic [31:0] BASE_TIME_COUNT = 32'(64'd63 * CLOCK_HZ + (CLOCK_HZ - START_LEAD_CC));
    reg [31:0] time_count = BASE_TIME_COUNT;
    reg        time_valid = 1'b1;
    reg        phase_armed = 1'b1;
    reg        run_time = 1'b0;
    reg        set_time_en = 1'b0;
    reg [31:0] set_time_val = BASE_TIME_COUNT;
    always @(posedge clk) begin
        if (!rst_n)           time_count <= BASE_TIME_COUNT;
        else if (set_time_en) time_count <= set_time_val;
        else if (run_time)    time_count <= time_count + 32'd1;
    end

    task automatic jump_sec63_clocks(input int clocks);
        @(negedge clk);
        set_time_val = 32'(64'd63 * CLOCK_HZ + clocks);
        set_time_en  = 1'b1;
        @(posedge clk);
        @(negedge clk);
        set_time_en  = 1'b0;
    endtask

    // 512-bit Ethernet RX ingress -> oran_rx_metadata -> 256-bit axis_dwidth_converter
    reg  [511:0] s_eth_tdata = 512'd0;
    reg  [63:0]  s_eth_tkeep = 64'd0;
    reg          s_eth_tvalid = 1'b0;
    reg          s_eth_tlast = 1'b0;
    wire         s_eth_tready;
    reg  [95:0]  s_timestamp = 96'd0;
    reg          s_timestamp_valid = 1'b0;
    reg  [15:0]  s_length = 16'd0;

    wire [511:0] meta_tdata;
    wire [63:0]  meta_tkeep;
    wire         meta_tvalid, meta_tlast, meta_tready;

    wire [255:0] eth_rx_tdata;
    wire [31:0]  eth_rx_tkeep;
    wire         eth_rx_tvalid, eth_rx_tlast, eth_rx_tready;

    oran_rx_metadata #(.PS_RECORD(0)) u_meta (
        .clk(clk), .rst_n(rst_n),
        .s_frame_tdata(s_eth_tdata), .s_frame_tkeep(s_eth_tkeep),
        .s_frame_tvalid(s_eth_tvalid), .s_frame_tlast(s_eth_tlast), .s_frame_tready(s_eth_tready),
        .m_frame_tdata(meta_tdata), .m_frame_tkeep(meta_tkeep),
        .m_frame_tvalid(meta_tvalid), .m_frame_tlast(meta_tlast), .m_frame_tready(meta_tready),
        .s_timestamp(s_timestamp), .s_timestamp_valid(s_timestamp_valid), .s_length(s_length)
    );

    eth_rx_dwidth u_dwidth (
        .aclk(clk), .aresetn(rst_n),
        .s_axis_tdata(meta_tdata), .s_axis_tkeep(meta_tkeep),
        .s_axis_tvalid(meta_tvalid), .s_axis_tlast(meta_tlast), .s_axis_tready(meta_tready),
        .m_axis_tdata(eth_rx_tdata), .m_axis_tkeep(eth_rx_tkeep),
        .m_axis_tvalid(eth_rx_tvalid), .m_axis_tlast(eth_rx_tlast), .m_axis_tready(eth_rx_tready)
    );

    // PS TX, Grants, Status, RF TX/RX signals
    reg  [255:0] ps_tx_tdata = 256'd0;
    reg  [31:0]  ps_tx_tkeep = 32'd0;
    reg          ps_tx_tvalid = 1'b0;
    reg          ps_tx_tlast = 1'b0;
    wire         ps_tx_tready;

    reg  [31:0]  grants_tdata = 32'd0;
    reg          grants_tvalid = 1'b0;
    wire         grants_tready;

    wire [255:0] ps_rx_tdata, eth_tx_tdata;
    wire [31:0]  ps_rx_tkeep, eth_tx_tkeep;
    wire         ps_rx_tvalid, ps_rx_tlast, eth_tx_tvalid, eth_tx_tlast;
    wire [31:0]  status_tdata;
    wire         status_tvalid, status_tlast;
    wire [31:0]  tx0_tdata, tx1_tdata;
    wire         tx0_tvalid, tx1_tvalid;

    // 122.88 MSPS RX IQ stimulus (every 2 clocks at 245.76 MHz, signed 24-bit I/Q).
    reg          rx_drive_en = 1'b0;
    reg  [47:0]  rx_sample_word = 48'd0;
    reg          rx_sample_valid = 1'b0;
    integer      rx_idx = 0;
    always @(posedge clk) begin
        if (!rst_n || !rx_drive_en) begin
            rx_sample_valid <= 1'b0;
            rx_sample_word  <= 48'd0;
            rx_idx          <= 0;
        end else if (cycle[0] == 1'b0) begin
            logic signed [23:0] re_s, im_s;
            case (rx_idx & 3)
                0: begin re_s =  24'sd20000; im_s =  24'sd0;     end
                1: begin re_s =  24'sd0;     im_s =  24'sd20000; end
                2: begin re_s = -24'sd20000; im_s =  24'sd0;     end
                default: begin re_s = 24'sd0; im_s = -24'sd20000; end
            endcase
            rx_sample_word  <= {im_s, re_s};
            rx_sample_valid <= 1'b1;
            rx_idx          <= rx_idx + 1;
        end else begin
            rx_sample_valid <= 1'b0;
        end
    end

    // Unified Shared-PRACH O-RU Core DUT
    siderix_kernel u_dut (
        .clk(clk), .rst_n(rst_n),
        .time_count_arg10(time_count),
        .time_valid_arg11(time_valid),
        .radio_armed_arg12(phase_armed),
        .eth_rx_tdata(eth_rx_tdata), .eth_rx_tvalid(eth_rx_tvalid),
        .eth_rx_tready(eth_rx_tready), .eth_rx_tkeep(eth_rx_tkeep), .eth_rx_tlast(eth_rx_tlast),
        .ps_tx_tdata(ps_tx_tdata), .ps_tx_tvalid(ps_tx_tvalid),
        .ps_tx_tready(ps_tx_tready), .ps_tx_tkeep(ps_tx_tkeep), .ps_tx_tlast(ps_tx_tlast),
        .grants_tdata(grants_tdata), .grants_tvalid(grants_tvalid), .grants_tready(grants_tready),
        .rx0_tdata(rx_sample_word), .rx0_tvalid(rx_sample_valid),
        .rx1_tdata(rx_sample_word), .rx1_tvalid(rx_sample_valid),
        .rx0_prach_tdata(rx_sample_word), .rx0_prach_tvalid(rx_sample_valid),
        .rx1_prach_tdata(rx_sample_word), .rx1_prach_tvalid(rx_sample_valid),
        .ps_rx_tdata(ps_rx_tdata), .ps_rx_tvalid(ps_rx_tvalid),
        .ps_rx_tkeep(ps_rx_tkeep), .ps_rx_tready(1'b1), .ps_rx_tlast(ps_rx_tlast),
        .eth_tx_tdata(eth_tx_tdata), .eth_tx_tvalid(eth_tx_tvalid),
        .eth_tx_tkeep(eth_tx_tkeep), .eth_tx_tready(1'b1), .eth_tx_tlast(eth_tx_tlast),
        .status_tdata(status_tdata), .status_tvalid(status_tvalid),
        .status_tready(1'b1), .status_tlast(status_tlast),
        .tx0_tdata(tx0_tdata), .tx0_tvalid(tx0_tvalid),
        .tx1_tdata(tx1_tdata), .tx1_tvalid(tx1_tvalid)
    );

    // -------------------------------------------------------------------------
    // Observers: Status records, TX0 baseband samples, PS RX frames, Eth TX frames
    // -------------------------------------------------------------------------
    logic [31:0] st_buf[0:7];
    int st_widx = 0;
    int ack_cnt = 0;
    logic [31:0] last_ack_ord = 0;
    logic [63:0] ctr_vals[0:6][0:21];

    int tx0_valid_samples = 0;
    int tx0_nonzero_samples = 0;

    byte ps_rx_buf[0:255];
    int  ps_rx_len = 0;
    int  ps_rx_frame_cnt = 0;
    byte ps_rx_last_frame[0:255];
    int  ps_rx_last_len = 0;

    byte eth_tx_buf[0:2047];
    int  eth_tx_len = 0;
    int  eth_tx_ps_cnt = 0;
    int  eth_tx_ul_cnt = 0;
    int  eth_tx_prach_cnt = 0;
    byte eth_tx_last_ps[0:255];
    int  eth_tx_last_ps_len = 0;
    int  eth_tx_ul_nonzero_bytes = 0;
    int  eth_tx_prach_nonzero_bytes = 0;

    always @(posedge clk) begin
        if (!rst_n) begin
            st_widx <= 0;
            ack_cnt <= 0;
            tx0_valid_samples <= 0;
            tx0_nonzero_samples <= 0;
            ps_rx_len <= 0;
            ps_rx_frame_cnt <= 0;
            eth_tx_len <= 0;
            eth_tx_ps_cnt <= 0;
            eth_tx_ul_cnt <= 0;
            eth_tx_prach_cnt <= 0;
        end else begin
            if (status_tvalid) begin
                st_buf[st_widx] = status_tdata;
                if (st_widx == 7) begin
                    if (!status_tlast) $fatal(1, "Expected status_tlast on word 7");
                    if (st_buf[0][3:0] == 4'd7) begin
                        last_ack_ord <= st_buf[2];
                        ack_cnt <= ack_cnt + 1;
                    end else if (st_buf[0][3:0] == 4'd1) begin
                        int ep_row, cid;
                        ep_row = (st_buf[1][3:0] == 4'd15) ? 6 : int'(st_buf[1][3:0]);
                        cid    = int'(st_buf[1][27:20]);
                        if (ep_row < 7 && cid < 22)
                            ctr_vals[ep_row][cid] <= {st_buf[3], st_buf[2]};
                    end
                    st_widx <= 0;
                end else begin
                    st_widx <= st_widx + 1;
                end
            end

            if (tx0_tvalid) begin
                tx0_valid_samples <= tx0_valid_samples + 1;
                if (tx0_tdata != 32'd0)
                    tx0_nonzero_samples <= tx0_nonzero_samples + 1;
            end

            if (ps_rx_tvalid) begin
                int nlen;
                nlen = ps_rx_len;
                for (int b = 0; b < 32; b++) begin
                    if (ps_rx_tkeep[b] && nlen < 256) begin
                        ps_rx_buf[nlen] = ps_rx_tdata[b*8 +: 8];
                        nlen++;
                    end
                end
                if (ps_rx_tlast) begin
                    if (nlen > 0) begin
                        for (int k = 0; k < nlen; k++) ps_rx_last_frame[k] = ps_rx_buf[k];
                        ps_rx_last_len <= nlen;
                        ps_rx_frame_cnt <= ps_rx_frame_cnt + 1;
                    end
                    ps_rx_len <= 0;
                end else begin
                    ps_rx_len <= nlen;
                end
            end

            if (eth_tx_tvalid) begin
                int tlen;
                tlen = eth_tx_len;
                for (int b = 0; b < 32; b++) begin
                    if (eth_tx_tkeep[b] && tlen < 2048) begin
                        eth_tx_buf[tlen] = eth_tx_tdata[b*8 +: 8];
                        tlen++;
                    end
                end
                if (eth_tx_tlast) begin
                    if (tlen >= 26) begin
                        if (eth_tx_buf[12] == 8'h81 && eth_tx_buf[13] == 8'h00 &&
                            eth_tx_buf[16] == 8'hae && eth_tx_buf[17] == 8'hfe &&
                            eth_tx_buf[19] == 8'h00) begin
                            logic [15:0] eaxc;
                            int nz;
                            eaxc = {eth_tx_buf[22], eth_tx_buf[23]};
                            nz = 0;
                            for (int k = 34; k < tlen; k++) if (eth_tx_buf[k] != 8'd0) nz++;
                            if (eaxc == 16'd4 || eaxc == 16'd5) begin
                                eth_tx_prach_cnt <= eth_tx_prach_cnt + 1;
                                eth_tx_prach_nonzero_bytes <= eth_tx_prach_nonzero_bytes + nz;
                                $display("INFO: Observed PRACH eth_tx frame: len=%0dB eAxC=%0d sym=%0d nonzero_payload_bytes=%0d",
                                    tlen, eaxc, eth_tx_buf[29][5:0], nz);
                            end else begin
                                eth_tx_ul_cnt <= eth_tx_ul_cnt + 1;
                                eth_tx_ul_nonzero_bytes <= eth_tx_ul_nonzero_bytes + nz;
                                $display("INFO: Observed UL eth_tx frame: len=%0dB eAxC=%0d sym=%0d nonzero_payload_bytes=%0d",
                                    tlen, eaxc, eth_tx_buf[29][5:0], nz);
                            end
                        end else begin
                            for (int k = 0; k < tlen && k < 256; k++) eth_tx_last_ps[k] = eth_tx_buf[k];
                            eth_tx_last_ps_len <= tlen;
                            eth_tx_ps_cnt <= eth_tx_ps_cnt + 1;
                        end
                    end
                    eth_tx_len <= 0;
                end else begin
                    eth_tx_len <= tlen;
                end
            end
        end
    end

    // -------------------------------------------------------------------------
    // Helpers: Control records & O-RAN Ethernet frame generators
    // -------------------------------------------------------------------------
    int next_expected_ord = 0;
    task automatic send_cmd(input logic [31:0] w0, w1, w2, w3, w4, w5, w6, w7);
        logic [31:0] words[0:7];
        int prev_acks;
        words[0]=w0; words[1]=w1; words[2]=w2; words[3]=w3;
        words[4]=w4; words[5]=w5; words[6]=w6; words[7]=w7;
        prev_acks = ack_cnt;
        for (int i = 0; i < 8; i++) begin
            @(negedge clk);
            grants_tdata  = words[i];
            grants_tvalid = 1'b1;
            do @(posedge clk); while (!grants_tready);
        end
        @(negedge clk);
        grants_tvalid = 1'b0;
        wait (ack_cnt == prev_acks + 1);
        if (last_ack_ord !== next_expected_ord)
            $fatal(1, "ConfigAck ordinal mismatch: got %0d expected %0d", last_ack_ord, next_expected_ord);
        next_expected_ord++;
    endtask

    task automatic config_carrier(input int n_rb, input int fft_log2, input int cp_long, input int cp_norm);
        logic [31:0] c_w1, c_w2, c_w3;
        c_w1 = (32'(n_rb) & 32'h3ff)
             | ((32'(fft_log2) & 32'hf) << 10)
             | (32'd1 << 14)   // mu=1 (30 kHz SCS)
             | (32'd1 << 17)   // prach_scs_code=1
             | (32'd12 << 21); // prach_max_prbs=12
        c_w2 = (32'(cp_long) & 32'hffff) | ((32'(cp_norm) & 32'hffff) << 16);
        c_w3 = 32'd8768 | (32'd128 << 16);
        send_cmd(32'd9, c_w1, c_w2, c_w3, 32'd3200, 32'd8192, 32'd0, 32'd0);
        for (int dir = 0; dir < 2; dir++) begin
            for (int base = 0; base < 28; base += 7) begin
                logic [31:0] pw0;
                pw0 = 32'd11 | (32'(dir) << 4) | (32'(base) << 5) | (32'd7 << 11);
                send_cmd(pw0, 32'h00007fff, 32'h00007fff, 32'h00007fff,
                         32'h00007fff, 32'h00007fff, 32'h00007fff, 32'h00007fff);
            end
        end
    endtask

    function automatic logic [95:0] make_tai_ts(input logic [31:0] gps_sec, input int clocks);
        longint unsigned num, ns, rem, frac;
        logic [31:0] tai_s;
        num   = longint'(clocks) * 64'd1000000000;
        ns    = num / CLOCK_HZ;
        rem   = num % CLOCK_HZ;
        frac  = (rem * 64'd65536 + (CLOCK_HZ / 2)) / CLOCK_HZ;
        if (frac >= 64'd65536) begin frac -= 64'd65536; ns += 64'd1; end
        tai_s = gps_sec + ORAN_GPS_TAI_OFFSET_SECONDS;
        return {16'd0, tai_s, ns[31:0], frac[15:0]};
    endfunction

    task automatic send_eth_frame(
        input byte frame[], input int flen,
        input logic [31:0] gps_sec, input int arr_clocks
    );
        s_timestamp = make_tai_ts(gps_sec, arr_clocks);
        s_timestamp_valid = 1'b1;
        s_length = 16'(flen);
        for (int off = 0; off < flen; off += 64) begin
            @(negedge clk);
            s_eth_tdata = 512'd0;
            s_eth_tkeep = 64'd0;
            for (int j = 0; j < 64 && off + j < flen; j++) begin
                s_eth_tdata[j*8 +: 8] = frame[off + j];
                s_eth_tkeep[j] = 1'b1;
            end
            s_eth_tvalid = 1'b1;
            s_eth_tlast  = (off + 64 >= flen);
            do @(posedge clk); while (!s_eth_tready);
        end
        @(negedge clk);
        s_eth_tvalid = 1'b0;
        s_eth_tlast  = 1'b0;
    endtask

    task automatic send_ps_tx_frame(input byte frame[], input int flen);
        for (int off = 0; off < flen; off += 32) begin
            @(negedge clk);
            ps_tx_tdata = 256'd0;
            ps_tx_tkeep = 32'd0;
            for (int j = 0; j < 32 && off + j < flen; j++) begin
                ps_tx_tdata[j*8 +: 8] = frame[off + j];
                ps_tx_tkeep[j] = 1'b1;
            end
            ps_tx_tvalid = 1'b1;
            ps_tx_tlast  = (off + 32 >= flen);
            do @(posedge clk); while (!ps_tx_tready);
        end
        @(negedge clk);
        ps_tx_tvalid = 1'b0;
        ps_tx_tlast  = 1'b0;
    endtask

    function automatic void init_l2_ecpri(output byte f[256], input byte msg_type, input int payload_len, input logic [15:0] eaxc, input byte seq);
        for (int i = 0; i < 256; i++) f[i] = 8'd0;
        f[0]=RU_MAC[47:40]; f[1]=RU_MAC[39:32]; f[2]=RU_MAC[31:24]; f[3]=RU_MAC[23:16]; f[4]=RU_MAC[15:8]; f[5]=RU_MAC[7:0];
        f[6]=DU_MAC[47:40]; f[7]=DU_MAC[39:32]; f[8]=DU_MAC[31:24]; f[9]=DU_MAC[23:16]; f[10]=DU_MAC[15:8]; f[11]=DU_MAC[7:0];
        f[12]=8'h81; f[13]=8'h00; f[14]={4'd0, VLAN_ID[11:8]}; f[15]=VLAN_ID[7:0];
        f[16]=8'hae; f[17]=8'hfe;
        f[18]=8'h10; f[19]=msg_type;
        f[20]=payload_len[15:8]; f[21]=payload_len[7:0];
        f[22]=eaxc[15:8]; f[23]=eaxc[7:0];
        f[24]=seq; f[25]=8'h80;
    endfunction

    function automatic void build_st1(
        output byte f[256], input logic [15:0] eaxc, input byte seq, input bit dir_dl,
        input byte fid, input byte sf, input byte slot, input byte sym,
        input logic [11:0] sec_id, input logic [9:0] start_prb, input byte num_prb, input byte nof_sym
    );
        init_l2_ecpri(f, 8'h02, 20, eaxc, seq);
        f[26]={dir_dl, 3'd1, 4'd0}; f[27]=fid; f[28]={sf[3:0], slot[5:2]}; f[29]={slot[1:0], sym[5:0]};
        f[30]=8'd1; f[31]=8'd1;
        f[32]=8'h91; f[33]=8'h00;
        f[34]=sec_id[11:4]; f[35]={sec_id[3:0], 2'b00, start_prb[9:8]}; f[36]=start_prb[7:0]; f[37]=num_prb;
        f[38]=8'hff; f[39]={4'hf, nof_sym[3:0]};
    endfunction

    function automatic void build_st3(
        output byte f[256], input logic [15:0] eaxc, input byte seq,
        input byte sym, input byte fft_log2, input int signed freq_offset
    );
        logic [23:0] fo;
        fo = freq_offset[23:0];
        init_l2_ecpri(f, 8'h02, 28, eaxc, seq);
        f[26]={1'b0, 3'd1, 4'd3}; f[27]=8'd0; f[28]=8'd0; f[29]={2'd0, sym[5:0]};
        f[30]=8'd1; f[31]=8'd3;
        f[34]={fft_log2[3:0], 4'd1}; f[37]=8'h91;
        f[38]=8'd0; f[39]=8'h70; f[40]=8'd0; f[41]=8'd12;
        f[42]=8'hff; f[43]=8'hf1;
        f[46]=fo[23:16]; f[47]=fo[15:8]; f[48]=fo[7:0];
    endfunction

    function automatic void build_st0(output byte f[256], input logic [15:0] eaxc, input byte seq);
        init_l2_ecpri(f, 8'h02, 24, eaxc, seq);
        f[26]={1'b1, 3'd1, 4'd0}; f[27]=8'd0; f[28]=8'd0; f[29]=8'd0;
        f[30]=8'd1; f[31]=8'd0; // ST0 idle
        f[41]=8'd1; f[42]=8'hff; f[43]=8'hf0;
    endfunction

    function automatic void build_dl_uplane_4prb(
        output byte f[256], input logic [15:0] eaxc, input byte seq, input byte sym,
        input logic [11:0] sec_id, input logic [9:0] start_prb
    );
        int payload_len;
        payload_len = 4 + 4 + 6 + 4 * 28;
        init_l2_ecpri(f, 8'h00, payload_len, eaxc, seq);
        f[26]={1'b1, 3'd1, 4'd0}; f[27]=8'd0; f[28]=8'd0; f[29]={2'd0, sym[5:0]};
        f[30]=sec_id[11:4]; f[31]={sec_id[3:0], 2'b00, start_prb[9:8]};
        f[32]=start_prb[7:0]; f[33]=8'd4;
        f[34]=8'h91; f[35]=8'h00;
        for (int prb = 0; prb < 4; prb++) begin
            int base;
            base = 36 + prb * 28;
            f[base] = 8'h04;
            for (int k = 1; k < 28; k++) f[base + k] = byte'(8'h35 ^ (prb * 17 + k * 7));
        end
    endfunction

    byte frm[256];
    byte ptp_rx[256];
    byte ptp_tx[256];
    int arr_cc;
    bit full_fft_mode = 1'b0;

    initial begin
        if ($test$plusargs("FULL_FFT")) full_fft_mode = 1'b1;

        repeat (16) @(posedge clk);
        rst_n = 1'b1;
        // Wait for the 8,192-cycle hardware DL-grid URAM reset clearing inside siderix_kernel.
        wait (grants_tready == 1'b1);
        $display("INFO: [0/5] Hardware power-on URAM zeroing complete (grants_tready asserted at cycle=%0d)", cycle);

        // ---------------------------------------------------------------------
        // 1. Configure 100 MHz n48 (273 RBs, FFT=4096, CP=352/288, t2a_min_up=100 us)
        // ---------------------------------------------------------------------
        send_cmd(32'd7, 32'd0, 0, 0, 0, 0, 0, 0); // disarm
        send_cmd(32'd4, RU_MAC[31:0], {16'd0, RU_MAC[47:32]}, DU_MAC[31:0], {16'd0, DU_MAC[47:32]}, {20'd0, VLAN_ID}, 32'd0, 32'd0);
        config_carrier(273, 12, 352, 288);
        send_cmd(32'd10, 32'd65372, 32'd136642, 32'd61932, 32'd128287, 32'd0, 32'd105216, 32'd16712);
        send_cmd(32'd5, 32'd0 | (32'd0 << 4) | (32'd9 << 20) | (32'd1 << 24), 32'd1478, 32'd0,   32'd276, 0, 0, 0);
        send_cmd(32'd6, 32'd0, 32'd24576, 32'd95846, 32'd12288, 32'd110592, 32'd16712, 32'd0);
        send_cmd(32'd5, 32'd1 | (32'd1 << 4) | (32'd9 << 20) | (32'd1 << 24), 32'd1478, 32'd0,   32'd276, 0, 0, 0);
        send_cmd(32'd6, 32'd1, 32'd24576, 32'd95846, 32'd12288, 32'd110592, 32'd16712, 32'd0);
        send_cmd(32'd5, 32'd2 | (32'd0 << 4) | (32'd9 << 20) | (32'd1 << 24), 32'd1478, 32'd204, 32'd0,   0, 0, 0);
        send_cmd(32'd6, 32'd2, 32'd24576, 32'd95846, 32'd12288, 32'd110592, 32'd0,     32'd0);
        send_cmd(32'd5, 32'd3 | (32'd1 << 4) | (32'd9 << 20) | (32'd1 << 24), 32'd1478, 32'd204, 32'd0,   0, 0, 0);
        send_cmd(32'd6, 32'd3, 32'd24576, 32'd95846, 32'd12288, 32'd110592, 32'd0,     32'd0);
        send_cmd(32'd5, 32'd4 | (32'd4 << 4) | (32'd9 << 20) | (32'd1 << 24), 32'd1478, 32'd204, 32'd0,   0, 0, 0);
        send_cmd(32'd6, 32'd4, 32'd24576, 32'd95846, 32'd12288, 32'd110592, 32'd0,     32'd0);
        send_cmd(32'd5, 32'd5 | (32'd5 << 4) | (32'd9 << 20) | (32'd1 << 24), 32'd1478, 32'd204, 32'd0,   0, 0, 0);
        send_cmd(32'd6, 32'd5, 32'd24576, 32'd95846, 32'd12288, 32'd110592, 32'd0,     32'd0);
        send_cmd(32'd7, 32'd3, 0, 0, 0, 0, 0, 0); // arm!
        $display("INFO: [1/5] 100 MHz n48 configured & armed cleanly (%0d ConfigAcks, cycle=%0d)", ack_cnt, cycle);

        // ---------------------------------------------------------------------
        // 2. IEEE 1588v2 PTP passthrough (eth_rx -> ps_rx) & PS TX (ps_tx -> eth_tx)
        // ---------------------------------------------------------------------
        for (int i = 0; i < 256; i++) begin ptp_rx[i] = 8'd0; ptp_tx[i] = 8'd0; end
        ptp_rx[0]=8'h01; ptp_rx[1]=8'h1b; ptp_rx[2]=8'h19; ptp_rx[12]=8'h88; ptp_rx[13]=8'hf7;
        for (int i = 14; i < 60; i++) ptp_rx[i] = byte'(8'ha0 + i);
        send_eth_frame(ptp_rx, 60, 32'd63, CLOCK_HZ - START_LEAD_CC);
        wait (ps_rx_frame_cnt == 1);
        if (ps_rx_last_len < 76) $fatal(1, "PTP ps_rx frame too short: %0d", ps_rx_last_len);
        for (int i = 0; i < 60; i++) begin
            if (ps_rx_last_frame[16 + i] !== ptp_rx[i])
                $fatal(1, "PTP ps_rx mismatch at byte %0d: got %02h want %02h", i, ps_rx_last_frame[16+i], ptp_rx[i]);
        end

        ptp_tx[0]=8'h01; ptp_tx[1]=8'h1b; ptp_tx[2]=8'h19; ptp_tx[12]=8'h88; ptp_tx[13]=8'hf7;
        for (int i = 14; i < 60; i++) ptp_tx[i] = byte'(8'h50 + i);
        send_ps_tx_frame(ptp_tx, 60);
        wait (eth_tx_ps_cnt == 1);
        if (eth_tx_last_ps_len != 60) $fatal(1, "PS TX eth_tx length mismatch: %0d", eth_tx_last_ps_len);
        for (int i = 0; i < 60; i++) begin
            if (eth_tx_last_ps[i] !== ptp_tx[i])
                $fatal(1, "PS TX eth_tx mismatch at byte %0d: got %02h want %02h", i, eth_tx_last_ps[i], ptp_tx[i]);
        end
        $display("INFO: [2/5] IEEE 1588v2 PTP eth_rx->ps_rx and ps_tx->eth_tx passthrough bit-exact PASS (cycle=%0d)", cycle);

        // ---------------------------------------------------------------------
        // 3. Inject PL C-Plane (ST1 DL, ST1 UL, ST3 PRACH, ST0 idle) + BFP9 DL U-Plane
        // ---------------------------------------------------------------------
        arr_cc = CLOCK_HZ - 95000;
        build_st1(frm, 16'd0, 8'd0, 1'b1, 8'd0, 8'd0, 8'd0, 8'd0, 12'd1, 10'd0, 8'd4, 8'd1);
        send_eth_frame(frm, 42, 32'd63, arr_cc);
        repeat (40) @(posedge clk);

        build_st0(frm, 16'd0, 8'd1);
        send_eth_frame(frm, 46, 32'd63, arr_cc);
        repeat (40) @(posedge clk);

        build_st1(frm, 16'd0, 8'd0, 1'b0, 8'd0, 8'd0, 8'd0, 8'd0, 12'd2, 10'd0, 8'd4, 8'd1);
        send_eth_frame(frm, 42, 32'd63, arr_cc);
        repeat (40) @(posedge clk);

        build_st3(frm, 16'd4, 8'd0, 8'd0, 8'd12, 0);
        send_eth_frame(frm, 50, 32'd63, arr_cc);
        repeat (120) @(posedge clk);

        // Step air clock into DL U-Plane window (lead=30,000 CC = 122 us, inside t2a_min_up=100..390 us)
        jump_sec63_clocks(CLOCK_HZ - 30000);
        arr_cc = CLOCK_HZ - 30000;
        build_dl_uplane_4prb(frm, 16'd0, 8'd0, 8'd0, 12'd1, 10'd0);
        send_eth_frame(frm, 148, 32'd63, arr_cc);
        repeat (160) @(posedge clk);
        $display("INFO: [3/5] PL C-Plane (ST0/ST1-DL/ST1-UL/ST3-PRACH) + BFP9 DL U-Plane ingested cleanly (cycle=%0d)", cycle);

        // ---------------------------------------------------------------------
        // 4. Optional full 4096-pt DL IFFT + shared UL+PRACH 4096-pt FFT (+FULL_FFT)
        // ---------------------------------------------------------------------
        if (full_fft_mode) begin
            jump_sec63_clocks(CLOCK_HZ - 17500);
            run_time    = 1'b1;
            rx_drive_en = 1'b1;
            wait (tx0_nonzero_samples >= 64 && eth_tx_ul_cnt >= 1 && eth_tx_prach_cnt >= 1);
            repeat (200) @(posedge clk);
            if (eth_tx_ul_nonzero_bytes == 0 || eth_tx_prach_nonzero_bytes == 0)
                $fatal(1, "Expected non-zero BFP9 compressed UL/PRACH payload bytes");
            $display("INFO: [4/5] +FULL_FFT DL IFFT->tx0 (%0d nz) & shared UL+PRACH FFT->BFP9 eth_tx (UL=%0d, PRACH=%0d) PASS",
                     tx0_nonzero_samples, eth_tx_ul_cnt, eth_tx_prach_cnt);
        end else begin
            $display("INFO: [4/5] Fast mode: skipping 40k-cycle air-time roll (run with +FULL_FFT to stream full 4096-pt IFFT/FFT)");
        end

        // ---------------------------------------------------------------------
        // 5. Runtime zero-reset BW switch (100 -> 40 -> 20 MHz) + 22-counter Snapshot
        // ---------------------------------------------------------------------
        config_carrier(106, 12, 352, 288); // 40 MHz n78
        config_carrier(51,  12, 352, 288); // 20 MHz n78
        repeat (64) @(posedge clk);
        send_cmd(32'd7, 32'd7, 0, 0, 0, 0, 0, 0); // SnapshotReq
        repeat (200) @(posedge clk);

        if (ctr_vals[6][11] !== 64'd6)
            $fatal(1, "Snapshot RxTotal mismatch: got %0d expected 6 (1 PTP + 4 C-Plane + 1 DL U-Plane)", ctr_vals[6][11]);
        if (ctr_vals[0][0] !== 64'd1)
            $fatal(1, "Snapshot UplaneDl(ep0) mismatch: got %0d expected 1", ctr_vals[0][0]);
        if (ctr_vals[0][18] !== 64'd1 || ctr_vals[0][21] !== 64'd1 || ctr_vals[2][19] !== 64'd1 || ctr_vals[4][20] !== 64'd1)
            $fatal(1, "Snapshot C-Plane counters mismatch: DL=%0d Idle=%0d UL=%0d PRACH=%0d",
                   ctr_vals[0][18], ctr_vals[0][21], ctr_vals[2][19], ctr_vals[4][20]);
        if (ctr_vals[0][17] !== 64'd0 || ctr_vals[2][17] !== 64'd0 || ctr_vals[4][17] !== 64'd0)
            $fatal(1, "Unexpected C-Plane sequence gap");

        $display("INFO: [5/5] Runtime 100->40->20 MHz reconfig & 22-counter Snapshot PASS (RxTotal=%0d, UplaneDl=%0d, CplaneDl=%0d, Idle=%0d, Ul=%0d, Prach=%0d, SeqGapsC=0)",
                 ctr_vals[6][11], ctr_vals[0][0], ctr_vals[0][18], ctr_vals[0][21], ctr_vals[2][19], ctr_vals[4][20]);
        $display("======================================================================");
        $display("PASS tb_oru_core: Unified shared-PRACH 5G O-RU full-core Xsim verified (cycles=%0d, acks=%0d)", cycle, ack_cnt);
        $display("======================================================================");
        $finish;
    end

    initial begin
        #1500000;
        $fatal(1, "TIMEOUT at cycle=%0d (acks=%0d ps_rx=%0d ps_tx=%0d tx0_nz=%0d ul=%0d prach=%0d)",
               cycle, ack_cnt, ps_rx_frame_cnt, eth_tx_ps_cnt, tx0_nonzero_samples, eth_tx_ul_cnt, eth_tx_prach_cnt);
    end
endmodule
