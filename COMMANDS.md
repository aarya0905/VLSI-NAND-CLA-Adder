# Commands to run the files

Start in the Final folder:

    cd ~/vlsi/Final

If a command is not found:

    export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"

## Magic (open one layout)

    cd magic && magic -T SCN6M_DEEP.09.tech27 INV

Replace INV with: INVL, NAND2, NAND3, NAND4, dff_hand, dff, pg, sumblk, cla, cla4, gating, cla8_simd, top4.
Do not open the *_route files directly, they are sub-cells.
Keep the tcltk-x11 folder inside vlsi, otherwise Magic does not start.
Check DRC in the Magic console: drc count
Big layouts: box -50 -50 7000 600, then expand, then box 0 0 1 1, then view.

## SPICE (run one testbench)

    cd spice && ngspice tb_gates.sp

Replace tb_gates.sp with:
- tb_gates.sp          gate delays
- tb_dff.sp            flip-flop clock-to-Q
- tb_dff_setup.sp      flip-flop setup sweep
- tb_cla4_critical.sp  4-bit adder critical path
- tb_cla4_worst_ab.sp  A and B changing together
- tb_top4.sp           full circuit with flip-flops (slow, about 1 minute)
- tb_simd_delay.sp     SIMD adder delay
- tb_cla8_base_delay.sp  baseline 8-bit adder delay

Type quit to leave ngspice. XQuartz must be running to show plots.

## Verilog (run one testbench)

    cd verilog && mkdir -p sim && cd sim

    iverilog -o tb_cla4 ../tb/tb_cla4.v ../rtl/gates.v ../rtl/cla4_nand.v ../rtl/cla4_behav.v && vvp tb_cla4
    iverilog -o tb_dff ../tb/tb_dff.v ../rtl/gates.v ../rtl/dff.v && vvp tb_dff
    iverilog -o tb_top4 ../tb/tb_top4.v ../rtl/cla4_behav.v ../rtl/top4.v && vvp tb_top4
    iverilog -o tb_simd8 ../tb/tb_simd8.v ../rtl/gates.v ../rtl/cla4_nand.v ../rtl/cla4_behav.v ../rtl/simd8.v && vvp tb_simd8

A passing run shows 0 errors.
Waveform (from the sim folder):

    gtkwave tb_cla4.vcd ../waves/tb_cla4.gtkw

## Synthesis (Yosys) and post-synthesis tests

    cd ~/vlsi/Final/verilog/synth && yosys -q synth.ys
    cd ../sim
    Y=$(yosys-config --datdir)
    iverilog -o post1 ../tb/tb_cla4_post.v ../synth/cla4_synth.v $Y/simcells.v && vvp post1
    iverilog -o post3 ../tb/tb_simd8_post.v ../synth/simd8_synth.v $Y/simcells.v && vvp post3

## FPGA board files test

    cd ~/vlsi/Final/verilog/sim
    iverilog -o tf ../tb/tb_fpga.v ../fpga/fpga_part1.v ../fpga/fpga_part2.v ../rtl/gates.v ../rtl/cla4_behav.v ../rtl/cla4_nand.v ../rtl/simd8.v ../rtl/top4.v && vvp tf

## Double-click files

Each folder also has .command files you can double-click:
- magic/open_<name>.command opens that layout
- spice/run_<testbench>.command runs that SPICE testbench
- verilog/run_<testbench>.command runs that Verilog testbench
- verilog/run_synthesis.command runs Yosys and the post-synthesis tests (run this once before the post-synthesis tests)
- verilog/run_fpga_files.command tests the FPGA board files

If macOS blocks one: right-click it, Open, then Open again.
