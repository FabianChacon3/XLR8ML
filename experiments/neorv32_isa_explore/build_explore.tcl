# Run inside the temporary work directory prepared by run_explore.ps1.
# Args: <mode: sim|impl> <runtime>
set mode [lindex $argv 0]
set runtime [lindex $argv 1]
if {$runtime eq ""} { set runtime 15ms }

set here [file dirname [file normalize [info script]]]
set root [file normalize [file join $here ../..]]
set tc_dir [file join $root experiments afib_timing_closure]
set rtl [file join [pwd] neorv32 rtl]

set core [lsearch -all -inline -not -glob [glob -directory [file join $rtl core] *.vhd] */neorv32_imem_image.vhd]
lappend core [file join [pwd] firmware neorv32_imem_image.vhd]
lappend core [file join $rtl system_integration neorv32_vivado_ip.vhd]
lappend core [file join $rtl system_integration xbus2axi4_bridge.vhd]

set part xc7a100tcsg324-1
set gfh [open [file join [pwd] generics.txt] r]
set generics {}
while {[gets $gfh line] >= 0} {
    set line [string trim $line]
    if {$line ne ""} { lappend generics $line }
}
close $gfh
puts "EXPLORE_GENERICS=$generics"

if {$mode eq "sim"} {
    create_project neorv32_exp [file join [pwd] vivado] -part $part
} else {
    create_project -in_memory neorv32_exp -part $part
}
set_property target_language VHDL [current_project]
set_property simulator_language Mixed [current_project]
set_property XPM_LIBRARIES XPM_MEMORY [current_project]
set_param general.maxThreads 4
add_files -norecurse $core
set_property library neorv32 [get_files $core]

set top_vhd [file join $here xlr8ml_neorv32_explore_top.vhd]
add_files -norecurse $top_vhd
set_property file_type {VHDL 2008} [get_files -filter {FILE_TYPE == VHDL}]
add_files -norecurse -fileset constrs_1 [file join $tc_dir nexys_timed.xdc]
set_property top xlr8ml_neorv32_explore_top [get_filesets sources_1]
set_property generic $generics [get_filesets sources_1]
update_compile_order -fileset sources_1

if {$mode eq "sim"} {
    set sim [get_filesets sim_1]
    set bench [file join $here tb_neorv32_explore.vhd]
    add_files -norecurse -fileset $sim $bench
    set_property file_type {VHDL 2008} [get_files $bench]
    set_property top tb_neorv32_explore $sim
    set_property top_lib xil_defaultlib $sim
    set_property generic $generics $sim
    set_property xsim.simulate.runtime $runtime $sim
    update_compile_order -fileset $sim
    launch_simulation -simset sim_1 -mode behavioral
    close_sim
    close_project
    return
}

# impl: synthesis + P&R at 100 MHz (do NOT abort on WNS < 0; record real f_max)
synth_design -top xlr8ml_neorv32_explore_top -part $part -generic $generics
report_utilization -file utilization-synth.rpt

opt_design
place_design
route_design

report_utilization -file utilization-routed.rpt
report_utilization -hierarchical -hierarchical_depth 3 -file utilization-hierarchical.rpt
report_timing_summary -file timing-routed.rpt
report_drc -file drc-routed.rpt
report_methodology -file methodology-routed.rpt

set setup [get_property SLACK [get_timing_paths -delay_type max -max_paths 1]]
set hold  [get_property SLACK [get_timing_paths -delay_type min -max_paths 1]]
puts "EXPLORE_TIMING_WNS=$setup EXPLORE_TIMING_WHS=$hold"
close_project
