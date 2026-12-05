#!/bin/bash
cd "$(dirname "$0")"
export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"
(cd synth && yosys -q synth.ys && echo "synthesis done")
mkdir -p sim && cd sim
Y=$(yosys-config --datdir)
iverilog -o post1 ../tb/tb_cla4_post.v ../synth/cla4_synth.v $Y/simcells.v && vvp -n post1 | grep -v finish
iverilog -o post2 ../tb/tb_top4_post.v ../synth/top4_fpga_synth.v $Y/xilinx/cells_sim.v && vvp -n post2 | grep -v finish
iverilog -o post3 ../tb/tb_simd8_post.v ../synth/simd8_synth.v $Y/simcells.v && vvp -n post3 | grep -v finish
iverilog -o post4 ../tb/tb_simd8_post.v ../synth/simd8_fpga_synth.v $Y/xilinx/cells_sim.v && vvp -n post4 | grep -v finish
read -p "Press Enter to close"
