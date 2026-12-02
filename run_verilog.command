#!/bin/bash
cd "$(dirname "$0")/verilog"
export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"
mkdir -p sim && cd sim
Y=$(yosys-config --datdir)
echo "=== Verilog testbenches"
iverilog -o tb_cla4  ../tb/tb_cla4.v  ../rtl/gates.v ../rtl/cla4_nand.v ../rtl/cla4_behav.v && vvp -n tb_cla4 | grep -vE "VCD|finish"
iverilog -o tb_dff   ../tb/tb_dff.v   ../rtl/gates.v ../rtl/dff.v && vvp -n tb_dff | grep -vE "VCD|finish"
iverilog -o tb_top4  ../tb/tb_top4.v  ../rtl/cla4_behav.v ../rtl/top4.v && vvp -n tb_top4 | grep -vE "VCD|finish"
iverilog -o tb_simd8 ../tb/tb_simd8.v ../rtl/gates.v ../rtl/cla4_nand.v ../rtl/cla4_behav.v ../rtl/simd8.v && vvp -n tb_simd8 | grep -vE "VCD|finish"
echo "=== Yosys synthesis"
(cd ../synth && yosys -q synth.ys && echo "synthesis done (reports in verilog/synth)")
echo "=== Post-synthesis simulation"
iverilog -o post1 ../tb/tb_cla4_post.v ../synth/cla4_synth.v $Y/simcells.v && vvp -n post1 | grep -v finish
iverilog -o post2 ../tb/tb_top4_post.v ../synth/top4_fpga_synth.v $Y/xilinx/cells_sim.v && vvp -n post2 | grep -v finish
iverilog -o post3 ../tb/tb_simd8_post.v ../synth/simd8_synth.v $Y/simcells.v && vvp -n post3 | grep -v finish
iverilog -o post4 ../tb/tb_simd8_post.v ../synth/simd8_fpga_synth.v $Y/xilinx/cells_sim.v && vvp -n post4 | grep -v finish
echo "=== FPGA board files"
iverilog -o tf ../tb/tb_fpga.v ../fpga/fpga_part1.v ../fpga/fpga_part2.v ../rtl/gates.v ../rtl/cla4_behav.v ../rtl/cla4_nand.v ../rtl/simd8.v ../rtl/top4.v && vvp -n tf | grep -v finish
cd ..
for t in tb_cla4 tb_dff tb_top4 tb_simd8; do python3 waves/save_wave.py $t ../images/verilog 2>/dev/null && echo "image saved: images/verilog/$t.png"; done
viewer() {
  if command -v gtkwave >/dev/null; then gtkwave "sim/$1.vcd" "waves/$1.gtkw" >/dev/null 2>&1 &
  elif [ -d /Applications/gtkwave.app ]; then open -a gtkwave --args "$PWD/sim/$1.vcd" "$PWD/waves/$1.gtkw"
  else
    command -v surfer >/dev/null || { echo "Installing the Surfer waveform viewer (one time)..."; brew install surfer; }
    surfer "sim/$1.vcd" >/dev/null 2>&1 &
  fi
}
while true; do
  echo
  echo "Open a waveform:  1) 4-bit CLA   2) flip-flop   3) registered adder   4) SIMD adder   q) quit"
  read -p "> " k
  case $k in 1) viewer tb_cla4;; 2) viewer tb_dff;; 3) viewer tb_top4;; 4) viewer tb_simd8;; *) break;; esac
done
