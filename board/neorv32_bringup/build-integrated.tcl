if {$argc < 7 || $argc > 14} {
    error "usage: build-integrated.tcl board_dir project_root vendored|packaged_ip depth simulation_runtime mapping firmware ?packed_int8? ?imem_image? ?accelerator? ?afib_lanes? ?afib_out_ch? ?afib_pipe_dsp? ?afib_vec_en?"
}
lassign $argv board_dir project_root core_source depth simulation_runtime mapping firmware packed imem_image accelerator afib_lanes afib_out_ch afib_pipe_dsp afib_vec_en
if {$accelerator eq ""} { set accelerator gemm }
if {$accelerator ni {gemm conv conv1d}} { error "Accelerator must be gemm, conv, or conv1d" }
if {$afib_lanes eq ""} { set afib_lanes 16 }
if {$afib_out_ch eq ""} { set afib_out_ch 2 }
if {$afib_pipe_dsp eq ""} { set afib_pipe_dsp 0 }
if {$afib_vec_en eq ""} { set afib_vec_en false }
if {$depth ni {4 8}} { error "Reduction depth must be 4 or 8" }
if {$packed eq ""} { set packed false }
if {$packed ni {true false} || ($packed && $depth != 8)} {
    error "PACKED_INT8 requires a boolean and K_DEPTH=8 when enabled."
}
set board_dir [file normalize $board_dir]
set project_root [file normalize $project_root]
if {$core_source eq "vendored"} {
    if {$imem_image eq ""} { error "The vendored build requires a compiled IMEM image." }
    set extract_dir [file join [pwd] vendor-core]
    file mkdir $extract_dir
    exec tar.exe -xzf [file join $project_root vendor neorv32-6232d44c.tar.gz] -C $extract_dir
    set rtl [file join $extract_dir neorv32 rtl]
    set integration [file join $rtl system_integration]
    set core_sources [glob -directory [file join $rtl core] *.vhd]
    lappend core_sources [file join $integration neorv32_vivado_ip.vhd] [file join $integration xbus2axi4_bridge.vhd]
} else {
    set core_sources [glob -directory [file join [file normalize $core_source] src neorv32] *.vhd]
}
if {$imem_image ne ""} {
    set imem_image [file normalize $imem_image]
    if {![file isfile $imem_image]} { error "Missing compiled IMEM image: $imem_image" }
    set selected [list]
    foreach source $core_sources {
        if {[file tail $source] ne "neorv32_imem_image.vhd"} { lappend selected $source }
    }
    set core_sources [concat $selected [list $imem_image]]
}
set conv_packed [expr {$accelerator eq "conv" ? "true" : "false"}]
set afib_1d [expr {$accelerator eq "conv1d" ? "true" : "false"}]
set generics [list K_DEPTH=$depth PACKED_INT8=$packed CONV_PACKED=$conv_packed AFIB_1D=$afib_1d AFIB_LANES=$afib_lanes AFIB_OUT_CH=$afib_out_ch AFIB_PIPE_DSP=$afib_pipe_dsp AFIB_VEC_EN=$afib_vec_en]

if {$simulation_runtime eq "0"} {
    create_project -in_memory xlr8ml_integrated -part xc7a100tcsg324-1
} else {
    create_project xlr8ml_integrated [file join [pwd] vivado] -part xc7a100tcsg324-1
}
set_property target_language VHDL [current_project]
set_property simulator_language Mixed [current_project]
set_param general.maxThreads 4
add_files -norecurse $core_sources
set_property library neorv32 [get_files $core_sources]
add_files -norecurse [list \
    [file join $board_dir xlr8ml_axi_echo_target.vhd] \
    [file join $board_dir xlr8ml_axi_gemm_target.vhd] \
    [file join $board_dir xlr8ml_axi_conv_target.vhd] \
    [file join $board_dir xlr8ml_axi_conv1d_target.vhd] \
    [file join $board_dir xlr8ml_nexys_top.vhd] \
    [file join $project_root experiments axi_gemm xlr8ml_vww_requant.vhd] \
    [file join $project_root experiments conv_dataflows conv_dataflow_tile.sv] \
    [file join $project_root experiments afib_1d conv1d_sliding_tile.sv] \
    [file join $project_root experiments kalagi_os4x4 systolic4x4_os.sv]]
