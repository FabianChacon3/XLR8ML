# Run in a scratch directory that owns all generated project and MIG files.
if {$argc != 4} {
    error "Usage: vivado -mode batch -source run_xsim.tcl -tclargs <neorv32-tree> <imem-vhd> <mig-prj> <runtime>"
}
lassign $argv neo imem preset runtime
set here [file dirname [file normalize [info script]]]
set neo [file normalize $neo]
set imem [file normalize $imem]
set preset [file normalize $preset]

create_project ddr2_transport [file join [pwd] mig_project] -part xc7a100tcsg324-1
set_property target_language Verilog [current_project]
create_ip -name mig_7series -vendor xilinx.com -library ip -version 4.2 -module_name ddr2_mig
set mig [get_ips ddr2_mig]
set_property -dict [list CONFIG.XML_INPUT_FILE $preset] $mig
puts "DDR2_MIG_IP,[get_property IPDEF $mig],[get_property PART $mig],[get_property CONFIG.XML_INPUT_FILE $mig]"
generate_target all $mig
# The supported example project owns the device model and the FAST simulation wrapper.
open_example_project -dir [file join [pwd] example] $mig
if {[get_property NAME [current_project]] ne "ddr2_mig_ex"} {
    close_project
    open_project [file join [pwd] example ddr2_mig_ex ddr2_mig_ex.xpr]
}
set sim [get_filesets sim_1]
# The example's wave setup addresses /sim_tb_top, which this bench replaces.
set example_waves [get_files -of_objects $sim -filter {NAME =~ */xsim_options.tcl}]
if {[llength $example_waves]} { remove_files -fileset sim_1 $example_waves }

set core [lsearch -all -inline -not -glob [glob -directory [file join $neo rtl core] *.vhd] */neorv32_imem_image.vhd]
lappend core $imem
lappend core [file join $neo rtl system_integration xbus2axi4_bridge.vhd]
lappend core [file join $neo rtl system_integration neorv32_vivado_ip.vhd]
add_files -norecurse -fileset $sim $core
set_property library neorv32 [get_files $core]
set soc [file join $here ddr2_probe_soc.vhd]
set tb [file join $here ddr2_probe_tb.sv]
add_files -norecurse -fileset $sim [list $soc $tb]
set_property file_type {VHDL 2008} [get_files [concat $core [list $soc]]]
set_property top ddr2_probe_tb $sim
set_property top_lib xil_defaultlib $sim
set_property xsim.simulate.runtime $runtime $sim
update_compile_order -fileset sim_1
launch_simulation -simset sim_1 -mode behavioral
close_sim
close_project
