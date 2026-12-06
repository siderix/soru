// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
#pragma once
#include <sys/mman.h>
#include <cerrno>
#include <cstring>
#include <stdexcept>
#include <string>
namespace nrru {
inline void lockServiceMemory(int (*lock)(int) = ::mlockall) {
  if (lock(MCL_CURRENT | MCL_FUTURE))
    throw std::runtime_error(std::string("mlockall(MCL_CURRENT | MCL_FUTURE) refused: ") + std::strerror(errno));
}
}  // namespace nrru
