// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
`timescale 1ns/1ps

// PHC rollover is the only second edge. Software arms a sequence change;
// the next accepted edge latches GPS seconds and cycle zero in hardware.
// All outputs are registered except the explicit combinational status word.
module radio_timebase #(
    parameter CLOCK_HZ = 245760000,
    parameter PPS_TOLERANCE_CYCLES = 2
)(
    input wire clk, rst_n, clock_locked, second, phc_step,
    input wire [47:0] second_seconds,
    input wire [31:0] epoch_sequence,
    output reg [31:0] time_seconds, time_cycles, time_count,
    output wire [31:0] status,
    output reg time_valid
);
    `include "oran_contract.vh"
    initial begin
        if (CLOCK_HZ <= 2*PPS_TOLERANCE_CYCLES || CLOCK_HZ > 32'h10000000 || PPS_TOLERANCE_CYCLES < 0)
            $fatal(1, "radio timebase clock/tolerance cannot fit the GPIO cycle field");
    end
    reg seen, locked, arm_rejected, pending;
    reg [31:0] applied_sequence, age_cycles;
    wire [32:0] interval = {1'b0,age_cycles} + 1;
    // !HEURISTIC!: Reject extra edges within half a second without rephasing.
    wire accepted = !phc_step && second && (!seen || interval >= CLOCK_HZ/2);
    wire period_ok = seen && interval >= CLOCK_HZ-PPS_TOLERANCE_CYCLES &&
                                    interval <= CLOCK_HZ+PPS_TOLERANCE_CYCLES;
    wire [32:0] next_time_interval = {1'b0,time_cycles} + 1;
    wire [31:0] next_time_cycles = next_time_interval >= CLOCK_HZ ?
                                   next_time_interval - CLOCK_HZ : next_time_interval[31:0];
    wire phase_ok = next_time_cycles <= PPS_TOLERANCE_CYCLES ||
                    next_time_cycles >= CLOCK_HZ-PPS_TOLERANCE_CYCLES;
    wire requested = epoch_sequence != applied_sequence;
    wire epoch_admissible = !phc_step && locked && interval <= CLOCK_HZ+PPS_TOLERANCE_CYCLES &&
                                      (!accepted || (period_ok && (!time_valid || phase_ok)));
    wire [31:0] gps_seconds = second_seconds - ORAN_GPS_TAI_OFFSET_SECONDS;
    function integer trailing_zeros(input [31:0] hz);
        begin
            trailing_zeros = 0;
            while (hz != 0 && !hz[0]) begin
                hz = hz >> 1;
                trailing_zeros = trailing_zeros + 1;
            end
        end
    endfunction
    localparam COUNT_SHIFT = trailing_zeros(CLOCK_HZ);
    localparam COUNT_ODD_WIDTH = $clog2((CLOCK_HZ >> COUNT_SHIFT) + 1);
    localparam [COUNT_ODD_WIDTH-1:0] COUNT_ODD = CLOCK_HZ >> COUNT_SHIFT;
    // Modulo 2^32, the shift discards the high COUNT_SHIFT product bits.
    wire [31-COUNT_SHIFT:0] count_product = gps_seconds[31-COUNT_SHIFT:0] * COUNT_ODD;
    wire [31:0] epoch_count = count_product << COUNT_SHIFT;
    // GPIO channel 2: continuous cycles [31:4], rejected [3], reserved [2],
    // rate locked [1], valid [0]. Seconds/cycles use the native read-retry rule.
    assign status = {time_cycles[27:0],arm_rejected,1'b0,locked,time_valid};
    always @(posedge clk) begin
        if (!rst_n || !clock_locked) begin
            age_cycles <= 0; time_seconds <= 0; time_cycles <= 0; time_count <= 0;
            applied_sequence <= epoch_sequence;
            seen <= 0; locked <= 0; arm_rejected <= 0; pending <= 0; time_valid <= 0;
        end else begin
            if (age_cycles != 32'hffffffff) age_cycles <= age_cycles + 1;
            if (time_valid) begin
                time_cycles <= next_time_cycles;
                time_count <= time_count + 1'b1;
                if (next_time_interval >= CLOCK_HZ) time_seconds <= time_seconds + 1;
            end
            if (accepted) begin
                age_cycles <= 0;
                seen <= 1; locked <= period_ok && (!time_valid || phase_ok);
                if (!period_ok || (time_valid && !phase_ok)) begin
                    time_valid <= 0; pending <= 0;
                    if (pending) arm_rejected <= 1;
                end else if (pending || (requested && epoch_admissible)) begin
                    time_seconds <= gps_seconds; time_cycles <= 0;
                    time_count <= epoch_count;
                    time_valid <= 1; pending <= 0;
                end
            end else if (interval > CLOCK_HZ+PPS_TOLERANCE_CYCLES) begin
                locked <= 0; time_valid <= 0; pending <= 0;
                if (pending) arm_rejected <= 1;
            end
            if (requested) begin
                applied_sequence <= epoch_sequence;
                arm_rejected <= !epoch_admissible;
                // A request coincident with an accepted edge is consumed there.
                if (!accepted) pending <= epoch_admissible;
            end
            // ptp_clock marks SET and explicit phase adjustments. A step must
            // invalidate even when its next rollover would preserve phase.
            if (phc_step) begin
                seen <= 0; age_cycles <= 0; locked <= 0; time_valid <= 0; pending <= 0;
                if (pending) arm_rejected <= 1;
            end
        end
    end
endmodule

// A request releases every path from reset on one edge of the authoritative
// free-running radio clock. Later PHC second edges validate time but never
// rephase active sample cadence or FIR state.
module radio_phase_epoch(
    input wire clk, rst_n, request, time_valid,
    input wire [31:0] time_cycles,
    output reg armed, started
);
    always @(posedge clk) begin
        started <= 0;
        if (!rst_n || !request || !time_valid) armed <= 0;
        else if (!armed && time_cycles == 0) begin
            armed <= 1;
            started <= 1;
        end
    end
endmodule
