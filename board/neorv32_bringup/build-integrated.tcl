if {$argc != 7} {
    error "usage: build-integrated.tcl board_dir project_root copied_ip depth simulation_runtime mapping firmware"
}
lassign $argv board_dir project_root copied_ip depth simulation_runtime mapping firmware
if {$depth ni {4 8}} { error "Reduction depth must be 4 or 8" }

create_project xlr8ml_integrated [file join [pwd] vivado] -part xc7a100tcsg324-1
set_property target_language VHDL [current_project]
set_property simulator_language Mixed [current_project]
set_property ip_repo_paths [list [file normalize $copied_ip]] [current_project]
set_param general.maxThreads 8
set core_sources [glob -directory [file join $copied_ip src neorv32] *.vhd]
add_files -norecurse $core_sources
set_property library neorv32 [get_files $core_sources]
add_files -norecurse [list \
    [file join $board_dir xlr8ml_axi_echo_target.vhd] \
    [file join $board_dir xlr8ml_axi_gemm_target.vhd] \
    [file join $board_dir xlr8ml_nexys_top.vhd] \
    [file join $project_root experiments kalagi_os4x4 systolic4x4_os.sv]]
set_property file_type {VHDL 2008} [get_files -filter {FILE_TYPE == VHDL}]
add_files -fileset constrs_1 -norecurse [file join $board_dir nexys.xdc]
set_property top xlr8ml_nexys_top [get_filesets sources_1]
set_property generic "K_DEPTH=$depth" [get_filesets sources_1]
update_compile_order -fileset sources_1

if {$simulation_runtime ne "0"} {
    set sim [get_filesets sim_1]
    set bench [file join $board_dir xlr8ml_board_tb.vhd]
    add_files -fileset $sim -norecurse $bench
    set_property file_type {VHDL 2008} [get_files $bench]
    set_property top xlr8ml_board_tb $sim
    set_property top_lib xil_defaultlib $sim
    set_property generic "K_DEPTH=$depth" $sim
    set_property xsim.simulate.runtime $simulation_runtime $sim
    update_compile_order -fileset $sim
    launch_simulation -simset sim_1 -mode behavioral
    close_sim
    close_project
    return
}

set synth_args [list -top xlr8ml_nexys_top -part xc7a100tcsg324-1 -generic K_DEPTH=$depth]
if {$mapping eq "dsp"} {
    lappend synth_args -verilog_define XLR8ML_FORCE_DSP
}
synth_design {*}$synth_args
report_utilization -file utilization-synth.rpt
opt_design
place_design
route_design
report_utilization -file utilization-routed.rpt
report_utilization -hierarchical -hierarchical_depth 3 -file utilization-hierarchical.rpt
report_timing_summary -check_timing_verbose -file timing-routed.rpt
report_drc -file drc-routed.rpt
report_route_status -file route-status.rpt
set setup_path [lindex [get_timing_paths -delay_type max -max_paths 1] 0]
set hold_path [lindex [get_timing_paths -delay_type min -max_paths 1] 0]
set f [open timing-values.txt w]
puts $f "wns_ns=[get_property SLACK $setup_path]"
puts $f "whs_ns=[get_property SLACK $hold_path]"
close $f
if {[get_property SLACK $setup_path] < 0 || [get_property SLACK $hold_path] < 0} {
    error "Timing closure failed; no bitstream written."
}
write_bitstream -force xlr8ml-integrated.bit
if {$firmware eq "vww"} {
    write_checkpoint -force xlr8ml-integrated-routed.dcp
}
report_ram_utilization -file ram-routed.rpt

