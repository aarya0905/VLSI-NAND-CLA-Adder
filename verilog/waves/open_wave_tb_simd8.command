#!/bin/bash
cd "$(dirname "$0")/.."
export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"
mkdir -p sim && cd sim
if [ ! -f tb_simd8.vcd ]; then
  iverilog -o tb_simd8 ../tb/tb_simd8.v ../rtl/gates.v ../rtl/cla4_nand.v ../rtl/cla4_behav.v ../rtl/simd8.v && vvp -n tb_simd8 | grep -v finish
fi
if command -v gtkwave >/dev/null; then
  gtkwave tb_simd8.vcd ../waves/tb_simd8.gtkw >/dev/null 2>&1 &
elif [ -d /Applications/gtkwave.app ]; then
  open -a gtkwave --args "$PWD/tb_simd8.vcd" "$PWD/../waves/tb_simd8.gtkw"
elif command -v surfer >/dev/null; then
  surfer tb_simd8.vcd >/dev/null 2>&1 &
else
  echo
  echo "No waveform viewer is installed. Install one with:"
  echo "    brew install surfer"
  echo "then double-click this file again."
fi
read -p "Press Enter to close"
