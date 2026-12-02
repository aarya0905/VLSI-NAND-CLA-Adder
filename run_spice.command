#!/bin/bash
cd "$(dirname "$0")"
export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"
ROOT=$PWD
open -a XQuartz; export DISPLAY=:0
run() {
  python3 "$ROOT/spice/save_plot.py" "$1" "$ROOT/images/spice" 2>/dev/null
  echo "ngspice is running. The plot window opens on its own; type  quit  here to come back to the menu."
  (cd "$(dirname "$1")" && ngspice "$(basename "$1")")
}
while true; do
  echo
  echo "Run a SPICE simulation in ngspice (schematic):"
  echo "  Part I:  1) gate delays          2) flip-flop clock-to-Q     3) flip-flop setup-time sweep"
  echo "           4) CLA critical path    5) A and B changing together"
  echo "           6) full circuit of Fig. 1(i) with flip-flops (slow, about 1 minute)"
  echo "  Part II: 7) SIMD adder delay     8) baseline 8-bit adder delay"
  echo "  q) quit"
  read -p "> " k
  case $k in
    1) run spice/tb_gates.sp;; 2) run spice/tb_dff.sp;; 3) run spice/tb_dff_setup.sp;; 4) run spice/tb_cla4_critical.sp;;
    5) run spice/tb_cla4_worst_ab.sp;; 6) run spice/tb_top4.sp;; 7) run spice/tb_simd_delay.sp;; 8) run spice/tb_cla8_base_delay.sp;;
    *) break;;
  esac
done
