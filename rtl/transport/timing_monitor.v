// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
`timescale 1ns/1ps

// A clock counter, not a time authority. PHC seconds define measurement
// intervals; radio_eth_phc remains the sole author of radio time. The complete
// snapshot crosses with an acknowledged XPM handshake, never bitwise CDC.
module radio_reference_counter (
    input wire clk, rst, reference_toggle, sample_clk,
    output wire [319:0] sample,
    output wire sample_valid
);
    wire reference_sync, accepted;
    xpm_cdc_single #(.DEST_SYNC_FF(3), .SRC_INPUT_REG(0), .INIT_SYNC_FF(1)) reference_cdc (
        .src_clk(1'b0), .src_in(reference_toggle), .dest_clk(clk), .dest_out(reference_sync));
    reg previous, seen, overrun, send;
    reg [63:0] period, total, minimum, maximum;
    reg [31:0] periods;
    reg [319:0] snapshot;
    wire [63:0] next_min = period < minimum ? period : minimum;
    wire [63:0] next_max = period > maximum ? period : maximum;
    xpm_cdc_handshake #(.WIDTH(320), .DEST_SYNC_FF(3), .SRC_SYNC_FF(3),
        .INIT_SYNC_FF(1), .DEST_EXT_HSK(0)) snapshot_cdc (
        .src_clk(clk), .src_in(snapshot), .src_send(send), .src_rcv(accepted),
        .dest_clk(sample_clk), .dest_out(sample), .dest_req(sample_valid), .dest_ack(1'b0));
    always @(posedge clk) begin
        if (rst) begin
            previous <= 0; seen <= 0; overrun <= 0; send <= 0;
            period <= 0; total <= 0; periods <= 0;
            minimum <= {64{1'b1}}; maximum <= 0; snapshot <= 0;
        end else begin
            // The interval includes the first clock after the reference edge.
            period <= reference_sync != previous ? 64'd1 : period + 1'b1;
            previous <= reference_sync;
            if (accepted) send <= 0;
            if (reference_sync != previous) begin
                seen <= 1;
                if (seen) begin
                    total <= total + period;
                    periods <= periods + 1'b1;
                    minimum <= next_min;
                    maximum <= next_max;
                    if (!send && !accepted) begin
                        snapshot <= {total + period, next_max, next_min, period,
                                     30'd0, overrun, 1'b1, periods + 32'd1};
                        send <= 1;
                    end else overrun <= 1;
                end
            end
        end
    end
endmodule

// Read-only AXI-Lite telemetry on the independent PS clock. Each channel has
// a 64-byte bank at 0x40,0x80,0xc0: periods, flags(valid/overrun), last/min/max/
// total (four little-endian u64s), nominal Hz, age in PS clocks. Read periods
// before and after a bank; retry on change. Age saturates if its clock or reference
// stops. ID at 0, version at 4. PHC steps clear measurement history. No
// software write adjusts measured counters, and no external PPS port exists.
module radio_timing_monitor #(
    parameter RADIO_HZ=245760000, RX_HZ=390625000, PS_HZ=100000000
) (
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF s_axi, ASSOCIATED_RESET rst_n" *) input wire clk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *) input wire rst_n,
    input wire radio_clk, rx_clk, reference_pulse, reference_step,
    input wire [15:0] s_axi_awaddr, input wire [2:0] s_axi_awprot,
    input wire s_axi_awvalid, output wire s_axi_awready,
    input wire [31:0] s_axi_wdata, input wire [3:0] s_axi_wstrb,
    input wire s_axi_wvalid, output wire s_axi_wready,
    output wire [1:0] s_axi_bresp, output reg s_axi_bvalid, input wire s_axi_bready,
    input wire [15:0] s_axi_araddr, input wire [2:0] s_axi_arprot,
    input wire s_axi_arvalid, output wire s_axi_arready,
    output reg [31:0] s_axi_rdata, output reg [1:0] s_axi_rresp,
    output reg s_axi_rvalid, input wire s_axi_rready
);
    wire [2:0] clocks = {clk, rx_clk, radio_clk};
    wire step_reset;
    // Capture even a one-radio-cycle PHC step. rst_n is already synchronous
    // to the AXI/PS domain. Combine resets there, then cross once per domain.
    xpm_cdc_async_rst #(.DEST_SYNC_FF(3), .INIT_SYNC_FF(1), .RST_ACTIVE_HIGH(1)) step_reset_cdc (
        .src_arst(reference_step), .dest_clk(clk), .dest_arst(step_reset));
    reg measurement_reset=1;
    always @(posedge clk) measurement_reset <= !rst_n || step_reset;
    wire [2:0] resets;
    reg reference_toggle, reference_previous;
    always @(posedge radio_clk) begin
        if (resets[0]) begin reference_toggle <= 0; reference_previous <= 0; end
        else begin
            reference_previous <= reference_pulse;
            if (reference_pulse && !reference_previous) reference_toggle <= !reference_toggle;
        end
    end
    wire [319:0] sample [0:2];
    wire [2:0] sample_valid;
    reg [319:0] latest [0:2];
    reg [31:0] age [0:2];
    reg discard [0:2];
    genvar g;
    generate for (g=0; g<3; g=g+1) begin: channel
        if (g == 1 && RX_HZ == 0) begin: absent
            assign resets[g] = 1;
            assign sample[g] = 0;
            assign sample_valid[g] = 0;
        end else begin: present
        if (g == 2) begin
            assign resets[g] = measurement_reset;
        end else begin
            xpm_cdc_async_rst #(.DEST_SYNC_FF(3), .INIT_SYNC_FF(1), .RST_ACTIVE_HIGH(1)) reset_cdc (
                .src_arst(measurement_reset), .dest_clk(clocks[g]), .dest_arst(resets[g]));
        end
        radio_reference_counter counter (.clk(clocks[g]), .rst(resets[g]), .reference_toggle(reference_toggle),
            .sample_clk(clk), .sample(sample[g]), .sample_valid(sample_valid[g]));
        end
        always @(posedge clk) begin
            if (measurement_reset) begin
                latest[g] <= 0; age[g] <= 32'hffffffff; discard[g] <= 1;
            end else if (sample_valid[g]) begin
                // XPM permits at most one outstanding snapshot. A clock may
                // stop with that snapshot in flight during a PHC step. Drop
                // the first completion after reset, even if it was fresh, so
                // pre-step data can never become a valid post-step sample.
                discard[g] <= 0;
                if (!discard[g]) begin latest[g] <= sample[g]; age[g] <= 0; end
            end
            else if (age[g] != 32'hffffffff) age[g] <= age[g] + 1'b1;
        end
    end endgenerate
    // AXI permits AW and W in either order; acknowledge each independently.
    reg have_aw, have_w;
    assign s_axi_awready = !have_aw && !s_axi_bvalid;
    assign s_axi_wready = !have_w && !s_axi_bvalid;
    assign s_axi_bresp = 2'b10; // SLVERR: there are no writable registers.
    assign s_axi_arready = !s_axi_rvalid || s_axi_rready;
    wire [1:0] bank = s_axi_araddr[7:6];
    wire [3:0] word_index = s_axi_araddr[5:2];
    always @(posedge clk) begin
        if (!rst_n) begin
            have_aw <= 0; have_w <= 0; s_axi_bvalid <= 0;
            s_axi_rvalid <= 0; s_axi_rdata <= 0; s_axi_rresp <= 0;
        end else begin
            if (s_axi_awvalid && s_axi_awready) have_aw <= 1;
            if (s_axi_wvalid && s_axi_wready) have_w <= 1;
            if (have_aw && have_w) begin
                s_axi_bvalid <= 1; have_aw <= 0; have_w <= 0;
            end else if (s_axi_bready) s_axi_bvalid <= 0;
            if (s_axi_arvalid && s_axi_arready) begin
                s_axi_rvalid <= 1; s_axi_rresp <= 0; s_axi_rdata <= 0;
                if (s_axi_araddr[15:8] != 0 || s_axi_araddr[1:0] != 0)
                    s_axi_rresp <= 2'b10;
                else if (bank == 0) begin
                    case (word_index)
                        0: s_axi_rdata <= 32'h54494d31; // TIM1
                        1: s_axi_rdata <= 1;
                        default: s_axi_rresp <= 2'b10;
                    endcase
                end else if (word_index < 10)
                    s_axi_rdata <= latest[bank-1][word_index*32 +: 32];
                else if (word_index == 10)
                    case (bank)
                        1: s_axi_rdata <= RADIO_HZ;
                        2: s_axi_rdata <= RX_HZ;
                        3: s_axi_rdata <= PS_HZ;
                    endcase
                else if (word_index == 11) s_axi_rdata <= age[bank-1];
                else s_axi_rresp <= 2'b10;
            end else if (s_axi_rready) s_axi_rvalid <= 0;
        end
    end
endmodule
