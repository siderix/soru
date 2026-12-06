// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
`timescale 1ns/1fs
module timing_monitor_tb;
    reg clk=0, radio_clk=0, rx_clk=0, rst_n=0, pps=0, step=0, run_rx=1;
    always #5 clk=~clk;
    // Clock models have +17 ppb and -40 ppb. Absolute edge scheduling avoids
    // rounding a fractional period on every tick. One virtual PPS is 100 us;
    // 20,000/12,500 counted edges give finite resolution, reported explicitly.
    initial begin
        for (longint n=1;;n++) begin
            #(n*2.5/(1.0+17e-9)-$realtime) radio_clk=~radio_clk;
        end
    end
    initial begin
        for (longint n=1;;n++) begin
            #(n*4.0/(1.0-40e-9)-$realtime) if (run_rx) rx_clk=~rx_clk;
        end
    end
    reg [15:0] araddr=0, awaddr=0;
    reg arvalid=0, rready=0, awvalid=0, wvalid=0, bready=0;
    wire arready,rvalid,awready,wready,bvalid;
    wire [31:0] rdata;
    wire [1:0] rresp,bresp;
    wire [31:0] absent_data;
    radio_timing_monitor #(.RX_HZ(0)) phase1 (
        .clk(clk), .rst_n(rst_n), .radio_clk(radio_clk), .rx_clk(1'b0), .reference_pulse(pps), .reference_step(step),
        .s_axi_awaddr(16'd0), .s_axi_awprot(3'd0), .s_axi_awvalid(1'b0), .s_axi_awready(),
        .s_axi_wdata(32'd0), .s_axi_wstrb(4'd0), .s_axi_wvalid(1'b0), .s_axi_wready(),
        .s_axi_bresp(), .s_axi_bvalid(), .s_axi_bready(1'b1),
        .s_axi_araddr(araddr), .s_axi_arprot(3'd0), .s_axi_arvalid(arvalid), .s_axi_arready(),
        .s_axi_rdata(absent_data), .s_axi_rresp(), .s_axi_rvalid(), .s_axi_rready(rready));
    radio_timing_monitor #(.RADIO_HZ(20000), .RX_HZ(12500), .PS_HZ(10000)) dut (
        .clk(clk), .rst_n(rst_n), .radio_clk(radio_clk), .rx_clk(rx_clk), .reference_pulse(pps), .reference_step(step),
        .s_axi_awaddr(awaddr), .s_axi_awprot(3'd0), .s_axi_awvalid(awvalid), .s_axi_awready(awready),
        .s_axi_wdata(32'd0), .s_axi_wstrb(4'hf), .s_axi_wvalid(wvalid), .s_axi_wready(wready),
        .s_axi_bresp(bresp), .s_axi_bvalid(bvalid), .s_axi_bready(bready),
        .s_axi_araddr(araddr), .s_axi_arprot(3'd0), .s_axi_arvalid(arvalid), .s_axi_arready(arready),
        .s_axi_rdata(rdata), .s_axi_rresp(rresp), .s_axi_rvalid(rvalid), .s_axi_rready(rready));
    task automatic read_word(input [15:0] addr, output [31:0] data, input bit error=0);
        @(negedge clk); araddr=addr; arvalid=1;
        do @(posedge clk); while(!arready);
        @(negedge clk); arvalid=0;
        wait(rvalid); data=rdata;
        if(addr >= 'h80 && addr <= 'ha8 && absent_data !== 0) $fatal(1,"absent RX reported data");
        if (rresp !== (error ? 2'b10:2'b00)) $fatal(1,"read response addr=%h",addr);
        repeat(3) begin @(negedge clk); if (!rvalid || rdata !== data) $fatal(1,"read stalled"); end
        rready=1; @(negedge clk); rready=0;
    endtask
    task automatic write_rejected(input bit data_first);
        @(negedge clk);
        if(data_first) wvalid=1; else awvalid=1;
        @(negedge clk); awvalid=0; wvalid=0;
        repeat(5) @(negedge clk);
        if(data_first) awvalid=1; else wvalid=1;
        @(negedge clk); awvalid=0; wvalid=0;
        wait(bvalid);
        repeat(3) begin @(negedge clk); if(!bvalid || bresp!=2) $fatal(1,"write response"); end
        bready=1; @(negedge clk); bready=0;
    endtask
    reg [31:0] value, seqno, nominal, lo, hi, minv, maxv, age0, age1;
    longint unsigned count;
    real ppb, bound;
    initial begin
        #200; rst_n=1;
        read_word(0,value); if(value!=32'h54494d31) $fatal(1,"ID");
        read_word('h104,value,1); read_word('h41,value,1);
        write_rejected(0); write_rejected(1);
        #1000;
        for(int n=0;n<21;n++) begin
            pps=1; #5; pps=0; #99995;
        end
        for(int bank=1;bank<=3;bank++) begin
            read_word(bank*64,seqno);
            if(seqno!=20) $fatal(1,"lost PPS bank=%d seq=%d",bank,seqno);
            read_word(bank*64+4,value); if(value!=1) $fatal(1,"snapshot flags");
            read_word(bank*64+16,minv); read_word(bank*64+24,maxv);
            if(maxv-minv>1) $fatal(1,"excess period jitter");
            read_word(bank*64+32,lo); read_word(bank*64+36,hi);
            read_word(bank*64+40,nominal); count={hi,lo};
            ppb=(real'(count)-real'(nominal)*seqno)*1e9/(real'(nominal)*seqno);
            bound=1e9/(real'(nominal)*seqno);
            if(bank==1 && (ppb-bound>17 || ppb+bound<17)) $fatal(1,"radio estimate excludes injected offset");
            if(bank==2 && (ppb-bound> -40 || ppb+bound< -40)) $fatal(1,"RX estimate excludes injected offset");
            $display("CLOCK bank=%0d periods=%0d counts=%0d ppb=%f quantization_ppb=%f",bank,seqno,count,ppb,bound);
        end
        read_word('hac,age0); run_rx=0;
        repeat(3) begin pps=1; #100; pps=0; #99900; end
        read_word('h80,value); if(value!=20) $fatal(1,"stopped RX advanced");
        read_word('hac,age1); if(age1<=age0) $fatal(1,"stopped clock hidden");
        read_word('h40,value); if(value!=23) $fatal(1,"radio stopped with RX");
        read_word('hc0,seqno); #200000; read_word('hc0,value);
        if(seqno!=value) $fatal(1,"missing PPS manufactured samples");
        @(negedge radio_clk); step=1; @(negedge radio_clk); step=0;
        #300; read_word('h40,value); if(value!=0) $fatal(1,"PHC step retained old interval");
        rst_n=0; run_rx=1; #300; rst_n=1; #300;
        read_word('h40,value); if(value!=0) $fatal(1,"reset retained data");
        // Stop RX with a snapshot outstanding, then step the PHC. The XPM
        // handshake has no reset input; its old completion must be discarded.
        pps=1; #100; pps=0; #99900;
        fork
            begin pps=1; #100; pps=0; end
            begin
                wait(dut.channel[1].present.counter.send);
                run_rx=0;
                @(negedge radio_clk); step=1; @(negedge radio_clk); step=0;
            end
        join
        #1000; read_word('h80,value); if(value!=0) $fatal(1,"stale in-flight snapshot after step");
        run_rx=1; #1000;
        read_word('h80,value); if(value!=0) $fatal(1,"stale snapshot after RX restart");
        $display("PASS timing monitor: async clocks, +/-ppb bounds, coherent counters, AXI stalls/order, clock/reference loss, PHC step, reset");
        $finish;
    end
    initial begin #5000000; $fatal(1,"timeout"); end
endmodule
