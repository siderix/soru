// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
`timescale 1ns/1fs
module phc_tb;
    wire radio_time_done;
    phc_radio_time_check radio_time_check(radio_time_done);
    `include "oran_contract.vh"
    reg clk=0, rx_clk=0, tx_clk=0, sample_clk=0, rst_n=0;
    // Split the half periods at 1 fs precision: exactly 4.069010417 ns.
    always begin #2.034505208 clk=1; #2.034505209 clk=0; end
    always #1.28 rx_clk=~rx_clk;
    always #1.28 tx_clk=~tx_clk;
    always #5 sample_clk=~sample_clk;
    reg [15:0] awaddr=0, araddr=0;
    reg [31:0] wdata=0;
    reg awvalid=0, wvalid=0, arvalid=0, bready=1, rready=1, pps=0;
    wire awready, wready, bvalid, arready, rvalid, irq;
    wire [31:0] rdata;
    wire [95:0] rx_time, tx_time;
    wire rx_locked, tx_locked, second;
    wire [47:0] second_seconds;
    reg [27:0] event_id=0;
    reg [95:0] event_ts=0;
    reg event_valid=0, join_error=0;
    radio_eth_phc dut (.clk(clk), .rst_n(rst_n),
        .s_axi_awaddr(awaddr), .s_axi_awprot(3'd0), .s_axi_awvalid(awvalid), .s_axi_awready(awready),
        .s_axi_wdata(wdata), .s_axi_wstrb(4'hf), .s_axi_wvalid(wvalid), .s_axi_wready(wready),
        .s_axi_bresp(), .s_axi_bvalid(bvalid), .s_axi_bready(bready),
        .s_axi_araddr(araddr), .s_axi_arprot(3'd0), .s_axi_arvalid(arvalid), .s_axi_arready(arready),
        .s_axi_rdata(rdata), .s_axi_rresp(), .s_axi_rvalid(rvalid), .s_axi_rready(rready), .irq(irq),
        .pps_in(pps), .second(second), .second_seconds(second_seconds), .rx_clk(rx_clk), .rx_rst(!rst_n), .tx_clk(tx_clk), .tx_rst(!rst_n),
        .sample_clk(sample_clk), .rx_ptp_time(rx_time), .tx_ptp_time(tx_time),
        .rx_ptp_locked(rx_locked), .tx_ptp_locked(tx_locked),
        .tx_event_id(event_id), .tx_event_ts(event_ts), .tx_event_valid(event_valid), .tx_join_error(join_error));
    task automatic write_word(input [15:0] addr, input [31:0] data);
        @(negedge clk); awaddr=addr; wdata=data; awvalid=1; wvalid=1;
        @(posedge clk); while (!awready || !wready) @(posedge clk);
        @(negedge clk); awvalid=0; wvalid=0;
    endtask
    task automatic read_word(input [15:0] addr, output [31:0] data);
        @(negedge clk); araddr=addr; arvalid=1;
        @(posedge clk); while (!arready) @(posedge clk);
        @(negedge clk); if (!rvalid) $fatal(1,"AXI read response missing"); data=rdata; arvalid=0;
    endtask
    task automatic set_time(input [95:0] stamp);
        write_word(ORAN_PHC_REG_SET_FNS, stamp[15:0]); write_word(ORAN_PHC_REG_SET_NS, stamp[47:16]);
        write_word(ORAN_PHC_REG_SET_SEC_L, stamp[79:48]); write_word(ORAN_PHC_REG_SET_SEC_H, stamp[95:80]);
        if (dut.time_now !== stamp) $fatal(1,"SET commit %h != %h",dut.time_now,stamp);
    endtask
    task automatic read_time(input [15:0] base, output [95:0] stamp);
        reg [31:0] data;
        read_word(base,data); stamp[15:0]=data[15:0];
        read_word(base+4,data); stamp[47:16]=data;
        read_word(base+8,data); stamp[79:48]=data;
        read_word(base+12,data); stamp[95:80]=data[15:0];
    endtask
    function automatic [63:0] fixed_time(input [95:0] stamp);
        fixed_time=((stamp[95:48]*64'd1000000000+stamp[47:16])<<16)+stamp[15:0];
    endfunction
    reg [31:0] data, nominal_fns;
    reg [95:0] before_time, stamp, capture;
    integer active_clocks=0;
    real lock_ns=0, reset_ns, max_rx_error=0, max_tx_error=0, error_ns;
    always @(posedge rx_clk) if(rst_n && rx_locked && tx_locked && lock_ns==0) lock_ns=$realtime-reset_ns;
    always @(negedge clk) begin
        if(dut.adj_active) active_clocks=active_clocks+1;
        else if(active_clocks!=0) begin
            if(active_clocks!=20) $fatal(1,"ADJ_ACTIVE count %0d",active_clocks);
            active_clocks=0;
        end
    end
    reg [95:0] previous_time=0;
    reg previous_step=0;
    integer rollovers=0;
    always @(negedge clk) begin
        if(rst_n && !dut.time_step && !previous_step) begin
            if(second !== (dut.time_now[95:48] == previous_time[95:48]+1'b1 &&
                           dut.time_now[47:16] < previous_time[47:16]))
                $fatal(1,"PHC second strobe differs from ns rollover");
            if(second) begin
                if(second_seconds !== dut.time_now[95:48]) $fatal(1,"PHC second seconds");
                rollovers=rollovers+1;
            end
        end
        previous_time=dut.time_now;
        previous_step=dut.time_step;
    end
    initial begin
        repeat(10) @(negedge clk); rst_n=1; reset_ns=$realtime;
        read_word(ORAN_PHC_REG_ID,data); if(data!=ORAN_PHC_ID) $fatal(1,"PHC ID");
        read_word(ORAN_PHC_REG_CLOCK_HZ,data); if(data!=245760000) $fatal(1,"CLOCK_HZ");
        read_word(ORAN_PHC_REG_PERIOD_FNS,nominal_fns); if(nominal_fns!=32'h11aaaaab) $fatal(1,"nominal FNS %h",nominal_fns);
        read_word(ORAN_PHC_REG_PERIOD_NS,data); if(data!=4) $fatal(1,"nominal NS");
        // SET starts a whole-ns phase. The vendor output repeats the committed
        // time once while its increment pipeline restarts; measure after that.
        set_time(96'd0);
        @(negedge clk);
        before_time=dut.time_now;
        for(integer interval=0;interval<24;interval=interval+1) begin
            repeat(768) @(negedge clk);
            if(fixed_time(dut.time_now)-fixed_time(before_time)!=(64'd3125<<16) || dut.time_now[15:0]!=0)
                $fatal(1,"nominal rate interval %0d: %h -> %h",interval,before_time,dut.time_now);
            before_time=dut.time_now;
        end
        $display("nominal: 24 intervals of 768 clocks = exactly 3125 ns, FNS=0");
        set_time({48'd0,32'd999999990,16'd0});
        // Snapshot before rollover, then deliberately stall R across it.
        @(negedge clk); araddr=ORAN_PHC_REG_TIME_FNS; arvalid=1; rready=0; before_time=dut.time_now;
        @(posedge clk); if(!arready) $fatal(1,"snapshot handshake");
        @(negedge clk); arvalid=0;
        repeat(12) @(negedge clk);
        if(!rvalid || rdata!=before_time[15:0] || dut.time_now[95:48]!=1) $fatal(1,"rollover/read stall");
        rready=1;
        read_word(ORAN_PHC_REG_TIME_NS,data); if(data!=before_time[47:16]) $fatal(1,"mixed snapshot NS");
        read_word(ORAN_PHC_REG_TIME_SEC_L,data); if(data!=0) $fatal(1,"mixed snapshot seconds");
        read_word(ORAN_PHC_REG_TIME_SEC_H,data); if(data!=0) $fatal(1,"snapshot seconds high");
        for(integer edge_index=0;edge_index<2;edge_index=edge_index+1) begin
            set_time({48'(9+edge_index),32'd999999990,16'd0});
            repeat(12) @(negedge clk);
        end
        if(rollovers<3) $fatal(1,"PHC second rollovers not exercised");
        set_time({48'h123456789abc,32'd1000,16'h5678});
        read_time(ORAN_PHC_REG_TIME_FNS,stamp); if(stamp[95:48]!=48'h123456789abc) $fatal(1,"48-bit SET seconds");
        set_time(96'd0);
        write_word(ORAN_PHC_REG_PERIOD_FNS,0);
        read_word(ORAN_PHC_REG_PERIOD_FNS,data); if(data!=nominal_fns) $fatal(1,"uncommitted period readable");
        write_word(ORAN_PHC_REG_PERIOD_NS,20);
        read_word(ORAN_PHC_REG_PERIOD_FNS,data); if(data!=0) $fatal(1,"period FNS commit");
        read_word(ORAN_PHC_REG_PERIOD_NS,data); if(data!=20) $fatal(1,"period NS commit");
        repeat(10) @(negedge clk); before_time=dut.time_now;
        repeat(768) @(negedge clk);
        // The nominal drift remains enabled: its -256 units of 2^-32 ns
        // over this window are below one output FNS unit.
        if(fixed_time(dut.time_now)-fixed_time(before_time)>(64'd15360<<16) ||
           fixed_time(dut.time_now)-fixed_time(before_time)<(64'd15360<<16)-1) $fatal(1,"PERIOD change");
        write_word(ORAN_PHC_REG_PERIOD_FNS,nominal_fns); write_word(ORAN_PHC_REG_PERIOD_NS,4);
        repeat(10) @(negedge clk);
        write_word(ORAN_PHC_REG_ADJ_FNS,32'h80000000); write_word(ORAN_PHC_REG_ADJ_NS,0); // +0.5 ns / clock
        write_word(ORAN_PHC_REG_ADJ_COUNT,20);
        read_word(ORAN_PHC_REG_ADJ_ACTIVE,data); if(data!=1) $fatal(1,"ADJ_ACTIVE did not assert");
        // Count at the vendor boundary independently of software read latency.
        wait(!dut.adj_active);
        repeat(12) @(negedge clk);
        read_word(ORAN_PHC_REG_ADJ_ACTIVE,data); if(data!=0) $fatal(1,"ADJ_ACTIVE did not clear");
        // Pair two 768-clock windows, with and without signed adjustment.
        @(negedge clk); before_time=dut.time_now;
        write_word(ORAN_PHC_REG_ADJ_COUNT,20);
        repeat(766) @(negedge clk);
        if(fixed_time(dut.time_now)-fixed_time(before_time)!=(64'd3135<<16)) $fatal(1,"positive ADJ amount/count");
        write_word(ORAN_PHC_REG_ADJ_NS,32'hffffffff); // -1 + 0.5 = -0.5 ns
        @(negedge clk); before_time=dut.time_now;
        write_word(ORAN_PHC_REG_ADJ_COUNT,20); repeat(766) @(negedge clk);
        if(fixed_time(dut.time_now)-fixed_time(before_time)!=(64'd3115<<16)) $fatal(1,"signed ADJ amount/count");
        set_time(96'd0);
        // Pin edges deliberately avoid clk. From its first sampling edge,
        // EXTTS captures the PHC exactly two radio clocks later (no PPS gating).
        @(negedge clk); #0.371 pps=1;
        @(posedge clk); capture=dut.time_now;
        repeat(2) @(posedge clk);
        stamp=dut.time_now;
        if(fixed_time(stamp)-fixed_time(capture)<(64'd8<<16) ||
           fixed_time(stamp)-fixed_time(capture)>(64'd9<<16)) $fatal(1,"EXTTS fixed 2-clock latency");
        capture=stamp;
        @(negedge clk); #0.173 pps=0;
        read_time(ORAN_PHC_REG_EXTTS_FNS,stamp); if(stamp!==capture) $fatal(1,"EXTTS asynchronous edge %h != %h",stamp,capture);
        read_word(ORAN_PHC_REG_EXTTS_STATUS,data); if(data!=0) $fatal(1,"EXTTS pop");
        // Repeated asynchronous pin edges exercise the PHC capture queue.
        repeat(6) begin
            @(negedge clk); #0.371 pps=1;
            repeat(4) @(negedge clk); #0.173 pps=0;
            repeat(4) @(negedge clk);
        end
        read_word(ORAN_PHC_REG_EXTTS_STATUS,data); if(data!=32'h80000004) $fatal(1,"EXTTS overflow %h",data);
        write_word(ORAN_PHC_REG_IRQ_ENABLE,2); if(!irq) $fatal(1,"EXTTS IRQ enable");
        write_word(ORAN_PHC_REG_IRQ_STATUS,2); if(!irq) $fatal(1,"W1C must preserve nonempty level");
        repeat(4) read_time(ORAN_PHC_REG_EXTTS_FNS,stamp);
        if(irq) $fatal(1,"EXTTS IRQ drain");
        read_word(ORAN_PHC_REG_EXTTS_STATUS,data); if(data!=32'h80000000) $fatal(1,"EXTTS sticky overflow");
        read_word(ORAN_PHC_REG_EXTTS_STATUS,data); if(data!=0) $fatal(1,"EXTTS read-clear");
        // !HEURISTIC!: 1 ms acquisition and 64 ns tracking are empirical bounds.
        // CDCs must both acquire lock within 1 ms of reset release.
        wait(rx_locked && tx_locked);
        if(lock_ns>1000000) $fatal(1,"CDC lock exceeds 1 ms");
        read_word(ORAN_PHC_REG_CDC_LOCK,data); if(data!=3) $fatal(1,"CDC lock CSR %h",data);
        repeat(10000) begin
            @(negedge rx_clk);
            error_ns=$signed(fixed_time(rx_time)-fixed_time(dut.time_now))/65536.0;
            if(error_ns<0) error_ns=-error_ns;
            if(error_ns>max_rx_error) max_rx_error=error_ns;
            error_ns=$signed(fixed_time(tx_time)-fixed_time(dut.time_now))/65536.0;
            if(error_ns<0) error_ns=-error_ns;
            if(error_ns>max_tx_error) max_tx_error=error_ns;
        end
        if(max_rx_error>64 || max_tx_error>64) $fatal(1,"CDC tracking exceeds 64 ns: RX=%f TX=%f time=%h rx=%h lock=%f",max_rx_error,max_tx_error,dut.time_now,rx_time,lock_ns);
        for(integer index=0;index<12;index=index+1) begin
            @(negedge tx_clk); event_id={4'd2,8'd7,16'(index)}; event_ts={48'd9,32'(index),16'd123}; event_valid=1;
            @(negedge tx_clk); event_valid=0;
            repeat(10) @(negedge tx_clk);
        end
        repeat(20) @(negedge clk);
        read_word(ORAN_PHC_REG_TXTS_STATUS,data); if(data!=32'h80000008) $fatal(1,"TXTS overflow %h",data);
        read_word(ORAN_PHC_REG_IRQ_STATUS,data); if(data!=1) $fatal(1,"TXTS IRQ status");
        if(irq) $fatal(1,"disabled TXTS IRQ");
        write_word(ORAN_PHC_REG_IRQ_ENABLE,1); if(!irq) $fatal(1,"TXTS IRQ enable");
        write_word(ORAN_PHC_REG_IRQ_STATUS,1); if(!irq) $fatal(1,"TXTS W1C level");
        for(integer index=0;index<8;index=index+1) begin
            read_word(ORAN_PHC_REG_TXTS_ID,data); if(data!={4'd0,4'd2,8'd7,16'(index)}) $fatal(1,"TXTS ID/order");
            read_time(ORAN_PHC_REG_TXTS_FNS,stamp); if(stamp!=={48'd9,32'(index),16'd123}) $fatal(1,"TXTS time/order");
        end
        if(irq) $fatal(1,"TXTS IRQ drain");
        read_word(ORAN_PHC_REG_TXTS_STATUS,data); if(data!=32'h80000000) $fatal(1,"TXTS sticky overflow");
        read_word(ORAN_PHC_REG_TXTS_STATUS,data); if(data!=0) $fatal(1,"TXTS read-clear");
        @(negedge tx_clk); join_error=1;
        repeat(5) @(negedge clk); read_word(ORAN_PHC_REG_TXTS_STATUS,data); if(data!=32'h40000000) $fatal(1,"join error CDC");
        read_word('hfc,data); if(data!=0) $fatal(1,"unlisted read");
        wait(radio_time_done);
        $display("PASS PHC: registers, exact rate, snapshot, SET/PERIOD/ADJ, second rollover, asynchronous EXTTS (2-clock fixed latency), FIFOs, IRQ; CDC lock=%0.3f ns (<1 ms), tracking RX=%0.6f TX=%0.6f ns (<64 ns, including SET recovery)",lock_ns,max_rx_error,max_tx_error);
        $finish;
    end
    initial begin #2000000; $fatal(1,"timeout"); end
endmodule

// Real ptp_clock rollover drives radio_timebase, with short nominal seconds.
module phc_radio_time_check(output reg done=0);
    `include "oran_contract.vh"
    reg clk=0, rst_n=0;
    always #2 clk=~clk;
    reg [15:0] awaddr=0;
    reg [31:0] wdata=0, epoch_sequence=0;
    reg writing=0;
    wire second, valid, phc_step;
    wire [47:0] tai;
    wire [31:0] seconds, cycles, count, status;
    radio_eth_phc #(.CLOCK_HZ(100)) phc(
        .clk(clk), .rst_n(rst_n), .pps_in(1'b0), .second(second), .second_seconds(tai), .time_step(phc_step),
        .s_axi_awaddr(awaddr), .s_axi_awprot(3'd0), .s_axi_awvalid(writing),
        .s_axi_wdata(wdata), .s_axi_wstrb(4'hf), .s_axi_wvalid(writing), .s_axi_bready(1'b1),
        .s_axi_araddr(16'd0), .s_axi_arprot(3'd0), .s_axi_arvalid(1'b0), .s_axi_rready(1'b1),
        .rx_clk(clk), .tx_clk(clk), .sample_clk(clk), .rx_rst(!rst_n), .tx_rst(!rst_n),
        .tx_event_id(28'd0), .tx_event_ts(96'd0), .tx_event_valid(1'b0), .tx_join_error(1'b0));
    radio_timebase #(.CLOCK_HZ(100)) radio_time(
        .clk(clk), .rst_n(rst_n), .clock_locked(1'b1), .second(second), .second_seconds(tai), .phc_step(phc_step),
        .epoch_sequence(epoch_sequence), .time_seconds(seconds), .time_cycles(cycles), .time_count(count),
        .status(status), .time_valid(valid));
    task automatic write_word(input [15:0] address, input [31:0] data);
        @(negedge clk); awaddr=address; wdata=data; writing=1;
        @(negedge clk); writing=0;
    endtask
    integer rollovers=0;
    always @(posedge clk) begin
        #0.01;
        if(valid) begin
            if(count !== 32'(64'(seconds)*100+cycles)) $fatal(1,"PHC/radio time_count identity");
            if(cycles==0) rollovers=rollovers+1;
        end
    end
    initial begin
        repeat(10) @(negedge clk); rst_n=1;
        write_word(ORAN_PHC_REG_SET_FNS,0);
        write_word(ORAN_PHC_REG_SET_NS,0);
        write_word(ORAN_PHC_REG_SET_SEC_L,ORAN_GPS_TAI_OFFSET_SECONDS+1000);
        write_word(ORAN_PHC_REG_SET_SEC_H,0);
        wait(status[1]); @(negedge clk); epoch_sequence=1;
        wait(valid); #0.02;
        if(cycles!=0 || seconds!==32'(tai-ORAN_GPS_TAI_OFFSET_SECONDS))
            $fatal(1,"Real PHC second failed hardware GPS latch");
        wait(rollovers>=3);
        // Keep the second number and nearly the current phase: native SET
        // notification must invalidate before any period/phase check can fire.
        write_word(ORAN_PHC_REG_SET_FNS,0);
        write_word(ORAN_PHC_REG_SET_NS,phc.time_now[47:16]+60000000);
        write_word(ORAN_PHC_REG_SET_SEC_L,tai[31:0]);
        write_word(ORAN_PHC_REG_SET_SEC_H,tai[47:32]);
        if(!phc_step) $fatal(1,"PHC SET did not export native step");
        @(negedge clk);
        if(valid) $fatal(1,"Native PHC step did not invalidate armed radio time");
        wait(status[1]);
        if(valid) $fatal(1,"Real PHC reacquisition reused epoch");
        @(negedge clk); epoch_sequence=2;
        wait(valid); #0.02;
        if(cycles!=0 || seconds!==32'(tai-ORAN_GPS_TAI_OFFSET_SECONDS))
            $fatal(1,"Real PHC re-arm failed hardware GPS latch");
        done=1;
    end
endmodule
