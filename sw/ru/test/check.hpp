// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// The one test check: unlike assert, it survives -DNDEBUG.
#pragma once
#include <cstdio>
#include <cstdlib>

inline void check(bool cond, const char* what) {
  if (!cond) { std::fprintf(stderr, "FAIL: %s\n", what); std::exit(1); }
}
