# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# PYNQ kernel-devsrc keeps generated bounds/offsets but omits root Kbuild.
# Use the kernel's own preparation rules without attempting a kernel rebuild.
.PHONY: ru_timing_prepare
ru_timing_prepare: archprepare
	$(MAKE) $(build)=scripts/mod
