# Post-implementation SAIF power estimation for Variant C (dmem) on xc7a100tcsg324-1 @ 100 MHz.
# Matches board/neorv32_bringup/build-integrated.tcl methodology for AFib-MaxEff32.
set exp_dir [file normalize [lindex $argv 0]]
set root [file normalize [file join $exp_dir ../..]]
set board [file join $root board neorv32_bringup]
set rtl [file join [pwd] neorv32 rtl]
set core [lsearch -all -inline -not -glob [glob -directory [file join $rtl core] *.vhd] */neorv32_imem_image.vhd]
lappend core [file join [pwd] firmware neorv32_imem_image.vhd]
lappend core [file join $rtl system_integration neorv32_vivado_ip.vhd]
lappend core [file join $rtl system_integration xbus2axi4_bridge.vhd]
lappend core [file join $exp_dir xlr8ml_shared_dmem.vhd]

set part xc7a100tcsg324-1
set generics {K_DEPTH=8 PACKED_INT8=true CONV_PACKED=false AFIB_1D=true AFIB_LANES=32 AFIB_OUT_CH=2 AFIB_PIPE_DSP=1 AFIB_VEC_EN=true AFIB_SCRATCHPAD=true}

create_project -in_memory afib_scratchpad -part $part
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
    [file join $exp_dir xlr8ml_axi_conv1d_target.vhd] \
    [file join [pwd] xlr8ml_nexys_top.vhd] \
    [file join $root experiments axi_gemm xlr8ml_vww_requant.vhd] \
    [file join $root experiments conv_dataflows conv_dataflow_tile.sv] \
    [file join $root experiments afib_1d conv1d_sliding_tile.sv] \
    [file join $root experiments kalagi_os4x4 systolic4x4_os.sv]]
set_property file_type {VHDL 2008} [get_files -filter {FILE_TYPE == VHDL}]
add_files -norecurse -fileset constrs_1 [file join $board nexys.xdc]
set_property top xlr8ml_nexys_top [get_filesets sources_1]
set_property generic $generics [get_filesets sources_1]
update_compile_order -fileset sources_1

synth_design -top xlr8ml_nexys_top -part $part -generic $generics -verilog_define XLR8ML_FORCE_DSP
opt_design
place_design
route_design
report_utilization -file utilization-routed.rpt
report_timing_summary -file timing-routed.rpt

set setup [get_property SLACK [get_timing_paths -delay_type max -max_paths 1]]
set hold [get_property SLACK [get_timing_paths -delay_type min -max_paths 1]]
if {$setup eq "" || $hold eq "" || $setup < 0 || $hold < 0} {
    error "Scratchpad timing closure failed: setup=$setup hold=$hold"
}

write_verilog -mode funcsim -force xlr8ml-routed-sim.v
set vivado_bin [file join $::env(XILINX_VIVADO) bin]
set glbl [file join $::env(XILINX_VIVADO) data verilog src glbl.v]
set ::env(XLR8ML_SAIF_FILE) dmem-first-tiles.saif
file copy -force [file join $board capture-vww-saif.tcl] capture-vww-saif.tcl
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
exec cmd /c [file nativename [file join $vivado_bin xvlog.bat]] {*}$xvlog_args xlr8ml-routed-sim.v [file join $board xlr8ml_power_tb.sv] $glbl
exec cmd /c [file nativename [file join $vivado_bin xelab.bat]] -debug typical -L unisims_ver -L unimacro_ver -L secureip xlr8ml_power_tb glbl -s dmem_power
exec cmd /c [file nativename [file join $vivado_bin xsim.bat]] dmem_power -tclbatch capture-vww-saif.tcl -log xsim-window.log
read_saif -strip_path xlr8ml_power_tb/dut -out_file saif-unmatched.rpt dmem-first-tiles.saif
report_power -file power-dmem.rpt
close_project
