if {$argc != 1} { error "Usage: simulate.tcl <output-directory>" }
set experiment [file dirname [file normalize [info script]]]
set out [file normalize [lindex $argv 0]]
create_project dataflows [file join $out xsim] -part xc7a100tcsg324-1
set sim [get_filesets sim_1]
foreach source {conv_dataflow_tile.sv tb_conv_dataflows.sv} {
    add_files -norecurse -fileset $sim [file join $experiment $source]
}
set_property top tb_conv_dataflows $sim
set_property xsim.simulate.runtime 30us $sim
update_compile_order -fileset sim_1
launch_simulation -simset sim_1 -mode behavioral
close_sim
close_project
