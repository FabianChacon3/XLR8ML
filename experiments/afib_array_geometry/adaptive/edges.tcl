
set here [file dirname [file normalize [info script]]]
set root {C:/Users/Fabia/Desktop/XLR8ML_Impl}
set out [file normalize [lindex $argv 0]]
set lanes [lindex $argv 1]
set channels [lindex $argv 2]
create_project geometry_edges [file join $out project] -part xc7a100tcsg324-1
set_property simulator_language Mixed [current_project]
set_property XPM_LIBRARIES XPM_MEMORY [current_project]
add_files [file join $root experiments afib_vec_transport xlr8ml_shared_dmem.vhd]
set_property library neorv32 [get_files *xlr8ml_shared_dmem.vhd]
add_files [list [file join $here conv1d_sliding_tile_v2.sv] [file join $here xlr8ml_axi_conv1d_target_v2.vhd] [file join $root experiments axi_gemm xlr8ml_vww_requant.vhd]]
add_files -fileset sim_1 [file join $root experiments afib_array_geometry tb_transport_edges.vhd]
set_property file_type {VHDL 2008} [get_files -filter {FILE_TYPE == VHDL}]
set_property top tb_vec_dmem_edges [get_filesets sim_1]
set_property generic [list LANES=$lanes CHANNELS=$channels] [get_filesets sim_1]
set_property xsim.simulate.runtime 2ms [get_filesets sim_1]
launch_simulation
close_sim
close_project
