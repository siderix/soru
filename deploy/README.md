# Board Clock Configurations and O-DU / O-RU Deployment Profiles

This directory provides board-specific clock register configurations (CLK104 `LMK04828` / `LMX2594` and RFSoC 4x2 GPSDO / ClockMatrix profiles) together with reference O-RAN 7.2x carrier and timing profiles for 20, 40, and 100 MHz (30 kHz SCS, 2T2R, BFP9 dynamic compression).

## Directory Layout

- `clocks/zcu208/` — ZCU208 CLK104 `LMK04828` (`10 MHz` CLKin2 -> `122.88 MHz` PL clock / `7.68 MHz` SYSREF) and `LMX2594` (`491.52 MHz` DAC2 MTS reference) profiles plus `clock_profile.json`.
- `clocks/zcu216/` — ZCU216 CLK104 `LMK04828` / `LMX2594` profiles plus `clock_profile.json` (matching ZCU208 CLK104 clock distribution with XCZU49DR `1966.08 MSPS` Quad-ADC / `3932.16 MSPS` DAC).
- `clocks/rfsoc4x2/` — RFSoC 4x2 onboard `LMK04828` (`J14` 10 MHz GPSDO or external `8A34001-EVK` -> `122.88 MHz` PL clock / `7.68 MHz` SYSREF / `245.76 MHz` LMX ref) and `LMX2594` (`491.52 MHz` ADC2/DAC2) profiles plus `clock_profile.json` and `README.md`.
- `profiles/` — Unified 20/40/100 MHz carrier contract (`carrier_20_40_100mhz.json`), O-RU reception/transmission timing windows (`ru_timing_profile.json`, `t2a_min_up = 100 us`), and reference OCUDU O-DU `gnb_*.yml` configs.

## Renesas 8A34001 ClockMatrix Base Profile (ZCU208 / ZCU216)

ZCU208 and ZCU216 use the onboard Renesas `8A34001` ClockMatrix (I2C address `0x5b`, FW `4.8.7`) to generate the `156.25 MHz` SFP0 GTY reference (`Q11`) and the PTP-disciplined `10 MHz` DCO reference (`DPLL1/FOD1 = 640 MHz`, `Q3` divider `64`, Write-Frequency mode).

Because the base ClockMatrix register export (`8A34001_20191007_100MHz_CLK0_156MHz.txt`) originates from AMD's ZCU208 BoardUI package (`RDF0562` / `XTP600`), it is not redistributed in this repository. Obtain it directly from AMD's ZCU208 BoardUI download (`zcu208_bit/BoardUI/tests/ZCU208/clockFiles/8a34001/8A34001_20191007_100MHz_CLK0_156MHz.txt`) and verify its SHA-256 digest:

```text
0deaf3345a135c4c9a6efcf2c06cb7491f42b55a267520fc8acedb12a0f5d2dc
```

On RFSoC 4x2, two synchronization modes are supported on the same bitstream:
1. **GPSDO Primary Time Source (`gpsdo_gm`)**: `10 MHz` into `J14` (`CLK_IN`) + `1PPS` into `J7` (`PPS_IN` -> `AJ13` -> `eth_phc/pps_in`). No ClockMatrix required.
2. **External ClockMatrix (`clockmatrix`)**: Connect a Renesas `8A34001-EVK` to `PMOD1` (`AW13` SCL, `AR13` SDA via onboard 3.3 V NVT2008 level shifter; set EVK `J4` / `VDD_GPIO` to `3.3 V`), optional `24.4140625 MHz` SyncE output on `PMOD1_2` (`AU13`), and `Q3/OUT3` `10 MHz` SMA into `J14`.

## O-DU / O-RU Fronthaul Timing Summary

| Parameter | O-RU Window (`ru_timing_profile.json`) | Reference O-DU (`gnb_*.yml`, `T12/T34 <= 20 us`) |
| :--- | :---: | :---: |
| DL U-Plane Reception (`t2a_min_up` / `t2a_max_up`) | `100 us` .. `390 us` | `t1a_min_up = 120 us`, `t1a_max_up = 390 us` |
| DL C-Plane Reception (`t2a_min_cp_dl` / `t2a_max_cp_dl`) | `266 us` .. `556 us` | `t1a_min_cp_dl = 286 us`, `t1a_max_cp_dl = 556 us` |
| UL C-Plane Reception (`t2a_min_cp_ul` / `t2a_max_cp_ul`) | `252 us` .. `522 us` | `t1a_min_cp_ul = 286 us`, `t1a_max_cp_ul = 535 us` |
| UL/PRACH U-Plane Transmission (`ta3_min` / `ta3_max`) | `50 us` .. `450 us` | `ta4_min = 36 us`, `ta4_max = 457 us` |
| Link Rate & Framing | 25GBASE-R, FEC off, autoneg off, MTU 1500, VLAN 5 | Matches 25GbE NIC (e.g., Intel E810 / NVIDIA ConnectX) |
