// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Foundry RF boundary; symbol scheduling remains in the IP.
`include "oru_carrier.vh"
module oru_tx_sample (
    input wire clk, rst_n, armed, slot,
    input wire [31:0] sample_data,
    input wire sample_valid, fir_ready,
    output wire [31:0] fir_data,
    output wire fir_valid,
    output reg [1:0] faults
);
      assign fir_data = armed && sample_valid ? sample_data : 32'd0;
    assign fir_valid = rst_n && slot;
    always @(posedge clk) begin
        if (!rst_n) faults <= 0;
        else begin
            if (armed && sample_valid && !slot) faults[0] <= 1;
            if (fir_valid && !fir_ready) faults[1] <= 1;
        end
    end
endmodule

// One board opportunity clock, reset with the IP, never with RF-only reset.
module oru_sample_grid #(
    parameter integer SAMPLE_PERIOD_CLOCKS = `ORU_SAMPLE_PERIOD_CLOCKS,
    parameter integer PHASE_BITS = SAMPLE_PERIOD_CLOCKS > 1 ? $clog2(SAMPLE_PERIOD_CLOCKS) : 1
)(input wire clk, rst_n, output wire slot,
    input wire rf_request_n, output wire rf_rst_n, output reg [PHASE_BITS-1:0] phase,
    input wire tx0_ready, tx1_ready, rx0_ready, rx1_ready,
    output wire active_n,
    input wire tx0_fir_ready, tx1_fir_ready, rx0_fir_ready, rx1_fir_ready,
    output wire fir_rst_n);
  reg [1:0] fir_reset_edges;
  reg active, fir_released;
  assign fir_rst_n = rf_rst_n && fir_released;
  assign active_n = fir_rst_n && active;
  always @(posedge clk)
    if (!fir_rst_n) active <= 0;
    else if (!active && tx0_fir_ready && tx1_fir_ready && rx0_fir_ready && rx1_fir_ready && phase == SAMPLE_PERIOD_CLOCKS-1) active <= 1;
  // PG149: aresetn must be low for at least two rising edges. Hold FIRs and
  // adapters reset until vendor FIFO readiness, then release on the IP grid.
  always @(posedge clk)
    if (!rf_rst_n) begin fir_reset_edges <= 0; fir_released <= 0; end
    else if (!fir_released) begin
      if (!(tx0_ready && tx1_ready && rx0_ready && rx1_ready)) fir_reset_edges <= 0;
      else if (fir_reset_edges != 2) fir_reset_edges <= fir_reset_edges + 1'b1;
      else if (phase == SAMPLE_PERIOD_CLOCKS-1) fir_released <= 1;
    end
  reg rf_armed;
  assign rf_rst_n = rst_n && rf_request_n && rf_armed;
  // Release before phase zero; the first active RF edge is an IP opportunity.
  always @(posedge clk)
    if (!rst_n || !rf_request_n) rf_armed <= 0;
    else if (phase == SAMPLE_PERIOD_CLOCKS-1) rf_armed <= 1;
  assign slot = rst_n && phase == 0;
  always @(posedge clk)
    if (!rst_n) phase <= 0;
    else if (SAMPLE_PERIOD_CLOCKS == 1) phase <= 0;
    else phase <= phase + 1'b1;
  initial begin
    if (SAMPLE_PERIOD_CLOCKS < 1 || (SAMPLE_PERIOD_CLOCKS & (SAMPLE_PERIOD_CLOCKS-1)) != 0)
      $error("sample period must be a positive power of two");
  end
endmodule

// Two output-register entries align FIR arrivals to the public IP calendar.
// No bypass: an arrival at an opportunity belongs to a later opportunity.
module oru_rx_sample #(parameter integer DISCARD_OUTPUTS = 0,
  parameter integer SAMPLE_PERIOD_CLOCKS = `ORU_SAMPLE_PERIOD_CLOCKS,
  parameter integer PHASE_BITS = SAMPLE_PERIOD_CLOCKS > 1 ? $clog2(SAMPLE_PERIOD_CLOCKS) : 1,
  parameter integer SAMPLE_BITS = `ORU_RX_SAMPLE_BITS,
  parameter integer FIR_LANE_BITS = ((SAMPLE_BITS+7)/8)*8) (
  input wire clk, rst_n, slot,
  input wire [2*FIR_LANE_BITS-1:0] fir_data,
  input wire fir_valid,
  output wire [2*FIR_LANE_BITS-1:0] sample_data,
  output wire sample_valid,
  output reg fault,
  input wire [PHASE_BITS-1:0] grid_phase,
  output reg [PHASE_BITS-1:0] observed_phase
);
  // Each signed component occupies its own byte-aligned AXI field.
  initial if (FIR_LANE_BITS != ((SAMPLE_BITS+7)/8)*8) $fatal(1, "unexpected FIR component stride");
  wire signed [FIR_LANE_BITS-1:0] re = $signed(fir_data[0+:SAMPLE_BITS]);
  wire signed [FIR_LANE_BITS-1:0] im = $signed(fir_data[FIR_LANE_BITS+:SAMPLE_BITS]);
  reg [2*FIR_LANE_BITS-1:0] samples [0:1];
  reg read_index, write_index;
  reg [1:0] count;
  wire pop = sample_valid;
  reg [$clog2(DISCARD_OUTPUTS + 2)-1:0] discard_left;
  wire eligible = fir_valid && discard_left == 0;
  wire push = eligible && (count < 2 || pop);
  assign sample_data = samples[read_index];
  assign sample_valid = rst_n && slot && count != 0;
  always @(posedge clk) begin
    if (!rst_n) begin
      discard_left <= DISCARD_OUTPUTS;
            count <= 0; read_index <= 0; write_index <= 0; fault <= 0; observed_phase <= 0;
    end else begin
      if (fir_valid && discard_left != 0) discard_left <= discard_left - 1'b1;
            if (fir_valid) observed_phase <= grid_phase;
      if (eligible && !push) fault <= 1;
      if (push) begin samples[write_index] <= {im, re}; write_index <= !write_index; end
      if (pop) read_index <= !read_index;
      case ({push, pop})
        2'b10: count <= count + 1'b1;
        2'b01: count <= count - 1'b1;
        default: ;
      endcase
    end
  end
