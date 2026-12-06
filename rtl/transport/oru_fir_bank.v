// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// One muted configuration transaction owns all four precompiled FIRs.
// A CONFIG handshake queues the bank. The vector boundary consumes it and
// subsequent DATA outputs retire the old pipeline and filter history.
module oru_fir_bank #(
    parameter integer BANKS = 3,
    parameter integer BANK_LSB = 2,
    parameter integer REQUEST_BIT = BANK_LSB + 2,
    parameter integer TX_SETTLE_OUTPUTS = 1,
    parameter integer RX_SETTLE_OUTPUTS = 1
)(
    input wire clk, rst_n,
    input wire [REQUEST_BIT:0] command,
    input wire arm_request,
    output wire accepted_arm,
    output wire [2:0] selection,
    output wire [7:0] config_data,
    output wire tx0_config_valid, tx1_config_valid, rx0_config_valid, rx1_config_valid,
    input wire tx0_config_ready, tx1_config_ready, rx0_config_ready, rx1_config_ready,
    input wire tx0_output, tx1_output, rx0_output, rx1_output
);
    localparam integer MaxRetire = TX_SETTLE_OUTPUTS > RX_SETTLE_OUTPUTS ? TX_SETTLE_OUTPUTS : RX_SETTLE_OUTPUTS;
    localparam integer CountWidth = $clog2(MaxRetire + 1);
    wire [3:0] config_ready = {rx1_config_ready, rx0_config_ready, tx1_config_ready, tx0_config_ready};
    wire [3:0] output_valid = {rx1_output, rx0_output, tx1_output, tx0_output};
    wire [1:0] requested = command[BANK_LSB+:2];

    reg busy, applied, previous_request;
    reg [1:0] bank;
    reg [3:0] pending, finished;
    reg [CountWidth-1:0] left [0:3];
    integer lane;

    assign {rx1_config_valid, rx0_config_valid, tx1_config_valid, tx0_config_valid} = pending;
    assign config_data = {6'b0, bank};
    assign selection = {applied && rst_n, bank};
    assign accepted_arm = arm_request && selection[2];

    always @(posedge clk) begin
        if (!rst_n) begin
            busy <= 0;
            applied <= 0;
            previous_request <= 0;
            bank <= 0;
            pending <= 0;
            finished <= 0;
        end else begin
            previous_request <= command[REQUEST_BIT];
            if (!busy && !command[0] && !previous_request && command[REQUEST_BIT] && requested < BANKS) begin
                bank <= requested;
                busy <= 1;
                applied <= 0;
                pending <= 4'b1111;
                finished <= 0;
            end else if (busy) begin
                for (lane = 0; lane < 4; lane = lane + 1) begin
                    if (pending[lane] && config_ready[lane]) begin
                        pending[lane] <= 0;
                        left[lane] <= lane < 2 ? TX_SETTLE_OUTPUTS : RX_SETTLE_OUTPUTS;
                    end else if (!pending[lane] && !finished[lane] && output_valid[lane]) begin
                        left[lane] <= left[lane] - 1'b1;
                        if (left[lane] == 1) finished[lane] <= 1;
                    end
                end
                if (&finished) begin
                    busy <= 0;
                    applied <= 1;
                end
            end
        end
    end
endmodule
