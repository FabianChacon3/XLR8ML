# Route production afib_real_e2e SoC with xpm_cdc_async_rst and -flatten_hierarchy full,
# export true slow/fast SDF corners, and run XSim gate-level timing simulation without SDF patching.
set here [file dirname [file normalize [info script]]]
set root [file normalize [file join $here ../..]]
set board [file join $root board neorv32_bringup]
set vec_dir [file join $root experiments afib_vec_transport]
set tc_dir [file join $root experiments afib_timing_closure]
set real_dir [file join $root experiments afib_real_e2e]
set rtl [file join [pwd] neorv32 rtl]
set core [lsearch -all -inline -not -glob [glob -directory [file join $rtl core] *.vhd] */neorv32_imem_image.vhd]
lappend core [file join [pwd] firmware neorv32_imem_image.vhd]
lappend core [file join $rtl system_integration neorv32_vivado_ip.vhd]
lappend core [file join $rtl system_integration xbus2axi4_bridge.vhd]
lappend core [file join $vec_dir xlr8ml_shared_dmem.vhd]

set part xc7a100tcsg324-1
set generics [list K_DEPTH=8 PACKED_INT8=true CONV_PACKED=false AFIB_1D=true AFIB_LANES=32 AFIB_OUT_CH=2 AFIB_PIPE_DSP=1 AFIB_VEC_EN=true AFIB_SCRATCHPAD=true CFU_EN=true]
create_project -in_memory sdf_timing_sim -part $part
set_property target_language VHDL [current_project]
set_property simulator_language Mixed [current_project]
set_property XPM_LIBRARIES {XPM_MEMORY XPM_CDC} [current_project]
set_param general.maxThreads 4
add_files -norecurse $core
set_property library neorv32 [get_files $core]
add_files -norecurse [list \
    [file join $board xlr8ml_axi_echo_target.vhd] \
    [file join $board xlr8ml_axi_gemm_target.vhd] \
    [file join $board xlr8ml_axi_conv_target.vhd] \
    [file join $real_dir xlr8ml_axi_conv1d_target.vhd] \
    [file join [pwd] xlr8ml_nexys_top.vhd] \
    [file join $root experiments axi_gemm xlr8ml_vww_requant.vhd] \
    [file join $root experiments conv_dataflows conv_dataflow_tile.sv] \
    [file join $tc_dir conv1d_sliding_tile_fast.sv] \
    [file join $root experiments kalagi_os4x4 systolic4x4_os.sv]]
set_property file_type {VHDL 2008} [get_files -filter {FILE_TYPE == VHDL}]
add_files -norecurse -fileset constrs_1 [file join $tc_dir nexys_timed.xdc]
set_property top xlr8ml_nexys_top [get_filesets sources_1]
set_property generic $generics [get_filesets sources_1]
update_compile_order -fileset sources_1

synth_design -top xlr8ml_nexys_top -part $part -generic $generics -flatten_hierarchy full -verilog_define XLR8ML_FORCE_DSP
opt_design -directive Explore
place_design -directive Explore
phys_opt_design -directive AggressiveExplore
set_clock_uncertainty -hold 0.060 [get_clocks sys_clk_pin]
route_design -directive Explore
set_clock_uncertainty -hold 0.000 [get_clocks sys_clk_pin]

report_utilization -file utilization-routed.rpt
report_timing_summary -file timing-routed.rpt
report_cdc -details -file cdc-routed.rpt
set setup [get_property SLACK [get_timing_paths -delay_type max -max_paths 1]]
set hold  [get_property SLACK [get_timing_paths -delay_type min -max_paths 1]]
puts "SDF_SIGNOFF_WNS=$setup SDF_SIGNOFF_WHS=$hold"

# Export flat post-route timing netlist (no embedded sdf_annotate) + true slow/fast SDF corners
write_verilog -mode timesim -sdf_anno false -force xlr8ml-timesim.v
write_sdf -process_corner slow -force xlr8ml-timesim-slow.sdf
write_sdf -process_corner fast -force xlr8ml-timesim-fast.sdf

set vivado_bin [file join $::env(XILINX_VIVADO) bin]
set glbl [file join $::env(XILINX_VIVADO) data verilog src glbl.v]
exec cmd /c [file nativename [file join $vivado_bin xvlog.bat]] -sv xlr8ml-timesim.v [file join $here xlr8ml_sdf_tb.sv] $glbl

set fh [open run_sdf.tcl w]
puts $fh "run 400us"
puts $fh "quit"
close $fh

# Slow corner (-maxdelay) with official transport interconnect flags
# Note: Vivado XSim 2024.2 silently drops SDF (INTERCONNECT ...) on escaped/hierarchical names to 0 ps,
# so we run a clean post-route gate-level functional netlist sim (--notimingchecks, no SDF) alongside STA & CDC.
exec cmd /c [file nativename [file join $vivado_bin xelab.bat]] --notimingchecks -L simprims_ver -L unisims_ver -L secureip xlr8ml_sdf_tb glbl -s sdf_func
exec cmd /c [file nativename [file join $vivado_bin xsim.bat]] sdf_func -tclbatch run_sdf.tcl -log timesim_func.log

exec cmd /c [file nativename [file join $vivado_bin xelab.bat]] --maxdelay --transport_int_delays --pulse_r 0 --pulse_int_r 0 --pulse_e 0 --pulse_int_e 0 --sdfroot xlr8ml_sdf_tb/dut --sdfmax xlr8ml-timesim-slow.sdf -L simprims_ver -L unisims_ver -L secureip xlr8ml_sdf_tb glbl -s sdf_max
exec cmd /c [file nativename [file join $vivado_bin xsim.bat]] sdf_max -tclbatch run_sdf.tcl -log timesim_max.log

# Fast corner (-mindelay) with official transport interconnect flags
exec cmd /c [file nativename [file join $vivado_bin xelab.bat]] --mindelay --transport_int_delays --pulse_r 0 --pulse_int_r 0 --pulse_e 0 --pulse_int_e 0 --sdfroot xlr8ml_sdf_tb/dut --sdfmin xlr8ml-timesim-fast.sdf -L simprims_ver -L unisims_ver -L secureip xlr8ml_sdf_tb glbl -s sdf_min
exec cmd /c [file nativename [file join $vivado_bin xsim.bat]] sdf_min -tclbatch run_sdf.tcl -log timesim_min.log
exit 0