set_property file_type {VHDL 2008} [get_files -filter {FILE_TYPE == VHDL}]
add_files -fileset constrs_1 -norecurse [file join $board_dir nexys.xdc]
set_property top xlr8ml_nexys_top [get_filesets sources_1]
set_property generic $generics [get_filesets sources_1]
update_compile_order -fileset sources_1

if {$simulation_runtime ne "0"} {
    set sim [get_filesets sim_1]
    set bench [file join $board_dir xlr8ml_board_tb.vhd]
    add_files -fileset $sim -norecurse $bench
    set_property file_type {VHDL 2008} [get_files $bench]
    set_property top xlr8ml_board_tb $sim
    set_property top_lib xil_defaultlib $sim
    set_property generic $generics $sim
    set_property xsim.simulate.runtime $simulation_runtime $sim
    update_compile_order -fileset $sim
    launch_simulation -simset sim_1 -mode behavioral
    close_sim
    close_project
    return
}

set synth_args [list -top xlr8ml_nexys_top -part xc7a100tcsg324-1 -generic $generics]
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
report_timing -max_paths 10 -file timing-paths.rpt
report_drc -file drc-routed.rpt
report_methodology -file methodology-routed.rpt
report_route_status -file route-status.rpt
report_ram_utilization -file ram-routed.rpt
set setup_path [lindex [get_timing_paths -delay_type max -max_paths 1] 0]
set hold_path [lindex [get_timing_paths -delay_type min -max_paths 1] 0]
if {$setup_path eq "" || $hold_path eq ""} { error "No constrained setup or hold path." }
set f [open timing-values.txt w]
puts $f "period_ns=10.000"
puts $f "k_depth=$depth"
puts $f "packed_int8=$packed"
puts $f "accelerator=$accelerator"
puts $f "afib_lanes=$afib_lanes"
puts $f "afib_out_ch=$afib_out_ch"
puts $f "afib_pipe_dsp=$afib_pipe_dsp"
puts $f "afib_vec_en=$afib_vec_en"
puts $f "wns_ns=[get_property SLACK $setup_path]"
puts $f "whs_ns=[get_property SLACK $hold_path]"
close $f
if {[get_property SLACK $setup_path] < 0 || [get_property SLACK $hold_path] < 0} {
    error "Timing closure failed; no bitstream written."
}
if {$firmware eq "vww"} {
    write_checkpoint -force xlr8ml-integrated-routed.dcp
}
if {$firmware eq "afib"} {
    write_verilog -mode funcsim -force xlr8ml-routed-sim.v
    set vivado_bin [file join $::env(XILINX_VIVADO) bin]
    set glbl [file join $::env(XILINX_VIVADO) data verilog src glbl.v]
    set ::env(XLR8ML_SAIF_FILE) afib-first-tiles.saif
    file copy -force [file join $board_dir capture-vww-saif.tcl] capture-vww-saif.tcl
    set simv_fh [open xlr8ml-routed-sim.v r]
    set simv_text [read $simv_fh]
    close $simv_fh
    set top_idx [string first "module xlr8ml_nexys_top" $simv_text]
    set top_body [expr {$top_idx >= 0 ? [string range $simv_text $top_idx [expr {$top_idx + 8192}]] : ""}]
    set xvlog_args [list -sv -d AFIB_SAIF]
    if {$top_idx >= 0 && ![regexp {\ym_awaddr\y} $top_body] && [regexp {\ym_araddr\y} $top_body]} {
        lappend xvlog_args -d AFIB_USE_ARADDR
    }
    if {$top_idx >= 0 && ![regexp {\ym_awvalid\y} $top_body] && [regexp {\ygemm_awvalid\y} $top_body]} {
        lappend xvlog_args -d AFIB_USE_GEMM_AWVALID
    }
    exec cmd /c [file nativename [file join $vivado_bin xvlog.bat]] {*}$xvlog_args xlr8ml-routed-sim.v [file join $board_dir xlr8ml_power_tb.sv] $glbl
    exec cmd /c [file nativename [file join $vivado_bin xelab.bat]] -debug typical -L unisims_ver -L unimacro_ver -L secureip xlr8ml_power_tb glbl -s afib_power
    exec cmd /c [file nativename [file join $vivado_bin xsim.bat]] afib_power -tclbatch capture-vww-saif.tcl -log xsim-window.log
    read_saif -strip_path xlr8ml_power_tb/dut -out_file saif-unmatched.rpt afib-first-tiles.saif
    report_power -file power-afib.rpt
}
write_bitstream -force xlr8ml-integrated.bit
close_project

