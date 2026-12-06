# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# Generate the Xilinx Fast Fourier Transform IP (xfft:9.1) instantiated by rtl/core/ FFT wrappers.
# Shared by IP packaging (scripts/package_ips.tcl) and Xsim simulation (sim/run_xsim.tcl).
proc soru_ensure_xfft {{target "all"}} {
    if {[llength [get_ips -quiet siderix_xfft_fe6888ffd3e64855]] == 0} {
        create_ip -vlnv xilinx.com:ip:xfft:9.1 -module_name siderix_xfft_fe6888ffd3e64855
        set_property -dict [list \
            CONFIG.aclken {false} \
            CONFIG.aresetn {true} \
            CONFIG.blocking_run_time_configuration {false} \
            CONFIG.butterfly_type {use_luts} \
            CONFIG.channels {1} \
            CONFIG.complex_mult_type {use_mults_resources} \
            CONFIG.cyclic_prefix_insertion {false} \
            CONFIG.data_format {fixed_point} \
            CONFIG.implementation_options {pipelined_streaming_io} \
            CONFIG.input_width {18} \
            CONFIG.memory_options_data {block_ram} \
            CONFIG.memory_options_hybrid {false} \
            CONFIG.memory_options_phase_factors {block_ram} \
            CONFIG.memory_options_reorder {block_ram} \
            CONFIG.number_of_stages_using_block_ram_for_data_and_phase_factors {3} \
            CONFIG.output_ordering {natural_order} \
            CONFIG.ovflo {false} \
            CONFIG.phase_factor_width {14} \
            CONFIG.rounding_modes {convergent_rounding} \
            CONFIG.run_time_configurable_transform_length {false} \
            CONFIG.scaling_options {scaled} \
            CONFIG.super_sample_rates {1} \
            CONFIG.systolicfft_inv {false} \
            CONFIG.target_clock_frequency {246} \
            CONFIG.target_data_throughput {50} \
            CONFIG.throttle_scheme {nonrealtime} \
            CONFIG.transform_length {4096} \
            CONFIG.xk_index {false} \
        ] [get_ips siderix_xfft_fe6888ffd3e64855]
        generate_target $target [get_ips siderix_xfft_fe6888ffd3e64855]
    }
}
