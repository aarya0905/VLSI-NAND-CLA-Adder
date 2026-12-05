#!/bin/bash
cd "$(dirname "$0")"
export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"
mkdir -p sim && cd sim
iverilog -o tb_dff ../tb/tb_dff.v ../rtl/gates.v ../rtl/dff.v && vvp -n tb_dff | grep -v finish
echo
echo "Opening the waveform..."
if command -v gtkwave >/dev/null; then
  gtkwave tb_dff.vcd ../waves/tb_dff.gtkw >/dev/null 2>&1 &
elif [ -d /Applications/gtkwave.app ]; then
  open -a gtkwave --args "$PWD/tb_dff.vcd" "$PWD/../waves/tb_dff.gtkw"
elif command -v surfer >/dev/null; then
  surfer tb_dff.vcd >/dev/null 2>&1 &
else
  echo "No waveform viewer is installed. Install one with:"
  echo "    brew install surfer"
  echo "then run this file again."
fi
read -p "Press Enter to close"
