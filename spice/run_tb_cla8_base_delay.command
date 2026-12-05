#!/bin/bash
cd "$(dirname "$0")"
export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"
open -a XQuartz; export DISPLAY=:0
echo "baseline 8-bit adder delay"
echo "The plot opens in its own window. Type  quit  here when done."
ngspice tb_cla8_base_delay.sp
