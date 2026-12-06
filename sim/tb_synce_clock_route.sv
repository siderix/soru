// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
`timescale 1ps/1ps
module synce_clock_route_tb;
    reg recovered=0, cleaned=0;
    always #1280 recovered=~recovered;
    always #50000 cleaned=~cleaned;
    wire recovery_p, recovery_n, lmk_p, lmk_n;
    radio_synce_clock_route dut (.recovered_clock(recovered),
        .cleaned_clock_p(cleaned), .cleaned_clock_n(~cleaned),
        .recovery_p(recovery_p), .recovery_n(recovery_n),
        .lmk_reference_p(lmk_p), .lmk_reference_n(lmk_n));
    integer recovered_edges=0, cleaned_edges=0;
    reg checking=0;
    time last_recovered, last_cleaned;
    always @(posedge recovery_p) if(checking) begin
        if(recovered_edges && $time-last_recovered!=2560) $fatal(1,"recovered clock period changed");
        last_recovered=$time; recovered_edges=recovered_edges+1;
    end
    always @(posedge lmk_p) if(checking) begin
        if(cleaned_edges && $time-last_cleaned!=100000) $fatal(1,"cleaned clock period changed");
        last_cleaned=$time; cleaned_edges=cleaned_edges+1;
    end
    initial begin
        #200000; checking=1;
        #100000000;
        if(recovered_edges<39062 || recovered_edges>39063 || cleaned_edges!=1000)
            $fatal(1,"missing clock edges: recovered=%0d cleaned=%0d",recovered_edges,cleaned_edges);
        #100;
        if(recovery_p!==~recovery_n || lmk_p!==~lmk_n) $fatal(1,"differential polarity");
        $display("PASS SyncE forwarding: recovered=%0d cleaned=%0d",recovered_edges,cleaned_edges);
        $finish;
    end
endmodule
