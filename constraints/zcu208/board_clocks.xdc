# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
create_clock -name cleaned_reference -period 100.000000000 [get_ports {cleaned_clock_p}]
set_clock_groups -asynchronous -group [get_clocks -include_generated_clocks {cleaned_reference}]
