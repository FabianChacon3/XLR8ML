# Run the NEORV32 mixed-language testbench in Vivado XSim.
# Invoke from a writable scratch directory.
if {$argc < 2 || $argc > 3} {
    error "Usage: vivado -mode batch -source run_xsim.tcl -tclargs <neorv32-tree> <systolic4x4_os.sv> ?runtime?"
}
set runtime [expr {$argc == 3 ? [lindex $argv 2] : "10ms"}]

set neo [file normalize [lindex $argv 0]]
set array_rtl [file normalize [lindex $argv 1]]
set bench [file join $neo sim neorv32_tb.vhd]
foreach input [list $bench $array_rtl] {
    if {![file isfile $input]} {
        error "Required XSim source is missing: $input"
    }
}

set work_dir [file join [pwd] xsim_gemm_[pid]]
create_project axi_gemm $work_dir -part xc7a100tcsg324-1
set_property target_language VHDL [current_project]
set_property simulator_language Mixed [current_project]

set vhdl_sources [concat \
    [glob -nocomplain -directory [file join $neo rtl core] *.vhd] \
    [glob -nocomplain -directory [file join $neo rtl system_integration] xbus2axi4_bridge.vhd] \
    [glob -nocomplain -directory [file join $neo sim] *.vhd]]

set simulation [get_filesets sim_1]
add_files -norecurse -fileset $simulation $vhdl_sources
add_files -norecurse -fileset $simulation [list $array_rtl]
set_property file_type {VHDL 2008} [get_files -of_objects $simulation -filter {FILE_TYPE == VHDL}]
set_property library neorv32 [get_files -of_objects $simulation]
set_property top neorv32_tb $simulation
set_property top_lib neorv32 $simulation
set_property xsim.simulate.runtime $runtime $simulation
if {$argc == 3} {
    set batch_script [file normalize [file join [pwd] vww_simulation.tcl]]
    set file_id [open $batch_script w]
    puts $file_id [list run $runtime]
    close $file_id
    set_property xsim.simulate.custom_tcl $batch_script $simulation
}
update_compile_order -fileset sim_1

launch_simulation -simset sim_1 -mode behavioral
close_sim
close_project
