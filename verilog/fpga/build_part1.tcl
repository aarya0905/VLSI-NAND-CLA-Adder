cd [file dirname [file normalize [info script]]]
set top fpga_part1
read_verilog ../rtl/cla4_behav.v ../rtl/top4.v fpga_part1.v
read_xdc basys3_part1.xdc
synth_design -top $top -part xc7a35tcpg236-1
opt_design
place_design
route_design
report_utilization    -file ${top}_utilization.rpt
report_timing_summary -file ${top}_timing.rpt
write_bitstream -force ${top}.bit
if {[catch {
  open_hw_manager
  connect_hw_server
  open_hw_target
  set_property PROGRAM.FILE ${top}.bit [current_hw_device]
  program_hw_devices [current_hw_device]
  puts "Board programmed with ${top}.bit"
} err]} { puts "Bitstream ${top}.bit is ready; board not programmed ($err)" }
