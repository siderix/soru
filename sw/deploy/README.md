# Multi-Board Bring-Up & Synchronization Stack (`sw/deploy/`)

Host-side Python bring-up, RFDC/MTS bootstrap, board clock programming, ITU-T G.8275.1 PTP/GPSDO synchronization, TDD switch control, and gated startup tools for **SORU** across **AMD ZCU208**, **AMD ZCU216**, and **RealDigital RFSoC 4x2** (PYNQ / Linux `5.15`–`6.12`).

## Key Modules

| File / Directory | Purpose |
| :--- | :--- |
| `oru_board.py` | Release hash/timing verifier and `Platform` lifecycle manager (clocks, overlay download, RFDC/MTS, TDD switch, `ofh-ru` netdev, `ptp4l`, clean teardown) |
| `oru_network.py` | Device-tree overlay generation (incl. `xlnx,addrwidth = <33>` for Linux 6.12 / PYNQ 4.0.0 DMA bounce buffering) and `ofh-ru` 25GbE netdev lifecycle |
| `oru_sync.py` | G.8275.1 `ptp4l` launch under `SCHED_FIFO`, ClockMatrix DCO / GPSDO `EXTTS` synchronization state machine, holdover guard, and radio-epoch arming |
| `tx_switch.py` | `radio_tdd_switch` (`0xA00E_0000`) programming with fail-safe RX defaults on reset/disarm and board GPIO binding checks |
| `oran_record.py` | Python decoder for the 16-byte RX metadata envelope (matches `rtl/transport/oran_rx_metadata.v` and `sw/kernel/oran_record.h`) |
| `host_radio/` | RFDC/MTS initialization (`rfdc_binding.py`, `xrfdc_mts.patch`), clock startup, HWH contract gate, radio timebase bootstrap, `timing_monitor`, and fsync'd `startup.jsonl` tracing |
| `board_clocks/` | Renesas `8A34001` ClockMatrix, CLK104 `LMK04828`/`LMX2594`, and RFSoC 4x2 SPI/I2C clock drivers |
| `clockmatrix_cli.py` | Standalone ClockMatrix (`8A34001`) diagnostic and initialization CLI |
| `coordinator.py` | Remote release verifier, deployer, and runner over SSH (`verify`, `deploy`, `bringup`, `serve`, `run`) |
| `run_first.py`, `stage_a.py`, `run_board.sh`, `timing_acceptance.py` | Gated board entry point and Stage A timing/acceptance harness (see [FIRST-STARTUP.md](FIRST-STARTUP.md)) |
| `board.py`, `tdd.py` | Carrier descriptor validation and TDD symbol-gate mapping helpers |
| `fronthaul_link.sh` | Isolated `veth` / namespace Layer-2 VLAN-5 fronthaul fixture used by offline interop tests |
| `test_*.py` | Off-hardware Python unit tests covering board verification, RFDC/DAC binding, DMA range, clocks, IRQ affinity, TDD switches, sync/holdover, and acceptance gates |

## Hardware Safety & Synchronization Rules

- **Production PTP Launch:** `oru_sync.py` launches `ptp4l` under `chrt --fifo 50` (`-q --summary_interval -4`) with no unprivileged fallback (`PTP_REALTIME_UNAVAILABLE`), logging resolved binary SHA-256 and scheduler readbacks to `ptp-launch.json` and `sync-status.json`.
- **No Manual Register Poking:** Never write FPGA MMIO or ClockMatrix/LMK/LMX I2C/SPI registers directly while the platform is running. After overlay bring-up, `siderix_oru_net.ko` retains exclusive ownership of the ClockMatrix DCO.
- **TDD Fail-Safe Order:** Always verify RFDC/MTS lock and program `radio_tdd_switch` before unmuting `playout_permit`.
- **Two Synchronization Modes on RFSoC 4x2:**
  - `gpsdo_gm` *(default)*: `10 MHz` on `J14` + `1PPS` on `J7`; SORU serves G.8275.1 PTP (`clockClass 6`).
  - `clockmatrix`: External Renesas `8A34001-EVK` on `PMOD1` (`AW13`/`AR13`, `3.3 V`) + `Q3` `10 MHz` on `J14`; SORU runs as G.8275.1 PTP client.

## Running Off-Hardware Unit Tests

```bash
python3 -m unittest discover -s sw/deploy -p 'test_*.py'
```

See [docs/boards.md](../../docs/boards.md), [docs/e2e-orin-5gc.md](../../docs/e2e-orin-5gc.md), and [FIRST-STARTUP.md](FIRST-STARTUP.md) for board-specific wiring, clock profiles, and end-to-end deployment instructions.
