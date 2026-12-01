if {$argc != 1} { error "Usage: synthesize-packed.tcl <output-directory>" }
set experiment [file dirname [file normalize [info script]]]
set project [file normalize [file join $experiment ../..]]
set out [file normalize [lindex $argv 0]]
file mkdir $out
set_param general.maxThreads 8
create_project -in_memory conv_packed -part xc7a100tcsg324-1
read_vhdl -vhdl2008 [list \
    [file join $project experiments axi_gemm xlr8ml_vww_requant.vhd] \
    [file join $project board neorv32_bringup xlr8ml_axi_conv_target.vhd]]
read_verilog -sv [file join $experiment conv_dataflow_tile.sv]
synth_design -mode out_of_context -top xlr8ml_axi_conv_target \
    -part xc7a100tcsg324-1 -generic [list K_DEPTH=8 PACKED_INT8=true] \
    -verilog_define XLR8ML_FORCE_DSP
create_clock -name clk -period 10.000 [get_ports clk]
report_utilization -file [file join $out utilization-packed.rpt]
report_timing_summary -file [file join $out timing-packed-synth.rpt]
write_checkpoint -force [file join $out conv-packed-synth.dcp]
close_project
