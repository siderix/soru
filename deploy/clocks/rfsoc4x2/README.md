# RFSoC 4x2 GPSDO 10 MHz -> 245.76 MHz O-RU Clock Profiles

Derived from RealDigital RFSoC 4x2 V3I1 schematic pages 16–20 and TI SNAS605AS (`LMK04828`) / SNAS696 (`LMX2594`).

## Clock Tree
- **External 10 MHz GPSDO (`J14 CLK_IN`):** AC-coupled with 3 dB attenuator into `LMK04828 CLKin0`.
- **VCXO (`IC34`):** `ABLJO-V-160.000MHZ` (`160.000 MHz`) on `OSCin`.
- **PLL1:** Manual `CLKin0` (`0x146=0x09`, `0x147=0x0A`, no auto-fallback to onboard Si5395 `CLKin1`), `R0=125`, `N1=2000`, `PFD1 = 80 kHz` (`10 MHz / 125 = 160 MHz / 2000`).
- **PLL2:** `VCO0 = 2457.6 MHz` (`doubler=1`, `R2=25`, `P2=2`, `N2=192`).
- **LMK04828 Outputs (`LMK04828_gpsdo_10M_245M76.txt`):**
  - `DCLK_OUT0` (`/10` = `245.76 MHz`, HSDS 8 mA) -> `REFIN_RF1` (ADC `LMX2594` IC37).
  - `SDCLK_OUT3` (`/320` = `7.68 MHz`, HSDS 8 mA) -> `DAC_228_SYSREF` (RFDC analog SYSREF).
  - `DCLK_OUT4` (`/10` = `245.76 MHz`, HSDS 8 mA) -> `REFIN_RF2` (DAC `LMX2594` IC39).
  - `DCLK_OUT8` (`/20` = `122.88 MHz`, HSDS 8 mA) -> `FPGA_REFCLK_IN` (`AN11`/`AP11` HP Bank 65, external 100R `R283`).
  - `SDCLK_OUT9` (`/320` = `7.68 MHz`, HSDS 8 mA) -> `SYSREF_FPGA` (`AP18`/`AR18` HP Bank 66, external 100R `R284`).
  - Unused `OUT6/7`, `OUT10/11`, `OUT12/13` powered down.
- **SPI Readback (`PS MIO0..5`):**
  - `STATUS_LD2` (`0x16E = 0x3B`, `PLL2_LD_MUX=7` SPI Readback, push-pull) drives `RF_PLL_SDO` through the `LMK_CSB`-gated tri-state buffer on page 16.
  - `STATUS_LD1` (`0x15F = 0x13`, `PLL1_LD_MUX=2` PLL2 DLD, push-pull) drives LED `LD14` and enables live `0x183` `RB_PLL2_LD` readback.
- **LMX2594 (`LMX2594_491M52.txt`):**
  - `245.76 MHz` input -> `7864.32 MHz` VCO -> `/16` = `491.52 MHz` on both `OUTA` and `OUTB` (`ADC2`/`DAC2`), feeding RFDC internal PLLs to `3.93216 GS/s` (`x16` -> `245.76 MHz` fabric AXIS clock) with sample-clock MTS distribution from Tile 2 through Tile 1 to Tile 0.

## Board Bring-Up Checklist
- Confirm the Linux device-tree SPI bus and chip-select indices for `ti,lmk04828` and both `ti,lmx2594` devices (set `LMK_BUS`/`LMK_CS` if different from `0`/`0`).
- Verify `0x0003/0x0004` (`0x06/0xD0`) identity readback over `STATUS_LD2` (`0x16E=0x3B`) and confirm `PLL1` + `PLL2` DLD lock (`0x182`/`0x183`) with a 10 MHz GPSDO or `8A34001-EVK` connected to `J14` (`CLK_IN`), checking input drive level (3 dB pad + MOS input `CLKin0_TYPE=1` vs bipolar `0` if sine amplitude is low).
- Verify `LMX2594` lock and RFDC MTS deterministic latency across `DAC_A` (Tile 2), `DAC_B` (Tile 0), `ADC_A` (Tile 2 ch2), and `ADC_B` (Tile 2 ch0).
