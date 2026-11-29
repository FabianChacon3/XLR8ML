# Invoke from a writable scratch directory with the prepared NEORV32 tree.
if {$argc != 1} {
    error "Usage: vivado -mode batch -source run_xsim.tcl -tclargs <neorv32-tree>"
}
set neo [file normalize [lindex $argv 0]]
create_project axi_dma_probe [file join [pwd] xsim_dma_probe] -part xc7a100tcsg324-1
set simulation [get_filesets sim_1]
set sources [concat \
    [glob -directory [file join $neo rtl core] *.vhd] \
    [list [file join $neo rtl system_integration xbus2axi4_bridge.vhd]] \
    [glob -directory [file join $neo sim] *.vhd]]
add_files -norecurse -fileset $simulation $sources
set_property file_type {VHDL 2008} [get_files -of_objects $simulation]
set_property library neorv32 [get_files -of_objects $simulation]
set_property top neorv32_tb $simulation
set_property top_lib neorv32 $simulation
set_property xsim.simulate.runtime 10ms $simulation
update_compile_order -fileset sim_1
launch_simulation -simset sim_1 -mode behavioral
close_sim
close_project
