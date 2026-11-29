if {$argc != 1} { error "usage: export-power-netlist.tcl routed.dcp" }
open_checkpoint [lindex $argv 0]
write_verilog -mode funcsim -force xlr8ml-routed-sim.v

