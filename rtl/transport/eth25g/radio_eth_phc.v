// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
`timescale 1ns/1ps

// Radio-domain PHC and software queues. No input registers; CSR read data,
// ptp_clock and FIFO heads are output registers. Only this module owns time CDC.
// Word writes ignore byte strobes, as radio_eth_csr does. IRQ_STATUS is level:
// W1C cannot clear a nonempty queue; pop its entries to clear the source.
// EXTTS: PPS pin -> two XPM synchronizer stages -> rising-edge capture.
// Fixed latency is 2 radio clocks from the first sampling edge to capture,
// plus 0..1 clock asynchronous sampling uncertainty; calibrate out the 2 clocks.
module radio_eth_phc #(parameter integer CLOCK_HZ = 245760000)(
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF s_axi, ASSOCIATED_RESET rst_n" *)
    input wire clk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *) input wire rst_n,
    input wire [15:0] s_axi_awaddr, s_axi_araddr,
    input wire [2:0] s_axi_awprot, s_axi_arprot,
    input wire s_axi_awvalid, s_axi_wvalid, s_axi_bready, s_axi_arvalid, s_axi_rready,
    input wire [31:0] s_axi_wdata,
    input wire [3:0] s_axi_wstrb,
    output wire s_axi_awready, s_axi_wready, s_axi_bvalid, s_axi_arready, s_axi_rvalid,
    output wire [1:0] s_axi_bresp, s_axi_rresp,
    output wire [31:0] s_axi_rdata,
    (* X_INTERFACE_INFO = "xilinx.com:signal:interrupt:1.0 irq INTERRUPT" *)
    (* X_INTERFACE_PARAMETER = "SENSITIVITY LEVEL_HIGH" *) output wire irq,
    input wire pps_in,
    output wire second, time_step,
    output wire [47:0] second_seconds,
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 rx_clk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_RESET rx_rst" *) input wire rx_clk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rx_rst RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_HIGH" *) input wire rx_rst,
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 tx_clk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_RESET tx_rst" *) input wire tx_clk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 tx_rst RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_HIGH" *) input wire tx_rst,
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 sample_clk CLK" *) input wire sample_clk,
    output wire [95:0] rx_ptp_time, tx_ptp_time,
    output wire rx_ptp_locked, tx_ptp_locked,
    input wire [27:0] tx_event_id,
    input wire [95:0] tx_event_ts,
    input wire tx_event_valid, tx_join_error
);
    `include "oran_contract.vh"
    function [63:0] gcd(input [63:0] a, b);
        reg [63:0] remainder;
        begin
            while (b != 0) begin remainder = a % b; a = b; b = remainder; end
            gcd = a;
        end
    endfunction
    // Round the 32-bit fractional period up and subtract its rational residue:
    // at 245.76 MHz the drift is -one 2^-32 ns unit every three clocks.
    localparam [63:0] SCALE = 64'd1000000000 << 32;
    localparam [63:0] PERIOD = CLOCK_HZ > 0 ? (SCALE + CLOCK_HZ - 1) / CLOCK_HZ : 0;
    localparam [63:0] RESIDUE = CLOCK_HZ > 0 ? SCALE % CLOCK_HZ : 0;
    localparam [63:0] DIVISOR = gcd(RESIDUE, CLOCK_HZ);
    localparam [63:0] DRIFT = RESIDUE == 0 ? 0 : (CLOCK_HZ - RESIDUE) / DIVISOR;
    localparam [63:0] RATE = RESIDUE == 0 ? 1 : CLOCK_HZ / DIVISOR;
    initial begin
        if (CLOCK_HZ <= 0 || RATE > 65535 || DRIFT > 32'hffffffff)
            $fatal(1, "CLOCK_HZ cannot be represented by ptp_clock period/drift");
    end
    reg written, read;
    reg [31:0] value;
    wire writing = s_axi_awvalid && s_axi_wvalid && (!written || s_axi_bready);
    wire reading = s_axi_arvalid && (!read || s_axi_rready);
    assign s_axi_awready = writing;
    assign s_axi_wready = writing;
    assign s_axi_bvalid = written;
    assign s_axi_bresp = 0;
    assign s_axi_arready = reading;
    assign s_axi_rvalid = read;
    assign s_axi_rresp = 0;
    assign s_axi_rdata = value;
    reg [95:0] snapshot, set_time;
    reg [31:0] pending_period_fns, period_fns, period_ns, adj_fns, adj_ns;
    reg [15:0] adj_count;
    reg [1:0] irq_enable;
    wire [95:0] time_now;
    wire adj_active;
    // Vivado evaluates the pinned INC_NS_WIDTH's unsized powers at 32 bits.
    // A 31-bit drift operand keeps a 31-bit ns increment (covering the TOD
    // single-second carry), while period and signed offset operands stay 32-bit.
    ptp_clock #(.FNS_WIDTH(32), .PERIOD_NS_WIDTH(32), .OFFSET_NS_WIDTH(32), .DRIFT_NS_WIDTH(31),
        .PERIOD_NS(PERIOD[63:32]), .PERIOD_FNS(PERIOD[31:0]),
        .DRIFT_NS(RESIDUE == 0 ? 0 : -1), .DRIFT_FNS(-DRIFT), .DRIFT_RATE(RATE)) clock (
        .clk(clk), .rst(!rst_n),
        .input_ts_96({s_axi_wdata[15:0], set_time[79:0]}),
        .input_ts_96_valid(writing && s_axi_awaddr == ORAN_PHC_REG_SET_SEC_H),
        .input_ts_64(64'd0), .input_ts_64_valid(1'b0),
        .input_period_ns(s_axi_wdata), .input_period_fns(pending_period_fns),
        .input_period_valid(writing && s_axi_awaddr == ORAN_PHC_REG_PERIOD_NS),
        .input_adj_ns(adj_ns), .input_adj_fns(adj_fns), .input_adj_count(s_axi_wdata[15:0]),
        .input_adj_valid(writing && s_axi_awaddr == ORAN_PHC_REG_ADJ_COUNT), .input_adj_active(adj_active),
        .input_drift_ns(31'd0), .input_drift_fns(32'd0), .input_drift_rate(16'd0),
        .input_drift_valid(1'b0), .output_ts_96(time_now), .output_ts_64(),
        .output_ts_step(time_step), .output_pps(second));
    // Combinational projection of ptp_clock's registered rollover outputs.
    assign second_seconds = time_now[95:48];
    wire pps_sync;
    reg pps_previous;
    xpm_cdc_single #(.DEST_SYNC_FF(2), .INIT_SYNC_FF(1), .SRC_INPUT_REG(0))
        pps_cdc (.src_clk(1'b0), .src_in(pps_in), .dest_clk(clk), .dest_out(pps_sync));
    wire pps_edge = pps_sync && !pps_previous;
    // The board combines radio and control reset. Publish one registered
    // request, including when the radio clock stops, to both Ethernet clocks.
    reg ethernet_reset_request = 1'b1;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) ethernet_reset_request <= 1'b1;
        else ethernet_reset_request <= 1'b0;
    end
    wire rx_reset, tx_reset;
    xpm_cdc_sync_rst #(.DEST_SYNC_FF(2), .INIT(1), .INIT_SYNC_FF(1))
        rx_reset_cdc (.src_rst(ethernet_reset_request), .dest_clk(rx_clk), .dest_rst(rx_reset));
    xpm_cdc_sync_rst #(.DEST_SYNC_FF(2), .INIT(1), .INIT_SYNC_FF(1))
        tx_reset_cdc (.src_rst(ethernet_reset_request), .dest_clk(tx_clk), .dest_rst(tx_reset));
    ptp_clock_cdc rx_time (.input_clk(clk), .input_rst(!rst_n),
        .output_clk(rx_clk), .output_rst(rx_rst | rx_reset), .sample_clk(sample_clk),
        .input_ts(time_now), .input_ts_step(time_step), .output_ts(rx_ptp_time),
        .output_ts_step(), .output_pps(), .locked(rx_ptp_locked));
    ptp_clock_cdc tx_time (.input_clk(clk), .input_rst(!rst_n),
        .output_clk(tx_clk), .output_rst(tx_rst | tx_reset), .sample_clk(sample_clk),
        .input_ts(time_now), .input_ts_step(time_step), .output_ts(tx_ptp_time),
        .output_ts_step(), .output_pps(), .locked(tx_ptp_locked));
    wire rx_cdc_locked, tx_cdc_locked, join_error;
    xpm_cdc_single #(.DEST_SYNC_FF(2), .INIT_SYNC_FF(1), .SRC_INPUT_REG(1))
        rx_lock_cdc (.src_clk(rx_clk), .src_in(rx_ptp_locked), .dest_clk(clk), .dest_out(rx_cdc_locked));
    xpm_cdc_single #(.DEST_SYNC_FF(2), .INIT_SYNC_FF(1), .SRC_INPUT_REG(1))
        tx_lock_cdc (.src_clk(tx_clk), .src_in(tx_ptp_locked), .dest_clk(clk), .dest_out(tx_cdc_locked));
    xpm_cdc_single #(.DEST_SYNC_FF(2), .INIT_SYNC_FF(1), .SRC_INPUT_REG(0))
        error_cdc (.src_clk(tx_clk), .src_in(tx_join_error), .dest_clk(clk), .dest_out(join_error));

    // XPM's minimum async depth is 16. Drain continuously, even if software's
    // depth-8 TXTS queue is full; its overflow is therefore owned by clk.
    wire [123:0] event_out;
    wire event_empty, event_full, event_wr_busy, event_rd_busy;
    wire event_take = !event_empty && !event_rd_busy;
    wire event_write = tx_event_valid && tx_ptp_locked && !event_wr_busy;
    xpm_fifo_async #(.CDC_SYNC_STAGES(2), .FIFO_MEMORY_TYPE("distributed"),
        .FIFO_WRITE_DEPTH(16), .WRITE_DATA_WIDTH(124), .READ_DATA_WIDTH(124),
        .READ_MODE("fwft"), .FIFO_READ_LATENCY(0), .USE_ADV_FEATURES("0000"),
        .RD_DATA_COUNT_WIDTH(1), .WR_DATA_COUNT_WIDTH(1), .SIM_ASSERT_CHK(1))
        events (.rst(tx_rst | tx_reset), .wr_clk(tx_clk), .wr_en(event_write && !event_full),
            .din({tx_event_id, tx_event_ts}), .full(event_full), .wr_rst_busy(event_wr_busy),
            .rd_clk(clk), .rd_en(event_take), .dout(event_out), .empty(event_empty),
            .rd_rst_busy(event_rd_busy), .sleep(1'b0), .injectsbiterr(1'b0), .injectdbiterr(1'b0));
    // The transport emits at most one event per minimum-size Ethernet frame;
    // the radio domain drains faster than that. Overflow here is an invariant
    // violation, not an alternative timestamp path.
    // synthesis translate_off
    always @(posedge tx_clk) if (event_write && event_full) $fatal(1, "TXTS CDC overflow");
    // synthesis translate_on
    reg [95:0] extts [0:3];
    reg [123:0] txts [0:7];
    reg [1:0] ext_wr, ext_rd;
    reg [2:0] tx_wr, tx_rd, ext_count;
    reg [3:0] tx_count;
    reg ext_overflow, tx_overflow, tx_error;
    wire ext_pop = reading && s_axi_araddr == ORAN_PHC_REG_EXTTS_SEC_H && ext_count != 0;
    wire tx_pop = reading && s_axi_araddr == ORAN_PHC_REG_TXTS_SEC_H && tx_count != 0;
    wire ext_push = pps_edge && (ext_count < 4 || ext_pop);
    wire tx_push = event_take && (tx_count < 8 || tx_pop);
    wire [95:0] ext_head = ext_count != 0 ? extts[ext_rd] : 96'd0;
    wire [123:0] tx_head = tx_count != 0 ? txts[tx_rd] : 124'd0;
    wire [1:0] irq_status = ((ext_count != 0) << ORAN_PHC_IRQ_EXTTS_LSB) |
                            ((tx_count != 0) << ORAN_PHC_IRQ_TXTS_LSB);
    assign irq = |(irq_status & irq_enable);
    always @(posedge clk) begin
        if (!rst_n) begin
            written <= 0; read <= 0; value <= 0; snapshot <= 0; set_time <= 0; pps_previous <= 0;
            pending_period_fns <= PERIOD[31:0]; period_fns <= PERIOD[31:0]; period_ns <= PERIOD[63:32];
            adj_fns <= 0; adj_ns <= 0; adj_count <= 0; irq_enable <= 0;
            ext_wr <= 0; ext_rd <= 0; ext_count <= 0; ext_overflow <= 0;
            tx_wr <= 0; tx_rd <= 0; tx_count <= 0; tx_overflow <= 0; tx_error <= 0;
        end else begin
            pps_previous <= pps_sync;
            if (ext_push) begin extts[ext_wr] <= time_now; ext_wr <= ext_wr + 1'b1; end
            if (ext_pop) ext_rd <= ext_rd + 1'b1;
            ext_count <= ext_count + ext_push - ext_pop;
            if (reading && s_axi_araddr == ORAN_PHC_REG_EXTTS_STATUS && ext_count == 0) ext_overflow <= 0;
            if (pps_edge && !ext_push) ext_overflow <= 1;
            if (tx_push) begin txts[tx_wr] <= event_out; tx_wr <= tx_wr + 1'b1; end
            if (tx_pop) tx_rd <= tx_rd + 1'b1;
            tx_count <= tx_count + tx_push - tx_pop;
            if (reading && s_axi_araddr == ORAN_PHC_REG_TXTS_STATUS && tx_count == 0) tx_overflow <= 0;
            if (event_take && !tx_push) tx_overflow <= 1;
            if (join_error) tx_error <= 1;
            if (writing) begin
                written <= 1;
                case (s_axi_awaddr)
                    ORAN_PHC_REG_SET_FNS: set_time[15:0] <= s_axi_wdata[15:0];
                    ORAN_PHC_REG_SET_NS: set_time[47:16] <= s_axi_wdata;
                    ORAN_PHC_REG_SET_SEC_L: set_time[79:48] <= s_axi_wdata;
                    ORAN_PHC_REG_SET_SEC_H: set_time[95:80] <= s_axi_wdata[15:0];
                    ORAN_PHC_REG_PERIOD_FNS: pending_period_fns <= s_axi_wdata;
                    ORAN_PHC_REG_PERIOD_NS: begin period_ns <= s_axi_wdata; period_fns <= pending_period_fns; end
                    ORAN_PHC_REG_ADJ_FNS: adj_fns <= s_axi_wdata;
                    ORAN_PHC_REG_ADJ_NS: adj_ns <= s_axi_wdata;
                    ORAN_PHC_REG_ADJ_COUNT: adj_count <= s_axi_wdata[15:0];
                    ORAN_PHC_REG_IRQ_ENABLE: irq_enable <= s_axi_wdata & (ORAN_PHC_IRQ_EXTTS_MASK | ORAN_PHC_IRQ_TXTS_MASK);
                endcase
            end else if (s_axi_bready) written <= 0;
            if (reading) begin
                read <= 1;
                case (s_axi_araddr)
                    ORAN_PHC_REG_ID: value <= ORAN_PHC_ID;
                    ORAN_PHC_REG_CLOCK_HZ: value <= CLOCK_HZ;
                    ORAN_PHC_REG_CDC_LOCK: value <= (tx_cdc_locked << ORAN_PHC_CDC_TX_LOCKED_LSB) |
                        (rx_cdc_locked << ORAN_PHC_CDC_RX_LOCKED_LSB);
                    ORAN_PHC_REG_TIME_FNS: begin snapshot <= time_now; value <= {16'd0, time_now[15:0]}; end
                    ORAN_PHC_REG_TIME_NS: value <= snapshot[47:16];
                    ORAN_PHC_REG_TIME_SEC_L: value <= snapshot[79:48];
                    ORAN_PHC_REG_TIME_SEC_H: value <= {16'd0, snapshot[95:80]};
                    ORAN_PHC_REG_SET_FNS: value <= {16'd0, set_time[15:0]};
                    ORAN_PHC_REG_SET_NS: value <= set_time[47:16];
                    ORAN_PHC_REG_SET_SEC_L: value <= set_time[79:48];
                    ORAN_PHC_REG_SET_SEC_H: value <= {16'd0, set_time[95:80]};
                    ORAN_PHC_REG_PERIOD_FNS: value <= period_fns;
                    ORAN_PHC_REG_PERIOD_NS: value <= period_ns;
                    ORAN_PHC_REG_ADJ_FNS: value <= adj_fns;
                    ORAN_PHC_REG_ADJ_NS: value <= adj_ns;
                    ORAN_PHC_REG_ADJ_COUNT: value <= {16'd0, adj_count};
                    ORAN_PHC_REG_ADJ_ACTIVE: value <= (adj_active << ORAN_PHC_ADJ_ACTIVE_LSB);
                    ORAN_PHC_REG_EXTTS_STATUS: value <= (ext_overflow << ORAN_PHC_EXTTS_OVERFLOW_LSB) |
                        (ext_count << ORAN_PHC_EXTTS_COUNT_LSB);
                    ORAN_PHC_REG_EXTTS_FNS: value <= {16'd0, ext_head[15:0]};
                    ORAN_PHC_REG_EXTTS_NS: value <= ext_head[47:16];
                    ORAN_PHC_REG_EXTTS_SEC_L: value <= ext_head[79:48];
                    ORAN_PHC_REG_EXTTS_SEC_H: value <= {16'd0, ext_head[95:80]};
                    ORAN_PHC_REG_TXTS_STATUS: value <= (tx_overflow << ORAN_PHC_TXTS_OVERFLOW_LSB) |
                        (tx_error << ORAN_PHC_TXTS_ERROR_LSB) | (tx_count << ORAN_PHC_TXTS_COUNT_LSB);
                    ORAN_PHC_REG_TXTS_ID: value <= {4'd0, tx_head[123:96]};
                    ORAN_PHC_REG_TXTS_FNS: value <= {16'd0, tx_head[15:0]};
                    ORAN_PHC_REG_TXTS_NS: value <= tx_head[47:16];
                    ORAN_PHC_REG_TXTS_SEC_L: value <= tx_head[79:48];
                    ORAN_PHC_REG_TXTS_SEC_H: value <= {16'd0, tx_head[95:80]};
                    ORAN_PHC_REG_IRQ_STATUS: value <= {30'd0, irq_status};
                    ORAN_PHC_REG_IRQ_ENABLE: value <= {30'd0, irq_enable};
                    default: value <= 0;
                endcase
            end else if (s_axi_rready) read <= 0;
        end
    end
endmodule