endmodule

// Continuous RFDC ingress/egress: neither converter can pause RF time. A
// startup-empty TX FIFO is legal until its first FIR result; later gaps fault.
// Data paths, including the TX mask and muted-word event, are COMBINATIONAL
// from the shared registered window and host permission. No input register or added stage;
// started/faults/clipped are registered output state. The FIFO drains even when muted.
// A filter word wider than the DAC's 16 bits saturates per lane by forge's
// math::resample::Converter rule, combinationally (zero clocks: the filter has
// no ready input, so every sample is taken as it comes); absent at 16 bits.
// `clipped` holds whether any sample saturated since reset: a warning, not a fault.
module oru_dac #(
    parameter integer SAMPLE_BITS = `ORU_TX_SAMPLE_BITS,  // the filter's output width (generated)
    parameter integer FIR_LANE_BITS = 16                  // its tdata lane (fir-boundary.tcl)
) (
    input wire clk, rst_n, armed,
    input wire [2*FIR_LANE_BITS-1:0] fifo_data,
    input wire fifo_valid, dac_ready,
    output wire fifo_ready,
    output wire [31:0] dac_data,
    output wire dac_valid,
    output reg [1:0] faults,
    input wire tx_window, playout_permit,
    output wire muted_nonzero,
    output reg clipped
);
    initial if (FIR_LANE_BITS < SAMPLE_BITS || (SAMPLE_BITS <= 16 && FIR_LANE_BITS != 16))
        $fatal(1, "the filter lane does not hold its sample");
    wire [31:0] sample;
    wire [1:0] saturated;
    generate if (SAMPLE_BITS > 16) begin: saturate
        for (genvar lane = 0; lane < 2; lane = lane + 1) begin: lanes
            wire [SAMPLE_BITS-1:0] value = fifo_data[lane*FIR_LANE_BITS +: SAMPLE_BITS];
            wire [SAMPLE_BITS-16:0] high = value[SAMPLE_BITS-1:15];  // in range: one sign
            assign saturated[lane] = |high && !(&high);
            assign sample[16*lane +: 16] = saturated[lane] ?
                {value[SAMPLE_BITS-1], {15{!value[SAMPLE_BITS-1]}}} : value[15:0];
        end
    end else begin: direct
        assign sample = fifo_data;
        assign saturated = 2'd0;
    end endgenerate
    reg started;
    assign fifo_ready = 1'b1;
    wire allowed = tx_window && playout_permit;
    assign dac_data = armed && allowed && fifo_valid ? sample : 32'd0;
    assign muted_nonzero = fifo_valid && fifo_ready && !allowed && |sample;
    assign dac_valid = rst_n;
    always @(posedge clk) begin
        if (!rst_n) begin started <= 0; faults <= 0; clipped <= 0; end
        else begin
            if (fifo_valid) started <= 1;
            if (started && !fifo_valid) faults[0] <= 1;
            if (!dac_ready) faults[1] <= 1;
            if (fifo_valid && |saturated) clipped <= 1;
        end
    end
endmodule

module oru_adc (
    input wire clk, rst_n,
    input wire [15:0] adc_i, adc_q,
    input wire adc_valid_i, adc_valid_q, fifo_ready,
    output wire adc_ready_i, adc_ready_q,
    output wire [31:0] fifo_data,
    output wire fifo_valid,
    output reg [1:0] faults
);
    assign adc_ready_i = 1'b1;
    assign adc_ready_q = 1'b1;
    assign fifo_data = {adc_q, adc_i};
    assign fifo_valid = rst_n && adc_valid_i && adc_valid_q;
    always @(posedge clk) begin
        if (!rst_n) faults <= 0;
        else begin
            if (adc_valid_i != adc_valid_q) faults[0] <= 1;
            if (fifo_valid && !fifo_ready) faults[1] <= 1;
        end
    end
endmodule

// One sticky fault per continuous FIR source. The FIFO does not apply pressure
// to the FIR; loss is visible and disarms RF instead of hiding a service deficit.
module oru_fir_fault #(parameter integer DISCARD_OUTPUTS = 0) (
    input wire clk, rst_n, valid, ready,
    output reg fault,
  output wire transfer_valid
);
    reg [$clog2(DISCARD_OUTPUTS + 2)-1:0] discard_left;
    assign transfer_valid = rst_n && valid && discard_left == 0;
  always @(posedge clk) begin
        if (!rst_n) begin discard_left <= DISCARD_OUTPUTS; fault <= 0; end
        else begin
            if (valid && discard_left != 0) discard_left <= discard_left - 1'b1;
            if (transfer_valid && !ready) fault <= 1;
        end
    end
endmodule
