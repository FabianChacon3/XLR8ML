set here [file dirname [file normalize [info script]]]
set_param general.maxThreads 4
set standalone [expr {[llength [get_designs -quiet]] == 0}]
if {$standalone} { open_checkpoint unified-routed.dcp }
if {[catch {
if {![file exists xlr8ml-routed-sim.v]} {
    write_verilog -mode funcsim -force xlr8ml-routed-sim.v
}
set vivado_bin [file join $::env(XILINX_VIVADO) bin]
set glbl [file join $::env(XILINX_VIVADO) data verilog src glbl.v]
file copy -force [file join $here capture-saif.tcl] capture-saif.tcl
exec cmd /c [file nativename [file join $vivado_bin xvlog.bat]] -sv xlr8ml-routed-sim.v [file join $here xlr8ml_unified_power_tb.sv] $glbl > xvlog-output.log 2>@1
exec cmd /c [file nativename [file join $vivado_bin xelab.bat]] -debug typical -L unisims_ver -L unimacro_ver -L secureip xlr8ml_unified_power_tb glbl -s unified_power > xelab-output.log 2>@1
exec cmd /c [file nativename [file join $vivado_bin xsim.bat]] unified_power -tclbatch capture-saif.tcl -log xsim-window.log > xsim-output.log 2>@1
set fd [open xsim-window.log r]
set simlog [read $fd]
close $fd
foreach marker {XLR8ML_SAIF_HIT_END=1 XLR8ML_SAIF_WRITES=414 XLR8ML_SAIF_CONV_STARTS=19 XLR8ML_SAIF_VEC_STARTS=35 XLR8ML_REFERENCE_CHECK=1} {
    if {[string first $marker $simlog] < 0} { error "Missing simulation evidence: $marker" }
}
read_saif -strip_path xlr8ml_unified_power_tb/dut -out_file saif-unmatched.rpt unified-cnn1.saif
report_power -file power-unified-cnn1.rpt
set fd [open power-unified-cnn1.rpt r]
set report [read $fd]
close $fd
if {![regexp {\|\s*Confidence Level\s*\|\s*High\s*\|} $report]} { error "Power confidence is not High" }
} message options]} {
    puts stderr "Power stage failed: $message"
    if {!$standalone} { write_checkpoint -force [file join [pwd] unified-routed.dcp] }
    return -options $options $message
}
if {$standalone} { exit 0 }
