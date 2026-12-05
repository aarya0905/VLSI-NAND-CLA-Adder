#!/bin/bash
cd "$(dirname "$0")"
export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"
open -a XQuartz; export DISPLAY=:0
echo "gate delays"
echo "The plot opens in its own window. Type  quit  here when done."
ngspice tb_gates.sp
