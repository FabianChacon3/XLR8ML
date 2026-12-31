
set here [file dirname [file normalize [info script]]]
set out [file normalize [lindex $argv 0]]
create_project geometry_unit [file join $out project] -part xc7a100tcsg324-1
set_property simulator_language Mixed [current_project]
add_files [file join $here conv1d_sliding_tile_v2.sv]
add_files -fileset sim_1 [file join $here tb_adaptive.sv]
set_property top tb_adaptive [get_filesets sim_1]
set_property xsim.simulate.runtime 100ms [get_filesets sim_1]
launch_simulation
close_sim
close_project
