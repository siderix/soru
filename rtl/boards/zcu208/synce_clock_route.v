// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Physical clock forwarding only. The external ClockMatrix owns filtering
// and holdover; radio_eth_phc remains the only time counter.
module radio_synce_clock_route (
    (* X_INTERFACE_IGNORE = "true" *) input wire recovered_clock,
    input wire cleaned_clock_p, cleaned_clock_n,
    output wire recovery_p, recovery_n,
    output wire lmk_reference_p, lmk_reference_n
);
    // UG578: the fixed-channel primitive connects RXRECCLKOUT directly to
    // either reference output in the same quad. No fabric mux or DRP selector.
    OBUFDS_GTE4 #(.REFCLK_EN_TX_PATH(1'b1), .REFCLK_ICNTL_TX(5'b00000)) recovery (
        .I(recovered_clock), .CEB(1'b0), .O(recovery_p), .OB(recovery_n));
    wire cleaned, clock, forwarded;
    IBUFDS #(.DIFF_TERM("TRUE")) input_buffer (
        .I(cleaned_clock_p), .IB(cleaned_clock_n), .O(cleaned));
    BUFG clock_buffer (.I(cleaned), .O(clock));
    ODDRE1 forwarding_register (.C(clock), .D1(1'b1), .D2(1'b0), .SR(1'b0), .Q(forwarded));
    OBUFDS output_buffer (.I(forwarded), .O(lmk_reference_p), .OB(lmk_reference_n));
endmodule
