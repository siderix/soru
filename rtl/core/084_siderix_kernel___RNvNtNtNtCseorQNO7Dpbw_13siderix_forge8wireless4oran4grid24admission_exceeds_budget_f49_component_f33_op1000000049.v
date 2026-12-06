// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

// Operator 1000000049 owned by source function `ul_grants`; selected variant 0 has a static 1-clock-cycle boundary.
module siderix_kernel___RNvNtNtNtCseorQNO7Dpbw_13siderix_forge8wireless4oran4grid24admission_exceeds_budget_f49_component_f33_op1000000049 (
    input clk,
    input rst_n,
    input start,
    output done,
    output ret,
    output ready,
    input control_pin_reset_level,
    input [31:0] argument_0,
    input [31:0] argument_1,
    input [31:0] argument_2,
    output [31:0] out_scalar_0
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
    string siderix_input_0;
    string siderix_input_1;
    string siderix_input_2;
    `endif
    reg [31:0] ret_q_0;
assign out_scalar_0 = ret_q_0;
wire [31:0] ret_q = ret_q_0;

reg inflight_q = 1'd0;
reg done_q = 1'd0;
reg entry_r0_token_q = 1'd0;
wire scalar_entry_available = (!entry_r0_token_q);
wire [31:0] direct_out_b49000000_c0_s0_use_e0_exclude_c0_s0 = (argument_1 - argument_2);
wire direct_out_b49000000_c0_s1_use_e0_exclude_c0_s1 = ($unsigned(direct_out_b49000000_c0_s0_use_e0_exclude_c0_s0) < $unsigned(argument_0));
wire running_q = inflight_q;
wire invocation_ready = (control_pin_reset_level & (scalar_entry_available & ($unsigned(inflight_q) < $unsigned(1'd1))));
wire accept_start = (start & invocation_ready);
wire invocation_active = (control_pin_reset_level & (running_q | accept_start));
// Stationary architectural register homes (one per
// register x invocation context; never per block).

wire entry_r0_live = (entry_r0_token_q | accept_start);
wire entry_r0_c0_commit = (invocation_active & entry_r0_live);
always @(posedge clk) begin
    if (!rst_n) inflight_q <= 1'd0;
    else inflight_q <= ((inflight_q + accept_start) - entry_r0_c0_commit);
    if (!rst_n) done_q <= 1'd0;
    else done_q <= entry_r0_c0_commit;
    if (!rst_n) entry_r0_token_q <= 1'd0;
    else entry_r0_token_q <= ((entry_r0_token_q | accept_start) & (!entry_r0_c0_commit));
end
assign done = done_q;
assign ready = invocation_ready;
assign ret = ret_q;

// Architectural write networks (one-hot per context row)

always @(posedge clk) begin
    if (!rst_n) begin
        ret_q_0 <= 0;
    end else begin
        if (accept_start) begin
            if (!running_q) begin
            end
        end
        if (invocation_active) begin
            if (entry_r0_live) begin
            end
            if (entry_r0_c0_commit) begin
                ret_q_0 <= {{31{1'b0}}, direct_out_b49000000_c0_s1_use_e0_exclude_c0_s1};
            end
        end
    end
end

endmodule
