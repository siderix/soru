// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
`timescale 1ns/1fs
module mac25_tb #(parameter LINE_RATE=25);
    reg clk=0, radio_clk=0, sample_clk=0, rst=1;
    always #1.28 clk=~clk;
    // Split the half periods at 1 fs precision: exactly 4.069010417 ns.
    always begin #2.034505208 radio_clk=1; #2.034505209 radio_clk=0; end
    always #5 sample_clk=~sample_clk;
    reg [63:0] tx_data=0;
    reg [7:0] tx_keep=0;
    reg tx_valid=0, tx_last=0, corrupt=0;
    wire tx_ready, rx_valid, rx_last, rx_bad;
    wire [63:0] rx_data, xgmii_data;
    wire [7:0] rx_keep, xgmii_ctrl;
    wire [63:0] loop_data;
    wire [7:0] loop_ctrl;
    assign loop_data=xgmii_data;
    assign loop_ctrl=xgmii_ctrl;
    wire [95:0] tx_time, rx_time, tx_ts, rx_ts;
    wire [27:0] tx_id;
    wire tx_event_valid, rx_ts_valid, tx_locked, rx_locked, join_error, underflow, bad_frame, bad_fcs;
    reg [15:0] araddr=0;
    reg arvalid=0;
    wire arready, rvalid;
    wire [31:0] rdata;
    radio_eth_phc phc (.clk(radio_clk), .rst_n(!rst),
        .s_axi_awaddr(16'd0), .s_axi_awprot(3'd0), .s_axi_awvalid(1'b0), .s_axi_awready(),
        .s_axi_wdata(32'd0), .s_axi_wstrb(4'd0), .s_axi_wvalid(1'b0), .s_axi_wready(),
        .s_axi_bresp(), .s_axi_bvalid(), .s_axi_bready(1'b1),
        .s_axi_araddr(araddr), .s_axi_arprot(3'd0), .s_axi_arvalid(arvalid), .s_axi_arready(arready),
        .s_axi_rdata(rdata), .s_axi_rresp(), .s_axi_rvalid(rvalid), .s_axi_rready(1'b1), .irq(),
        .pps_in(1'b0), .rx_clk(clk), .rx_rst(rst), .tx_clk(clk), .tx_rst(rst),
        .sample_clk(sample_clk), .rx_ptp_time(rx_time), .tx_ptp_time(tx_time),
        .rx_ptp_locked(rx_locked), .tx_ptp_locked(tx_locked),
        .tx_event_id(tx_id), .tx_event_ts(tx_ts), .tx_event_valid(tx_event_valid), .tx_join_error(join_error));
    radio_eth_mac25 dut (
        .rx_clk(clk), .tx_clk(clk), .rx_rst(rst), .tx_rst(rst),
        .s_tx_tdata(tx_data), .s_tx_tkeep(tx_keep), .s_tx_tvalid(tx_valid),
        .s_tx_tlast(tx_last), .s_tx_tuser(1'b0), .s_tx_tready(tx_ready),
        .m_rx_tdata(rx_data), .m_rx_tkeep(rx_keep), .m_rx_tvalid(rx_valid),
        .m_rx_tlast(rx_last), .m_rx_tuser(rx_bad),
        .xgmii_rxd(loop_data ^ ((corrupt && loop_ctrl==0) ? 64'd1 : 64'd0)),
        .xgmii_rxc(loop_ctrl), .xgmii_txd(xgmii_data), .xgmii_txc(xgmii_ctrl),
        .tx_ptp_time(tx_time), .rx_ptp_time(rx_time), .rx_ptp_locked(rx_locked),
        .tx_event_id(tx_id), .tx_event_ts(tx_ts), .tx_event_valid(tx_event_valid), .tx_join_error(join_error),
        .rx_ptp_timestamp(rx_ts), .rx_ptp_timestamp_valid(rx_ts_valid), .tx_error_underflow(underflow),
        .rx_error_bad_frame(bad_frame), .rx_error_bad_fcs(bad_fcs));
    // Follow the same packer/admission descriptor as the O-RU envelope source.
    wire [511:0] packed_data;
    wire [63:0] packed_keep;
    wire packed_valid, packed_last, packed_bad, packed_ts_valid;
    wire [95:0] packed_ts, frame_ts;
    wire frame_valid, frame_last, frame_ts_valid;
    wire [15:0] frame_length;
    radio_eth_rx_pack #(.TIMESTAMP_WIDTH(96)) pack (
        .clk(clk), .rst(rst), .s_rx_tdata(rx_data), .s_rx_tkeep(rx_keep),
        .s_rx_tvalid(rx_valid), .s_rx_tlast(rx_last), .s_rx_tuser(rx_bad),
        .s_rx_timestamp(rx_ts), .s_rx_timestamp_valid(rx_ts_valid),
        .m_rx_tdata(packed_data), .m_rx_tkeep(packed_keep), .m_rx_tvalid(packed_valid),
        .m_rx_tlast(packed_last), .m_rx_tuser(packed_bad),
        .m_rx_timestamp(packed_ts), .m_rx_timestamp_valid(packed_ts_valid));
    radio_eth_frame #(.TIMESTAMP_WIDTH(96), .LENGTH_ENABLE(1)) stage (
        .rx_clk(clk), .rx_rst(rst), .s_rx_tdata(packed_data), .s_rx_tkeep(packed_keep),
        .s_rx_tvalid(packed_valid), .s_rx_tlast(packed_last), .s_rx_tuser(packed_bad),
        .s_rx_timestamp(packed_ts), .s_rx_timestamp_valid(packed_ts_valid),
        .clk(radio_clk), .rst_n(!rst), .m_fronthaul_tdata(), .m_fronthaul_tkeep(),
        .m_fronthaul_tvalid(frame_valid), .m_fronthaul_tlast(frame_last), .m_fronthaul_tready(1'b1),
        .m_fronthaul_timestamp(frame_ts), .m_fronthaul_timestamp_valid(frame_ts_valid),
        .m_fronthaul_length(frame_length),
        .s_fronthaul_tdata(512'd0), .s_fronthaul_tkeep(64'd0),
        .s_fronthaul_tvalid(1'b0), .s_fronthaul_tlast(1'b0), .s_fronthaul_tready(),
        .m_tx_tdata(), .m_tx_tkeep(), .m_tx_tvalid(), .m_tx_tlast(), .m_tx_tready(1'b1),
        .link_up(1'b1), .filter_low(32'd0), .filter_high(32'd0),
        .rx_frames(), .rx_drops(), .tx_frames(), .link_status());
    reg [95:0] received_ts[0:31];
    reg received_ts_valid[0:31];
    integer published=0;
    always @(posedge radio_clk) if(!rst && frame_valid && frame_last) begin
        if(frame_length !== lengths[published]) $fatal(1,"RX length lost through admission descriptor %0d",published);
        if(frame_ts!==received_ts[published] || frame_ts_valid!==received_ts_valid[published])
            $fatal(1,"RX timestamp/validity lost through admission descriptor %0d: %h/%b expected %h/%b",published,frame_ts,frame_ts_valid,received_ts[published],received_ts_valid[published]);
        published=published+1;
    end
    byte payload [0:31][0:8999];
    integer lengths[0:31], event_index[0:31];
    reg [27:0] expected_id[0:7];
    reg [95:0] stamps[0:7];
    integer sent=0, frames=0, received=0, tx_stamps=0, rx_stamps=0, bad_frames=0, events=0, early_stamps=0;
    reg [95:0] previous_tx=0, previous_rx=0;
    real lock_ns, loopback_ns=0, max_loop_error=0, delta;
    function automatic [63:0] fixed_time(input [95:0] stamp);
        fixed_time=((stamp[95:48]*64'd1000000000+stamp[47:16])<<16)+stamp[15:0];
    endfunction
    task automatic send_frame(input integer length, input integer protocol, input bit has_vlan, input integer message, input bit damage=0);
        integer base;
        for(integer index=0;index<length;index=index+1) payload[sent][index]=(sent*128+index)%256;
        lengths[sent]=length; event_index[sent]=-1;
        base=has_vlan ? 18 : 14;
        payload[sent][12]=has_vlan ? 'h81 : protocol>>8;
        payload[sent][13]=has_vlan ? 0 : protocol;
        if(has_vlan) begin
            payload[sent][14]=0; payload[sent][15]=7;
            payload[sent][16]=protocol>>8; payload[sent][17]=protocol;
        end
        payload[sent][base]='h10|message; // exercise low-nibble messageType
        payload[sent][base+4]=sent+17;
        payload[sent][base+30]='h12; payload[sent][base+31]=sent;
        if(protocol=='h88f7 && message<=3 && tx_locked) begin
            event_index[sent]=events; expected_id[events]={4'(message),8'(sent+17),8'h12,8'(sent)}; events=events+1;
        end
        corrupt=damage;
        for(integer beat=0;beat<(length+7)/8;beat=beat+1) begin
            @(negedge clk);
            tx_data=0; tx_keep=0;
            for(integer lane=0;lane<8;lane=lane+1) if(beat*8+lane<length) begin
                tx_data[lane*8+:8]=payload[sent][beat*8+lane]; tx_keep[lane]=1;
            end
            tx_valid=1; tx_last=(beat==(length+7)/8-1);
            @(posedge clk); while(!tx_ready) @(posedge clk);
        end
        @(negedge clk); tx_valid=0; tx_last=0; sent=sent+1;
    endtask
    task automatic read_word(input [15:0] address, output [31:0] data);
        @(negedge radio_clk); araddr=address; arvalid=1;
        @(posedge radio_clk); while(!arready) @(posedge radio_clk);
        @(negedge radio_clk); if(!rvalid) $fatal(1,"PHC read handshake"); data=rdata; arvalid=0;
    endtask
    always @(posedge clk) if(!rst) begin
        if(join_error || underflow || (!corrupt && (bad_frame || bad_fcs || rx_bad))) $fatal(1,"MAC/join error");
        if(tx_event_valid) begin
            if(!tx_locked) early_stamps=early_stamps+1;
            else begin
                if(tx_stamps>=events || tx_id!==expected_id[tx_stamps]) $fatal(1,"TX event identity %h index %0d",tx_id,tx_stamps);
                if(tx_ts<=previous_tx) $fatal(1,"TX time not increasing");
                previous_tx=tx_ts; stamps[tx_stamps]=tx_ts; tx_stamps=tx_stamps+1;
            end
        end
        if(rx_ts_valid && (!rx_last || !rx_valid || !rx_locked)) $fatal(1,"RX validity before lock");
        if(rx_valid) begin
            for(integer lane=0;lane<8;lane=lane+1) if(rx_keep[lane]) begin
                if(!corrupt && rx_data[lane*8+:8]!==payload[frames][received]) $fatal(1,"payload frame %0d byte %0d",frames,received);
                received=received+1;
            end
            if(rx_last) begin
                received_ts[frames]=rx_ts; received_ts_valid[frames]=rx_ts_valid;
                if(received!=lengths[frames]) $fatal(1,"frame length %0d",frames);
                if(rx_bad) bad_frames=bad_frames+1;
                if(rx_ts_valid) begin
                    if(rx_ts<=previous_rx) $fatal(1,"RX time not increasing");
                    previous_rx=rx_ts; rx_stamps=rx_stamps+1;
                end else if(frames!=0) $fatal(1,"RX time missing after lock");
                if(event_index[frames]>=0) begin
                    delta=$signed(fixed_time(rx_ts)-fixed_time(stamps[event_index[frames]]))/65536.0;
                    if(event_index[frames]==0) loopback_ns=delta;
                    delta=delta-loopback_ns; if(delta<0) delta=-delta;
                    if(delta>max_loop_error) max_loop_error=delta;
                    // The vendor CDC servo quantizes phase at 1/16 ns. Check
                    // the fixed pipeline delay within that resolution.
                    // !HEURISTIC!: One phase-comparator quantum bounds measured servo variation.
                    if(delta>0.0625) $fatal(1,"TX/RX loopback delay changed by %f ns",delta);
                end
                frames=frames+1; received=0;
            end
        end
    end
    reg [31:0] data;
    reg [95:0] stamp;
    initial begin
        repeat(10) @(negedge clk); rst=0;
        repeat(100) @(negedge clk); // release the admission FIFOs before offering a frame
        send_frame(128,'h88f7,0,0); // timestamp source has not locked yet
        repeat(100) @(negedge clk);
        if(frames!=1 || rx_stamps!=0 || early_stamps!=1) $fatal(1,"pre-lock timestamp validity");
        read_word('h70,data); if(data!=0) $fatal(1,"TX timestamp admitted before CDC lock");
        lock_ns=$realtime; wait(rx_locked && tx_locked); lock_ns=$realtime-lock_ns;
        if(lock_ns>1000000) $fatal(1,"CDC lock exceeds 1 ms");
        // Observe steady-state CDC tracking before comparing sub-ns MAC delays.
        repeat(40000) @(negedge clk);
        for(integer kind=0;kind<4;kind=kind+1) begin
            send_frame(kind%2 ? 60 : 128,'h88f7,0,kind);
            send_frame(kind%2 ? 64 : 128,'h88f7,1,kind);
        end
        send_frame(60,'h88f7,0,8); send_frame(64,'h88f7,1,11);
        send_frame(128,'h0800,0,0); send_frame(128,'h0800,1,1);
        send_frame(1464,'haefe,0,0); send_frame(1464,'haefe,1,2);
        send_frame(9000,'haefe,1,2); // the deployment's full VLAN-frame budget
        repeat(200) @(negedge clk);
        // Preserve the original bad-FCS regression.
        send_frame(128,'h0800,0,0,1);
        repeat(200) @(negedge clk); corrupt=0;
        if(published!=sent-1 || frames!=sent || bad_frames!=1 || tx_stamps!=8 || rx_stamps!=sent-1) $fatal(1,"incomplete frames/events/FCS %0d/%0d/%0d",frames,tx_stamps,rx_stamps);
        read_word('h70,data); if(data!=8) $fatal(1,"TXTS FIFO count/error/overflow %h",data);
        for(integer index=0;index<8;index=index+1) begin
            read_word('h74,data); if(data!={4'd0,expected_id[index]}) $fatal(1,"TXTS async identity");
            read_word('h78,data); stamp[15:0]=data[15:0];
            read_word('h7c,data); stamp[47:16]=data;
            read_word('h80,data); stamp[79:48]=data;
            read_word('h84,data); stamp[95:80]=data[15:0];
            if(stamp!==stamps[index]) $fatal(1,"TXTS async timestamp");
        end
        read_word('h70,data); if(data!=0) $fatal(1,"TXTS queue not drained");
        $display("PASS MAC payload/FCS and PTP metadata: %0d frames, 8 L2 events, no general/non-PTP/eCPRI entries, join error=0; CDC lock=%0.3f ns; RX-TX=%0.6f ns, max variation=%0.6f ns (<=1/16 ns), line rate=%0dG",frames,lock_ns,loopback_ns,max_loop_error,LINE_RATE);
        $finish;
    end
    initial begin #2000000; $fatal(1,"timeout"); end
endmodule
