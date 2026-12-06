// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
`timescale 1ns/1ps
module oru_boundary_tb;
    reg clk = 0;
    always #2.034505208 clk = ~clk;
    reg rst_n = 0, armed = 0;
    reg tx_slot = 0;
  reg [31:0] sample_data = 32'h80017fff;
    reg sample_valid = 0, fir_ready = 1;
    wire [31:0] fir_data;
    wire fir_valid;
    wire [1:0] tx_faults;
    oru_tx_sample tx(clk, rst_n, armed, tx_slot, sample_data,
        sample_valid, fir_ready, fir_data, fir_valid, tx_faults);
    reg [31:0] rx_data = 32'h7fff8001;
    reg rx_valid = 0, rx_slot = 0;
    wire [31:0] sample_rx_data;
    wire sample_rx_valid, rx_fault;
    oru_rx_sample rx(clk, rst_n, rx_slot, rx_data, rx_valid,
        sample_rx_data, sample_rx_valid, rx_fault, 3'd0, );
    reg [31:0] fifo_data = 32'hffff0001;
    reg fifo_valid = 0, dac_ready = 1;
    wire fifo_ready, dac_valid;
    wire [31:0] dac_data;
    wire [1:0] dac_faults;
    oru_dac dac(clk, rst_n, armed, fifo_data, fifo_valid, dac_ready,
        fifo_ready, dac_data, dac_valid, dac_faults, 1'b1, 1'b1, );
    reg [15:0] adc_i = 16'h8001, adc_q = 16'h7fff;
    reg adc_valid_i = 0, adc_valid_q = 0, adc_fifo_ready = 1;
    wire adc_ready_i, adc_ready_q, adc_fifo_valid;
    wire [31:0] adc_fifo_data;
    wire [1:0] adc_faults;
    oru_adc adc(clk, rst_n, adc_i, adc_q, adc_valid_i, adc_valid_q,
        adc_fifo_ready, adc_ready_i, adc_ready_q, adc_fifo_data, adc_fifo_valid, adc_faults);
    reg filter_valid = 0, filter_ready = 1;
    wire filter_fault;
    oru_fir_fault fir(clk, rst_n, filter_valid, filter_ready, filter_fault, );
    task tick;
        begin @(posedge clk); #0.1; @(negedge clk); end
    endtask
    initial begin
        tick(); rst_n = 1;
        for (integer n = 0; n < 32; n = n+1) begin
            tx_slot = n % 8 == 0; #0.1;
            if (fir_valid !== (n%8 == 0) || fir_data !== 0 || dac_data !== 0)
                $fatal(1, "disarmed zero fill or cadence");
            tick();
        end
        armed = 1; tx_slot = 1; sample_valid = 1; fifo_valid = 1;
        rx_valid = 1; adc_valid_i = 1; adc_valid_q = 1; #0.1;
        if (fir_data !== sample_data || !fir_valid || dac_data !== fifo_data || !dac_valid || !fifo_ready)
            $fatal(1, "TX sample order");
        tick(); rx_valid = 0; rx_slot = 1; #0.1;
    if (sample_rx_data !== rx_data || !sample_rx_valid || adc_fifo_data !== {adc_q,adc_i} ||
            !adc_fifo_valid || !adc_ready_i || !adc_ready_q) $fatal(1, "RX sample order");
        tick();
        if (tx_faults || dac_faults || rx_fault || adc_faults || filter_fault) $fatal(1, "false service fault");
        tx_slot = 0; rx_slot = 0; rx_valid = 1; adc_valid_q = 0;
        filter_valid = 1; filter_ready = 0; fifo_valid = 0;
        repeat (3) tick;
        if (!tx_faults || !rx_fault || !adc_faults || !filter_fault || !dac_faults)
            $fatal(1, "missing physical service fault tx=%0d rx=%0d adc=%0d fir=%0d dac=%0d", tx_faults, rx_fault, adc_faults, filter_fault, dac_faults);
        sample_valid = 0; rx_valid = 0; adc_valid_q = 1;
        fifo_valid = 1; filter_ready = 1; tick();
        if (!tx_faults || !rx_fault || !adc_faults || !filter_fault || !dac_faults)
            $fatal(1, "fault did not remain sticky");
        armed = 0; rst_n = 0; tick();
        if (tx_faults || dac_faults || rx_fault || adc_faults || filter_fault) $fatal(1, "RF reset did not clear faults");
        rst_n = 1; armed = 1; tx_slot = 1; fir_ready = 0;
        adc_fifo_ready = 0; dac_ready = 0; tick();
        if (!tx_faults || !adc_faults || !dac_faults) $fatal(1, "unstallable sink failure");
        $display("PASS RF boundary: cadence, IQ order, zero fill, sticky faults, reset");
        $finish;
    end
    initial begin #10000; $fatal(1,"RF boundary timeout"); end
endmodule
