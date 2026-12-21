if {$argc != 2} { error "usage: report_placed.tcl checkpoint output_directory" }
set_param general.maxThreads 1
lassign $argv checkpoint out
file mkdir $out
open_checkpoint $checkpoint
report_utilization -file [file join $out utilization_placed.rpt]
report_timing_summary -report_unconstrained -file [file join $out timing_placed.rpt]
close_design
