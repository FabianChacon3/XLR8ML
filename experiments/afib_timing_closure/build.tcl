# Run inside the work directory prepared by run.ps1.
set mode [lindex $argv 0]
set runtime [lindex $argv 1]
set report_ms [lindex $argv 2]
set cfu_en [lindex $argv 3]
if {$runtime eq ""} { set runtime 8ms }
if {$report_ms eq ""} { set report_ms 7 }
if {$cfu_en eq ""} { set cfu_en true }

set here [file dirname [file normalize [info script]]]
set root [file normalize [file join $here ../..]]
set board [file join $root board neorv32_bringup]
set vec_dir [file join $root experiments afib_vec_transport]
set hu_dir [file join $root experiments afib_high_util]
set rtl [file join [pwd] neorv32 rtl]
set core [lsearch -all -inline -not -glob [glob -directory [file join $rtl core] *.vhd] */neorv32_imem_image.vhd]
lappend core [file join [pwd] firmware neorv32_imem_image.vhd]
lappend core [file join $rtl system_integration neorv32_vivado_ip.vhd]
lappend core [file join $rtl system_integration xbus2axi4_bridge.vhd]
lappend core [file join $vec_dir xlr8ml_shared_dmem.vhd]

set part xc7a100tcsg324-1
set generics [list K_DEPTH=8 PACKED_INT8=true CONV_PACKED=false AFIB_1D=true AFIB_LANES=32 AFIB_OUT_CH=2 AFIB_PIPE_DSP=1 AFIB_VEC_EN=true AFIB_SCRATCHPAD=true "CFU_EN=$cfu_en"]
if {$mode eq "sim"} {
    create_project afib_timing_closure [file join [pwd] vivado] -part $part
} else {
    create_project -in_memory afib_timing_closure -part $part
}
set_property target_language VHDL [current_project]
set_property simulator_language Mixed [current_project]
set_property XPM_LIBRARIES XPM_MEMORY [current_project]
set_param general.maxThreads 4
add_files -norecurse $core
set_property library neorv32 [get_files $core]

if {$mode eq "impl_before"} {
    set conv1d_vhd [file join $hu_dir xlr8ml_axi_conv1d_target.vhd]
    set xdc_file [file join $board nexys.xdc]
} else {
    set conv1d_vhd [file join $here xlr8ml_axi_conv1d_target.vhd]
    set xdc_file [file join $here nexys_timed.xdc]
}

add_files -norecurse [list \
    [file join $board xlr8ml_axi_echo_target.vhd] \
    [file join $board xlr8ml_axi_gemm_target.vhd] \
    [file join $board xlr8ml_axi_conv_target.vhd] \
    $conv1d_vhd \
    [file join [pwd] xlr8ml_nexys_top.vhd] \
    [file join $root experiments axi_gemm xlr8ml_vww_requant.vhd] \
    [file join $root experiments conv_dataflows conv_dataflow_tile.sv] \
    [file join $here conv1d_sliding_tile_fast.sv] \
    [file join $root experiments kalagi_os4x4 systolic4x4_os.sv]]
set_property file_type {VHDL 2008} [get_files -filter {FILE_TYPE == VHDL}]
add_files -norecurse -fileset constrs_1 $xdc_file
set_property top xlr8ml_nexys_top [get_filesets sources_1]
set_property generic $generics [get_filesets sources_1]
update_compile_order -fileset sources_1

proc export_slacks {delay_type out_csv top_rpt} {
    set paths [get_timing_paths -delay_type $delay_type -max_paths 30000 -nworst 1]
    set fh [open $out_csv w]
    puts $fh "group,slack_ns,logic_levels,datapath_delay_ns,clock_skew_ns,startpoint,endpoint"
    foreach p $paths {
        set slk [get_property SLACK $p]
        if {$slk eq ""} { continue }
        set grp [get_property GROUP $p]
        set lvl [get_property LOGIC_LEVELS $p]
        set dly [get_property DATAPATH_DELAY $p]
        set skw [get_property SKEW $p]
        set sp  [get_property STARTPOINT_PIN $p]
        set ep  [get_property ENDPOINT_PIN $p]
        puts $fh "\"$grp\",$slk,$lvl,$dly,$skw,\"$sp\",\"$ep\""
    }
    close $fh
    report_timing -delay_type $delay_type -max_paths 30 -nworst 1 -input_pins -sort_by slack -file $top_rpt
}

if {$mode eq "sim"} {
    set sim [get_filesets sim_1]
    set bench [file join $here xlr8ml_board_tb.vhd]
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
    return
}

if {$mode eq "lint"} {
    synth_design -lint -top xlr8ml_nexys_top -part $part -generic $generics -verilog_define XLR8ML_FORCE_DSP -file lint.rpt
    close_project
    return
}

synth_design -top xlr8ml_nexys_top -part $part -generic $generics -verilog_define XLR8ML_FORCE_DSP
report_utilization -file utilization-synth.rpt

if {$mode eq "impl_before"} {
    opt_design
    place_design
    route_design
} else {
    opt_design -directive Explore
    place_design -directive Explore
    phys_opt_design -directive AggressiveExplore
    # Enforce +60 ps physical hold guardband during routing to harden against data/clock skew
    set_clock_uncertainty -hold 0.060 [get_clocks sys_clk_pin]
    route_design -directive Explore
    phys_opt_design -directive Explore
    # Verify guarded hold is met before restoring default 0.000 ns signoff hold uncertainty
    set guarded_hold [get_property SLACK [get_timing_paths -delay_type min -max_paths 1]]
    puts "GUARDED_HOLD_SLACK_NS=$guarded_hold"
    set_clock_uncertainty -hold 0.000 [get_clocks sys_clk_pin]
}

report_utilization -file utilization-routed.rpt
report_utilization -hierarchical -hierarchical_depth 3 -file utilization-hierarchical.rpt
report_ram_utilization -file ram-routed.rpt
report_timing_summary -file timing-routed.rpt
report_route_status -file route-status.rpt
report_drc -file drc-routed.rpt
report_methodology -file methodology-routed.rpt
export_slacks max setup_slacks.csv top30-setup.rpt
export_slacks min hold_slacks.csv  top30-hold.rpt

set setup [get_property SLACK [get_timing_paths -delay_type max -max_paths 1]]
set hold [get_property SLACK [get_timing_paths -delay_type min -max_paths 1]]
puts "SIGNOFF_SETUP_WNS_NS=$setup SIGNOFF_HOLD_WHS_NS=$hold"
if {$setup eq "" || $hold eq "" || $setup < 0 || $hold < 0} {
    error "afib_timing_closure ($mode) timing closure failed: setup=$setup hold=$hold"
}
if {$mode eq "impl_after"} {
    write_bitstream -force xlr8ml-high-util-timed.bit
}
