if {$argc != 1} { error "Usage: simulate-sizes.tcl <output-directory>" }
set source_dir [file dirname [file normalize [info script]]]
set output_dir [file normalize [lindex $argv 0]]
create_project tile_sizes [file join $output_dir xsim] -part xc7a100tcsg324-1
set sim [get_filesets sim_1]
foreach name {systolic4x4_os.sv tb_systolic.sv tb_tile_sweep.sv} {
    add_files -norecurse -fileset $sim [file join $source_dir $name]
}
set_property top tb_tile_sweep $sim
set_property xsim.simulate.runtime 10us $sim
update_compile_order -fileset sim_1
launch_simulation -simset sim_1 -mode behavioral
close_sim
close_project
