# Gated Board Startup & Operational Guardrails (`FIRST-STARTUP.md`)

`sw/deploy/run_first.py`, `sw/deploy/stage_a.py`, `sw/deploy/run_board.sh`, and `sw/deploy/timing_acceptance.py` implement the deterministic, gated startup sequence used during hardware-in-the-loop bring-up of packaged SORU releases.

## Host Clock & TAI-UTC Convention

- The O-RU platform owner and Stage A monitor synchronize Linux `CLOCK_REALTIME` from the hardware PHC (`eth_phc`); no follower writes back into the PHC.
- Valid PTP `timePropertiesDS` supplies `TAI - UTC` when locked; otherwise `ru_calibration.json` (`ptp.tai_utc_offset_s`) supplies the laboratory offset. No offset is hardcoded in source.
- A missing calibration offset refuses startup before touching hardware, and a conflicting non-zero kernel TAI offset refuses with `HOST_CLOCK_TAI_MISMATCH`.

## Real-Time Daemon Scheduling

- To pin `ru_daemon` on the board, set both `ORU_DAEMON_CPU` and `ORU_DAEMON_FIFO_PRIORITY` (strictly positive and below the `ptp4l` `SCHED_FIFO` priority `50`).
- Startup verifies actual scheduling policy, priority, and CPU affinity after readiness, records them in the run receipt, and stops/mutes RF immediately on mismatch.

## Durable Startup Boundary Tracing (`startup.jsonl`)

`Platform.start` and `load_radio` append structured JSONL records to `results/state/startup.jsonl` before and after every hardware boundary (with UTC timestamp, monotonic clock, and PID):

1. ClockMatrix open / configure / close
2. Device-tree overlay parse and FPGA download
3. `LMK04828` / `LMX2594` programming and SPI readback / PLL lock
4. `timing_monitor` mapping, identity check, and PS clock-alive gate
5. Arm clear, RFDC/MTS initialization, per-converter start, and final MTS

Each line, its directory, and the parent state directory are `fsync()`'d before flushing to the console so a lone `before` record pinpoints any stalled hardware call (for example, an unclocked AXI transaction). Exceptions emit a `failed` boundary and execute normal cleanup.

## Operational Guardrails

- **Do not write hardware registers manually** (`devmem`, `/dev/mem`, or ad-hoc PYNQ MMIO) or reprogram ClockMatrix / LMK / LMX over I2C/SPI out of band. Only the bring-up runner initializes clocks, and `siderix_oru_net.ko` owns the ClockMatrix DCO thereafter.
- **Do not bypass hash, timing, or acceptance gates** or silently widen radio-time checks. A failed gate aborts the run and preserves all logs and receipts for offline analysis.
- **Keep a captured USB-UART console attached** when qualifying new boards, clock cables, or kernel images.
