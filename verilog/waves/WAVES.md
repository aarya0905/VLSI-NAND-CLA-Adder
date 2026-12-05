# Waveform commands

## Verilog waveforms (from the Final folder)

Run the testbench once so it creates the .vcd file, then open it in a viewer.

    cd ~/vlsi/Final/verilog && mkdir -p sim && cd sim

    iverilog -o tb_cla4 ../tb/tb_cla4.v ../rtl/gates.v ../rtl/cla4_nand.v ../rtl/cla4_behav.v && vvp -n tb_cla4
    gtkwave tb_cla4.vcd ../waves/tb_cla4.gtkw

    iverilog -o tb_dff ../tb/tb_dff.v ../rtl/gates.v ../rtl/dff.v && vvp -n tb_dff
    gtkwave tb_dff.vcd ../waves/tb_dff.gtkw

    iverilog -o tb_top4 ../tb/tb_top4.v ../rtl/cla4_behav.v ../rtl/top4.v && vvp -n tb_top4
    gtkwave tb_top4.vcd ../waves/tb_top4.gtkw

    iverilog -o tb_simd8 ../tb/tb_simd8.v ../rtl/gates.v ../rtl/cla4_nand.v ../rtl/cla4_behav.v ../rtl/simd8.v && vvp -n tb_simd8
    gtkwave tb_simd8.vcd ../waves/tb_simd8.gtkw

No GTKWave? Install Surfer once and open the same .vcd file:

    brew install surfer
    surfer tb_cla4.vcd

## Double-click files (in this waves folder)

open_wave_tb_cla4.command, open_wave_tb_dff.command, open_wave_tb_top4.command, open_wave_tb_simd8.command
Each one runs the testbench if needed and opens the waveform.

## SPICE waveforms

The plot window opens by itself when the simulation ends (XQuartz must be running). Type quit to leave ngspice.

    cd ~/vlsi/Final/spice
    ngspice tb_cla4_critical.sp

Other testbenches: tb_gates.sp, tb_dff.sp, tb_dff_setup.sp, tb_cla4_worst_ab.sp, tb_top4.sp, tb_simd_delay.sp, tb_cla8_base_delay.sp
