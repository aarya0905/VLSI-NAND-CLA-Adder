VLSI course project - final submission
Gudipati Aarya (2025102077)

Gudipati_Aarya_2025102077.pdf   the report to submit
FPGA_lab_steps.pdf              what to do in the FPGA lab

Double-click:
  run_verilog.command   Verilog testbenches, Yosys synthesis, post-synthesis
                        simulation, FPGA board files check; then opens the
                        waveforms (GTKWave, or Surfer installed with brew)
  run_spice.command     menu of the SPICE simulations (Part I and Part II);
                        each runs in ngspice and opens its plot window
                        (type quit to go back)

Waveform pictures are saved in images/verilog and images/spice.

Folders:
  verilog/rtl     design files (gates, CLA, flip-flop, top level, SIMD)
  verilog/tb      testbenches
  verilog/synth   Yosys script (synth.ys)
  verilog/fpga    FPGA board files (Boolean board), pin files and Vivado build scripts
  verilog/waves   GTKWave signal setups (.gtkw)
  spice/          testbenches
  spice/netlists  transistor netlists (schematic)
  tech/           TSMC 180nm models and the Magic tech file

FPGA lab: copy the verilog folder to the lab PC and double-click
  verilog/fpga/build_part1.bat (Part I) or build_part2.bat (Part II).
If macOS blocks a .command file: right-click it, Open, then Open again.
magic/ : Magic layouts (run open_magic.command [cellname], default dff_hand = hand-built flip-flop; top4 = full circuit)
Understanding_Guide_and_FPGA_Steps.pdf : explanation of the whole project + what to do in the FPGA lab
