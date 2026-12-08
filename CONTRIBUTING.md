# Contributing to SORU

Thank you for your interest in contributing to **SORU** (*Siderix O-RU*).

## Licensing of Contributions

- **Outbound repository license:** RTL, testbenches, build scripts, constraints, userspace software, and documentation are distributed under **`GPL-3.0-or-later`** (see [LICENSE](LICENSE)). Out-of-tree Linux kernel driver files (`sw/kernel/siderix_oru_net.c`, `sw/kernel/oru_dco.h`) are distributed under **`GPL-2.0-only`** (`sw/kernel/oran_record.h` and `record_test.c` under **`GPL-2.0-or-later`**).
- **External inbound contributions (anyone other than project maintainers Wuqiong Zhao and Xinyu Zhang):** Include a [DCO 1.1](https://developercertificate.org/) `Signed-off-by` trailer (`git commit -s`) certifying you have the right to submit the work. Unless agreed otherwise in writing, by submitting a pull request you also license your submitted contribution under **`Apache-2.0`** (for `GPL-3.0-or-later` paths) or **`MIT`** (for `sw/kernel/` paths) in addition to the repository's outbound GPL license, preserving flexibility to distribute SORU under both open-source and alternative/commercial license terms. *(Files modified in place retain their repository `SPDX-License-Identifier` header; standalone new external files may declare `Apache-2.0` or `MIT`, with contributor attributions recorded in `THIRD-PARTY-NOTICES.md` when applicable.)*
- Every newly added SORU-authored source file must include an `SPDX-License-Identifier` header and copyright line (`Copyright (c) 2026 SORU Contributors @ UCSD`).
- Do **not** commit proprietary AMD/Xilinx IP netlists or generated wrappers (`oru_wrapper.v`), BoardUI clock files (`8A34001_*.txt`), O-RAN Alliance specification PDFs, unlicensed YANG drafts, private keys, or SIM credentials (`K` / `OPc`).

## Before Opening a Pull Request

1. Run the repository hygiene and license check:
   ```bash
   python3 scripts/check_repo.py
   ```
2. Run the unit tests covering your changes:
   - Kernel ABI test: `gcc -Wall -Wextra -Werror sw/kernel/record_test.c -o /tmp/record_test && /tmp/record_test`
   - Python suites: `python3 -m unittest discover -s sw/deploy -p 'test_*.py'` and `sw/du` / `sw/mplane` off-NETCONF tests (see [AGENTS.md](AGENTS.md)).
   - C++ `ru_daemon` (if changing `sw/ru/`): `OCUDU_ROOT=/path/to/ocudu ./sw/ru/build.sh /tmp/soru-ru-build`
   - RTL simulation (if changing `rtl/` or `sim/`): `./sim/run_xsim.sh unit` and `./sim/run_xsim.sh core`
   - Vivado BD check (if changing `scripts/` or `constraints/`): `./scripts/run_build.sh <board> build/<board> validate`
3. Keep `rtl/core/*.v` synchronized with `rtl/core/oru_core.f` and preserve the 44-port `siderix_kernel` boundary.
4. Preserve all timing and CDC invariants described in [AGENTS.md](AGENTS.md) and [docs/bitstream-and-timing.md](docs/bitstream-and-timing.md) (never introduce blanket `set_clock_groups -asynchronous` between radio, 25GbE, and PS clock domains).
