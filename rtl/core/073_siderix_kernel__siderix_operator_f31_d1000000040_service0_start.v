// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f31_d1000000040_service0_start (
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
    output [23:0] stream_pin_endpoint0_field0,
    output [23:0] stream_pin_endpoint0_field1,
    output [23:0] stream_pin_endpoint0_field2,
    output [23:0] stream_pin_endpoint0_field3,
    input [23:0] stream_pin_endpoint0_ingress0,
    input [23:0] stream_pin_endpoint0_ingress1,
    input [23:0] stream_pin_endpoint0_ingress2,
    input [23:0] stream_pin_endpoint0_ingress3,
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
    output [23:0] stream_pin_endpoint1_field0,
    output [23:0] stream_pin_endpoint1_field1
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
    string siderix_stream_input;
    string siderix_stream_samples;
    `endif
    // M14 kernel interface contract:
//   param `input` (in, stream [96b, 4 field(s), 12B storage], axis, data=96b) → stream `input`
//   param `samples` (out, stream [48b, 2 field(s), 6B storage], axis, data=48b) → stream `samples`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg scalar_egress_pending_q = 1'd0;
reg [12:0] service_reissue_gap_q = 13'd0;
reg blk39000001_r0_token_q = 1'd0;
reg blk39000002_r0_first_q = 1'd1;
reg blk39000002_r0_token_q = 1'd0;
reg [2:0] blk39000002_tok_r0 = 3'd1;
reg stream_capture_b2_c0_p0_full_r0 = 1'd0;
reg stream_capture_b2_c0_p0_acquired_q = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
wire scalar_entry_available = (!((blk39000002_r0_token_q | blk39000001_r0_token_q) | scalar_egress_pending_q));
wire blk39000001_r0_live = blk39000001_r0_token_q;
wire blk39000002_r0_live;
wire blk39000002_r0_c0_active = (blk39000002_r0_live & (((blk39000002_tok_r0 >> 64'd0) & 1'b1) != 1'b0));
wire blk39000002_r0_c1_active = (blk39000002_r0_live & (((blk39000002_tok_r0 >> 64'd1) & 1'b1) != 1'b0));
wire blk39000002_r0_c2_active = (blk39000002_r0_live & (((blk39000002_tok_r0 >> 64'd2) & 1'b1) != 1'b0));
wire blk39000002_r0_c3_active = (blk39000002_r0_live & (((blk39000002_tok_r0 >> 64'd3) & 1'b1) != 1'b0));
wire blk39000002_r0_c0_commit;
wire blk39000002_r0_c1_commit = (blk39000002_r0_c1_active & stream_pin_endpoint1_available);
wire blk39000002_r0_c2_commit = (blk39000002_r0_c2_active & stream_pin_endpoint1_available);
wire [3:0] blk39000002_commit = {blk39000002_r0_c3_active, blk39000002_r0_c2_commit, blk39000002_r0_c1_commit, blk39000002_r0_c0_commit};
wire [11:0] initial_r4096_read;
wire [10:0] direct_out_b39000002_c0_s0_use_e0_exclude_c0_s0 = (initial_r4096_read[10:0] + 11'd2047);
wire blk39000002_c2_branch_use_e2;
wire blk39000002_r0_take_0 = (blk39000002_r0_c2_commit & blk39000002_c2_branch_use_e2);
wire blk39000002_r0_take_1 = (blk39000002_r0_c2_commit & (!blk39000002_c2_branch_use_e2));
wire service_reissue = (control_pin_launch_level & (scalar_entry_available & (!(|service_reissue_gap_q))));
wire blk39000002_r0_first = (blk39000002_r0_first_q | service_reissue);
wire blk39000002_r0_arrive = (blk39000002_r0_take_1 | service_reissue);
wire blk39000002_r0_reset = (blk39000002_r0_take_1 | blk39000002_r0_take_0);
wire stream_capture_b2_c0_p0_take_r0;
wire stream_capture_b2_c0_p0_ready_r0 = (stream_capture_b2_c0_p0_full_r0 | stream_capture_b2_c0_p0_take_r0);
wire stream_capture_b2_c0_p0_write = ((blk39000002_r0_c0_commit & (!(stream_capture_b2_c0_p0_full_r0 | stream_capture_b2_c0_p0_take_r0))) | stream_capture_b2_c0_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire [23:0] stream_payload_b2_c1_p1_r0_f0;
wire [23:0] stream_payload_b2_c1_p1_r0_f1;
wire [23:0] stream_payload_b2_c2_p1_r0_f0;
wire [23:0] stream_payload_b2_c2_p1_r0_f1;
wire [23:0] stream_enqueue_p1_field0 = (blk39000002_r0_c2_commit ? stream_payload_b2_c2_p1_r0_f0 : stream_payload_b2_c1_p1_r0_f0);
wire [23:0] stream_enqueue_p1_field1 = (blk39000002_r0_c2_commit ? stream_payload_b2_c2_p1_r0_f1 : stream_payload_b2_c1_p1_r0_f1);
wire endpoint1_quota = (blk39000002_r0_c1_active | blk39000002_r0_c2_active);
wire endpoint1_enqueue = (blk39000002_r0_c1_commit | blk39000002_r0_c2_commit);
wire capture_b2_c1_s2_enable_source_issue = blk39000002_commit[1];
wire capture_b2_c1_s3_enable_source_issue = blk39000002_commit[1];
wire [16:0] blk39000002_write_1_0_4104_data = stream_pin_endpoint0_ingress0[16:0];
wire [16:0] blk39000002_write_1_0_4101_data = stream_pin_endpoint0_ingress1[16:0];
wire [16:0] blk39000002_write_1_0_4102_data = stream_pin_endpoint0_ingress2[16:0];
wire [16:0] blk39000002_write_1_0_4103_data = stream_pin_endpoint0_ingress3[16:0];
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_0_p0_arm0;
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_0_a_drive = ((blk39000002_r0_live & blk39000002_r0_c1_active) ? fu_c0_int_addsub__w17__s17__s17__VLUT17_0_p0_arm0 : 17'd0);
wire fu_c0_int_addsub__w17__s17__s17__VLUT17_0_ce_drive = (blk39000002_r0_live & blk39000002_r0_c1_commit);
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_1_p0_arm0;
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_1_a_drive = ((blk39000002_r0_live & blk39000002_r0_c1_active) ? fu_c0_int_addsub__w17__s17__s17__VLUT17_1_p0_arm0 : 17'd0);
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_2_p0_arm0;
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_3_p0_arm0;
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg [11:0] arch_r4096;
initial arch_r4096 = 0;
reg [10:0] arch_r4097;
initial arch_r4097 = 0;
reg [16:0] arch_r4101;
initial arch_r4101 = 0;
reg [16:0] arch_r4102;
initial arch_r4102 = 0;
reg [16:0] arch_r4103;
initial arch_r4103 = 0;
reg [16:0] arch_r4104;
initial arch_r4104 = 0;

// FU c0.int_addsub__w17__s17__s17__VLUT17[0]
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_0_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(17),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w17__s17__s17__VLUT17_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_addsub__w17__s17__s17__VLUT17_0_ce_drive),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w17__s17__s17__VLUT17_0_a_drive),
    .b(17'd0),
    .y(fu_c0_int_addsub__w17__s17__s17__VLUT17_0_y)
);

// FU c0.int_addsub__w17__s17__s17__VLUT17[1]
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_1_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(17),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w17__s17__s17__VLUT17_1 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_addsub__w17__s17__s17__VLUT17_0_ce_drive),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w17__s17__s17__VLUT17_1_a_drive),
    .b(17'd0),
    .y(fu_c0_int_addsub__w17__s17__s17__VLUT17_1_y)
);

// FU c0.int_addsub__w17__s17__s17__VLUT17[2]
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_2_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(17),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w17__s17__s17__VLUT17_2 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_addsub__w17__s17__s17__VLUT17_0_ce_drive),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w17__s17__s17__VLUT17_2_p0_arm0),
    .b(17'd0),
    .y(fu_c0_int_addsub__w17__s17__s17__VLUT17_2_y)
);

// FU c0.int_addsub__w17__s17__s17__VLUT17[3]
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_3_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(17),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w17__s17__s17__VLUT17_3 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_addsub__w17__s17__s17__VLUT17_0_ce_drive),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w17__s17__s17__VLUT17_3_p0_arm0),
    .b(17'd0),
    .y(fu_c0_int_addsub__w17__s17__s17__VLUT17_3_y)
);

wire [17:0] rescaled_b39000002_c1_s0 = $unsigned($signed({{1{fu_c0_int_addsub__w17__s17__s17__VLUT17_0_y[16]}}, fu_c0_int_addsub__w17__s17__s17__VLUT17_0_y}));
wire [17:0] rescaled_b39000002_c1_s1 = $unsigned($signed({{1{fu_c0_int_addsub__w17__s17__s17__VLUT17_1_y[16]}}, fu_c0_int_addsub__w17__s17__s17__VLUT17_1_y}));
wire [17:0] rescaled_b39000002_c1_s2 = $unsigned($signed({{1{fu_c0_int_addsub__w17__s17__s17__VLUT17_2_y[16]}}, fu_c0_int_addsub__w17__s17__s17__VLUT17_2_y}));
wire [17:0] rescaled_b39000002_c1_s3 = $unsigned($signed({{1{fu_c0_int_addsub__w17__s17__s17__VLUT17_3_y[16]}}, fu_c0_int_addsub__w17__s17__s17__VLUT17_3_y}));
// Producer-qualified local completion-value registers
reg [17:0] lreg_b39000002_c1_s2_2;
reg [17:0] lreg_b39000002_c1_s3_3;

assign stream_pin_endpoint0_available = stream_pin_endpoint0_peer;
assign stream_pin_endpoint0_handshake = endpoint0_handshake;
assign stream_pin_endpoint0_consume = endpoint0_handshake;
assign stream_pin_endpoint0_drained = 1'd1;
assign stream_pin_endpoint0_valid = stream_pin_endpoint0_peer;
assign stream_pin_endpoint0_ready = endpoint0_ready;
assign stream_pin_endpoint0_field0 = stream_pin_endpoint0_ingress0;
assign stream_pin_endpoint0_field1 = stream_pin_endpoint0_ingress1;
assign stream_pin_endpoint0_field2 = stream_pin_endpoint0_ingress2;
assign stream_pin_endpoint0_field3 = stream_pin_endpoint0_ingress3;
assign stream_pin_endpoint1_consume = 1'd0;
assign stream_pin_endpoint1_ready = 1'd0;
assign stream_pin_endpoint1_reserved = 1'd0;
assign stream_pin_endpoint1_quota = endpoint1_quota;
assign stream_pin_endpoint1_enqueue = endpoint1_enqueue;
assign stream_pin_endpoint1_release = 1'd0;
assign stream_pin_endpoint1_publication = 1'd1;
assign stream_pin_endpoint1_field0 = stream_enqueue_p1_field0;
assign stream_pin_endpoint1_field1 = stream_enqueue_p1_field1;
assign blk39000002_r0_live = (blk39000002_r0_token_q | service_reissue);
assign blk39000002_r0_c0_commit = (blk39000002_r0_c0_active & stream_capture_b2_c0_p0_ready_r0);
wire blk39000002_r0_step = (((blk39000002_r0_live & ((!blk39000002_r0_c0_active) | stream_capture_b2_c0_p0_ready_r0)) & ((!blk39000002_r0_c1_active) | stream_pin_endpoint1_available)) & ((!blk39000002_r0_c2_active) | stream_pin_endpoint1_available));
assign initial_r4096_read = (blk39000002_r0_first ? 12'd2048 : arch_r4096);
assign blk39000002_c2_branch_use_e2 = (!(|{{21{1'b0}}, arch_r4097}));
assign stream_capture_b2_c0_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = (((!(endpoint0_ready & (!endpoint0_handshake))) & (((!((stream_capture_b2_c0_p0_acquired_q | stream_capture_b2_c0_p0_take_r0) & (!blk39000002_r0_arrive))) & (blk39000002_r0_live | service_reissue)) & (!(((stream_capture_b2_c0_p0_full_r0 | stream_capture_b2_c0_p0_take_r0) & (!(blk39000002_r0_take_0 | blk39000002_r0_take_1))) | (stream_capture_b2_c0_p0_full_r0 & stream_capture_b2_c0_p0_take_r0))))) ? 1'd0 : input_capture_p0_owner_q);
assign stream_payload_b2_c1_p1_r0_f0 = {{6{rescaled_b39000002_c1_s0[17]}}, rescaled_b39000002_c1_s0};
assign stream_payload_b2_c1_p1_r0_f1 = {{6{rescaled_b39000002_c1_s1[17]}}, rescaled_b39000002_c1_s1};
assign stream_payload_b2_c2_p1_r0_f0 = {{6{lreg_b39000002_c1_s2_2[17]}}, lreg_b39000002_c1_s2_2};
assign stream_payload_b2_c2_p1_r0_f1 = {{6{lreg_b39000002_c1_s3_3[17]}}, lreg_b39000002_c1_s3_3};
assign fu_c0_int_addsub__w17__s17__s17__VLUT17_0_p0_arm0 = arch_r4104;
assign fu_c0_int_addsub__w17__s17__s17__VLUT17_1_p0_arm0 = arch_r4101;
assign fu_c0_int_addsub__w17__s17__s17__VLUT17_2_p0_arm0 = arch_r4102;
assign fu_c0_int_addsub__w17__s17__s17__VLUT17_3_p0_arm0 = arch_r4103;
always @(posedge clk) begin
    if (!rst_n) scalar_egress_pending_q <= 1'd0;
    else scalar_egress_pending_q <= ((scalar_egress_pending_q | blk39000001_r0_live) & (!(scalar_egress_pending_q & stream_pin_endpoint1_drained)));
    if (!rst_n) service_reissue_gap_q <= 13'd0;
    else service_reissue_gap_q <= (service_reissue ? 13'd6145 : ((!(|service_reissue_gap_q)) ? 13'd0 : (service_reissue_gap_q - 13'd1)));
    if (!rst_n) blk39000001_r0_token_q <= 1'd0;
    else blk39000001_r0_token_q <= (blk39000002_r0_take_0 | (blk39000001_r0_token_q & (!blk39000001_r0_live)));
    if (!rst_n) blk39000002_r0_first_q <= 1'd1;
    else blk39000002_r0_first_q <= ((blk39000002_r0_first_q | service_reissue) & (!blk39000002_r0_take_1));
    if (!rst_n) blk39000002_r0_token_q <= 1'd0;
    else blk39000002_r0_token_q <= (blk39000002_r0_take_1 | ((blk39000002_r0_token_q | service_reissue) & (!(blk39000002_r0_take_0 | blk39000002_r0_take_1))));
    if (!rst_n) blk39000002_tok_r0 <= 3'd1;
    else blk39000002_tok_r0 <= (blk39000002_r0_reset ? 3'd1 : ((blk39000002_r0_live & blk39000002_r0_step) ? ((blk39000002_tok_r0 << 1) | (blk39000002_r0_c2_active & (!blk39000002_c2_branch_use_e2))) : blk39000002_tok_r0));
    if (!rst_n) stream_capture_b2_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b2_c0_p0_full_r0 <= (((stream_capture_b2_c0_p0_full_r0 | stream_capture_b2_c0_p0_take_r0) & (!(blk39000002_r0_take_0 | blk39000002_r0_take_1))) | (stream_capture_b2_c0_p0_full_r0 & stream_capture_b2_c0_p0_take_r0));
    if (!rst_n) stream_capture_b2_c0_p0_acquired_q <= 1'd0;
    else stream_capture_b2_c0_p0_acquired_q <= ((stream_capture_b2_c0_p0_acquired_q | stream_capture_b2_c0_p0_take_r0) & (!blk39000002_r0_arrive));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((endpoint0_ready & (!endpoint0_handshake)) | (((!((stream_capture_b2_c0_p0_acquired_q | stream_capture_b2_c0_p0_take_r0) & (!blk39000002_r0_arrive))) & (blk39000002_r0_live | service_reissue)) & (!(((stream_capture_b2_c0_p0_full_r0 | stream_capture_b2_c0_p0_take_r0) & (!(blk39000002_r0_take_0 | blk39000002_r0_take_1))) | (stream_capture_b2_c0_p0_full_r0 & stream_capture_b2_c0_p0_take_r0)))));
end
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) if (rst_n) begin
    if (!((!($unsigned(2'd1) < $unsigned(({{1{1'b0}}, blk39000002_r0_c1_commit} + {{1{1'b0}}, blk39000002_r0_c2_commit})))))) $fatal(1, "schedule assertion: stream_enqueue_p1_one_writer");
end
`endif
`endif

// Architectural write networks (one-hot per context row)
wire arch_r4096_c0_we = (blk39000002_r0_live && blk39000002_r0_take_1);
wire [11:0] arch_wd_r4096_c0 = {{1{1'b0}}, arch_r4097};
wire arch_r4097_c0_we = (blk39000002_r0_live && blk39000002_commit[0]);

// Local completion-value write enables

always @(posedge clk) begin
    if (!rst_n) begin
    end else begin
        if (blk39000001_r0_live) begin
        end
        if (blk39000002_r0_live) begin
        end
        if (blk39000001_r0_live) begin
        end
        if (blk39000002_r0_take_0) begin
        end
        if (blk39000002_r0_take_1) begin
        end
    end
    if (arch_r4096_c0_we) arch_r4096 <= arch_wd_r4096_c0;
    if (arch_r4097_c0_we) arch_r4097 <= direct_out_b39000002_c0_s0_use_e0_exclude_c0_s0;
    if (stream_capture_b2_c0_p0_write) arch_r4101 <= blk39000002_write_1_0_4101_data;
    if (stream_capture_b2_c0_p0_write) arch_r4102 <= blk39000002_write_1_0_4102_data;
    if (stream_capture_b2_c0_p0_write) arch_r4103 <= blk39000002_write_1_0_4103_data;
    if (stream_capture_b2_c0_p0_write) arch_r4104 <= blk39000002_write_1_0_4104_data;
end

always @(posedge clk) begin
    if (capture_b2_c1_s2_enable_source_issue) lreg_b39000002_c1_s2_2 <= rescaled_b39000002_c1_s2;
    if (capture_b2_c1_s3_enable_source_issue) lreg_b39000002_c1_s3_3 <= rescaled_b39000002_c1_s3;
end

endmodule
