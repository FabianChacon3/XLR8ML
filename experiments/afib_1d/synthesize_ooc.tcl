if {$argc != 1} { error "Usage: synthesize_ooc.tcl <output-directory>" }
set experiment [file dirname [file normalize [info script]]]
set project [file normalize [file join $experiment ../..]]
set out [file normalize [lindex $argv 0]]
file mkdir $out

set neo_tmp [file join $out neo_src]
file mkdir $neo_tmp
exec tar -xzf [file join $project vendor neorv32-6232d44c.tar.gz] -C $neo_tmp \
    neorv32/rtl/core/neorv32_package.vhd neorv32/rtl/core/neorv32_prim.vhd neorv32/rtl/system_integration/xbus2axi4_bridge.vhd

set_param general.maxThreads 8
create_project -in_memory conv1d_ooc -part xc7a100tcsg324-1
read_vhdl -vhdl2008 [list \
    [file join $neo_tmp neorv32 rtl core neorv32_package.vhd] \
    [file join $neo_tmp neorv32 rtl core neorv32_prim.vhd] \
    [file join $neo_tmp neorv32 rtl system_integration xbus2axi4_bridge.vhd] \
    [file join $project experiments axi_gemm xlr8ml_vww_requant.vhd] \
    [file join $experiment xlr8ml_axi_conv1d.vhd]]
set_property library neorv32 [get_files [list \
    [file join $neo_tmp neorv32 rtl core neorv32_package.vhd] \
    [file join $neo_tmp neorv32 rtl core neorv32_prim.vhd] \
    [file join $neo_tmp neorv32 rtl system_integration xbus2axi4_bridge.vhd]]]
read_verilog -sv [file join $experiment conv1d_sliding_tile.sv]
synth_design -mode out_of_context -top xlr8ml_axi_conv1d -part xc7a100tcsg324-1
create_clock -name clk -period 10.000 [get_ports clk]
report_utilization -file [file join $out utilization-ooc.rpt]
report_ram_utilization -file [file join $out ram-ooc.rpt]
report_timing_summary -file [file join $out timing-ooc.rpt]
file delete -force $neo_tmp
close_project
