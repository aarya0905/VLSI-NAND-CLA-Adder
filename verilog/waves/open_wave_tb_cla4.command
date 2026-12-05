#!/bin/bash
cd "$(dirname "$0")/.."
export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"
mkdir -p sim && cd sim
if [ ! -f tb_cla4.vcd ]; then
  iverilog -o tb_cla4 ../tb/tb_cla4.v ../rtl/gates.v ../rtl/cla4_nand.v ../rtl/cla4_behav.v && vvp -n tb_cla4 | grep -v finish
fi
if command -v gtkwave >/dev/null; then
  gtkwave tb_cla4.vcd ../waves/tb_cla4.gtkw >/dev/null 2>&1 &
elif [ -d /Applications/gtkwave.app ]; then
  open -a gtkwave --args "$PWD/tb_cla4.vcd" "$PWD/../waves/tb_cla4.gtkw"
elif command -v surfer >/dev/null; then
  surfer tb_cla4.vcd >/dev/null 2>&1 &
else
  echo
  echo "No waveform viewer is installed. Install one with:"
  echo "    brew install surfer"
  echo "then double-click this file again."
fi
read -p "Press Enter to close"
