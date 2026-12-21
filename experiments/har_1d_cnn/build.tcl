# Isolated XSim behavioral simulation for HAR-1D-CNN (NEORV32-SoC, MMIO + Xcfu dot4).
set runtime [lindex $argv 0]
set report_ms [lindex $argv 1]
if {$runtime eq ""} { set runtime 35ms }
if {$report_ms eq ""} { set report_ms 34 }

set here [file dirname [file normalize [info script]]]
set root [file normalize [file join $here ../..]]
set board [file join $root board neorv32_bringup]
set tc_dir [file join $root experiments afib_timing_closure]
set cross_dir [file join $root experiments afib_cnn4_crossover]
set rtl [file join [pwd] neorv32 rtl]
set core [lsearch -all -inline -not -glob [glob -directory [file join $rtl core] *.vhd] */neorv32_imem_image.vhd]
lappend core [file join [pwd] firmware neorv32_imem_image.vhd]
lappend core [file join $rtl system_integration neorv32_vivado_ip.vhd]
lappend core [file join $rtl system_integration xbus2axi4_bridge.vhd]

set part xc7a100tcsg324-1
set generics [list K_DEPTH=8 PACKED_INT8=true CONV_PACKED=false AFIB_1D=true AFIB_LANES=32 AFIB_OUT_CH=2 AFIB_PIPE_DSP=1 AFIB_VEC_EN=true AFIB_SCRATCHPAD=false CFU_EN=true]
create_project har_1d_cnn [file join [pwd] vivado] -part $part
set_property target_language VHDL [current_project]
set_property simulator_language Mixed [current_project]
set_property XPM_LIBRARIES XPM_MEMORY [current_project]
set_param general.maxThreads 4
add_files -norecurse $core
set_property library neorv32 [get_files $core]

add_files -norecurse [list \
    [file join $board xlr8ml_axi_echo_target.vhd] \
    [file join $board xlr8ml_axi_gemm_target.vhd] \
    [file join $board xlr8ml_axi_conv_target.vhd] \
    [file join $cross_dir xlr8ml_axi_conv1d_target.vhd] \
    [file join $tc_dir xlr8ml_nexys_top.vhd] \
    [file join $root experiments axi_gemm xlr8ml_vww_requant.vhd] \
    [file join $root experiments conv_dataflows conv_dataflow_tile.sv] \
    [file join $tc_dir conv1d_sliding_tile_fast.sv] \
    [file join $root experiments kalagi_os4x4 systolic4x4_os.sv]]
set_property file_type {VHDL 2008} [get_files -filter {FILE_TYPE == VHDL}]
add_files -norecurse -fileset constrs_1 [file join $tc_dir nexys_timed.xdc]
set_property top xlr8ml_nexys_top [get_filesets sources_1]
set_property generic $generics [get_filesets sources_1]
update_compile_order -fileset sources_1

set sim [get_filesets sim_1]
set bench [file join $tc_dir xlr8ml_board_tb.vhd]
add_files -norecurse -fileset $sim $bench
set_property file_type {VHDL 2008} [get_files $bench]
set_property top xlr8ml_board_tb $sim
set_property top_lib xil_defaultlib $sim
set_property generic [concat $generics [list "REPORT_MS=$report_ms"]] $sim
set_property xsim.simulate.runtime $runtime $sim
update_compile_order -fileset $sim
launch_simulation -simset sim_1 -mode behavioral
close_sim
close_project
