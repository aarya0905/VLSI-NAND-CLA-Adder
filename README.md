# VLSI Design Course Project

Gudipati Aarya, 2025102077. TSMC 180 nm, VDD = 1.8 V.

Part I: 4-bit NAND-only carry look-ahead adder with flip-flops. Part II: SIMD-reconfigurable 8-bit adder. Part III: Verilog and FPGA.

Report: `Gudipati_Aarya_2025102077.pdf`

## Folders

- `spice/` testbenches, `spice/netlists/` transistor netlists
- `magic/` Magic layouts (keep all `.mag` files together, the `*_route.mag` files are sub-cells)
- `verilog/rtl` design files, `verilog/tb` testbenches, `verilog/synth` Yosys script
- `verilog/fpga` FPGA design files, pin files and the two zips for upload
- `verilog/waves` GTKWave signal setups
- `tech/` TSMC 180 nm models and the Magic tech file
- `images/` figures used in the report

## Run

- `./run_spice.command` runs the SPICE simulations in ngspice
- `./run_verilog.command` runs all Verilog testbenches, synthesis and waveforms
- `./open_magic.command <name>` opens a layout, for example `top4`, `cla4` or `dff_hand`

If macOS blocks a `.command` file: right-click it, Open, then Open again.

Big layouts first show only grey boxes. In the Magic console type `box -50 -50 7000 600`, then `expand`, then `box 0 0 1 1`, then `view`.
