#!/bin/bash
cd "$(dirname "$0")"
export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"
mkdir -p sim && cd sim
iverilog -o tf ../tb/tb_fpga.v ../fpga/fpga_part1.v ../fpga/fpga_part2.v ../rtl/gates.v ../rtl/cla4_behav.v ../rtl/cla4_nand.v ../rtl/simd8.v ../rtl/top4.v && vvp -n tf | grep -v finish
read -p "Press Enter to close"
