if {$argc != 2} { error "usage: report-vww-power.tcl routed.dcp activity.saif" }
lassign $argv checkpoint activity
open_checkpoint $checkpoint
read_saif -strip_path xlr8ml_power_tb/dut -out_file saif-unmatched.rpt $activity
report_power -file power-vww.rpt

