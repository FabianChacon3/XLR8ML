# Integrated Dual-Clock P&R + CDC verification: NEORV32 + AFib (100 MHz) <-> XPM CDC <-> DDR2 MIG + Burst DMA (81.25 MHz)
set mode [lindex $argv 0]
set preset [lindex $argv 1]
set runtime [lindex $argv 2]
if {$runtime eq ""} { set runtime 25ms }

set here [file dirname [file normalize [info script]]]
set root [file normalize [file join $here ../..]]
set board [file join $root board neorv32_bringup]
set vec_dir [file join $root experiments afib_vec_transport]
set tc_dir [file join $root experiments afib_timing_closure]
set mc_dir [file join $root experiments afib_multichannel_autotile]
set dma_dir [file join $root experiments ddr2_burst_dma]
set rtl [file join [pwd] neorv32 rtl]
set core [lsearch -all -inline -not -glob [glob -directory [file join $rtl core] *.vhd] */neorv32_imem_image.vhd]
lappend core [file join [pwd] firmware neorv32_imem_image.vhd]
lappend core [file join $rtl system_integration neorv32_vivado_ip.vhd]
lappend core [file join $rtl system_integration xbus2axi4_bridge.vhd]
lappend core [file join $vec_dir xlr8ml_shared_dmem.vhd]

set part xc7a100tcsg324-1
create_project ddr2_int_soc [file join [pwd] proj] -part $part
set_property target_language Verilog [current_project]
set_property simulator_language Mixed [current_project]
set_property XPM_LIBRARIES {XPM_MEMORY XPM_CDC} [current_project]
set_param general.maxThreads 4

# Create MIG 7-series IP (No Buffer sys_clk/clk_ref from our MMCME2_BASE)
create_ip -name mig_7series -vendor xilinx.com -library ip -version 4.2 -module_name ddr2_mig
set mig [get_ips ddr2_mig]
set_property -dict [list CONFIG.XML_INPUT_FILE [file normalize $preset]] $mig
if {$mode eq "impl"} {
    set_property generate_synth_checkpoint false [get_files -filter {FILE_TYPE == IP && NAME =~ */ddr2_mig.xci}]
    generate_target synthesis $mig
} else {
    generate_target all $mig
    open_example_project -dir [file join [pwd] example] $mig
    if {[get_property NAME [current_project]] ne "ddr2_mig_ex"} {
        close_project
        open_project [file join [pwd] example ddr2_mig_ex ddr2_mig_ex.xpr]
    }
    set_property XPM_LIBRARIES {XPM_MEMORY XPM_CDC} [current_project]
}

add_files -norecurse $core
set_property library neorv32 [get_files $core]

set vhdl_files [list \
    [file join $board xlr8ml_axi_echo_target.vhd] \
    [file join $board xlr8ml_axi_gemm_target.vhd] \
    [file join $board xlr8ml_axi_conv_target.vhd] \
    [file join $mc_dir xlr8ml_axi_conv1d_target_v2.vhd] \
    [file join [pwd] xlr8ml_nexys_top.vhd] \
    [file join $root experiments axi_gemm xlr8ml_vww_requant.vhd]]
add_files -norecurse $vhdl_files
set_property file_type {VHDL 2008} [get_files -filter {FILE_TYPE == VHDL}]

set sv_files [list \
    [file join $root experiments conv_dataflows conv_dataflow_tile.sv] \
    [file join $mc_dir conv1d_sliding_tile_v2.sv] \
    [file join $root experiments kalagi_os4x4 systolic4x4_os.sv] \
    [file join $dma_dir ddr2_burst_master.sv] \
    [file join $dma_dir ddr2_burst_mmio.sv] \
    [file join $dma_dir ddr2_burst_top.sv] \
    [file join $here ddr2_axi_cdc_bridge.sv] \
    [file join $here xlr8ml_ddr2_soc_top.sv]]
add_files -norecurse $sv_files

if {$mode eq "impl"} {
    add_files -norecurse -fileset constrs_1 [file join $here nexys_ddr2_soc.xdc]
    set_property top xlr8ml_ddr2_soc_top [get_filesets sources_1]
    update_compile_order -fileset sources_1

    synth_design -top xlr8ml_ddr2_soc_top -part $part -directive PerformanceOptimized -verilog_define XLR8ML_FORCE_DSP
    report_utilization -file utilization-synth.rpt

    # Declare clk_100 (CPU/AFib) and MIG ui_clk asynchronous so Vivado does not try to time
    # false synchronous paths across XPM async FIFOs (report_cdc still audits every crossing).
    set clk_cpu [get_clocks -of_objects [get_pins u_mmcm/CLKOUT0]]
    set clk_ui  [get_clocks -of_objects [get_pins u_ddr2/mig/ui_clk]]
    if {[llength $clk_ui] == 0} {
        set clk_ui [get_clocks -filter {NAME =~ *clk_pll_i*}]
    }
    puts "ASYNC_CLOCK_GROUPS: cpu=$clk_cpu ui=$clk_ui"
    if {[llength $clk_cpu] > 0 && [llength $clk_ui] > 0} {
        set_clock_groups -asynchronous -group $clk_cpu -group $clk_ui
    }

    opt_design -directive ExploreWithRemap
    place_design -directive Explore
    phys_opt_design -directive AggressiveExplore
    phys_opt_design -directive AggressiveFanoutOpt
    if {[llength $clk_cpu] > 0} {
        set_clock_uncertainty -hold 0.060 $clk_cpu
    }
    route_design -directive AggressiveExplore
    if {[llength $clk_cpu] > 0} {
        set_clock_uncertainty -hold 0.000 $clk_cpu
    }

    report_utilization -file utilization-routed.rpt
    report_utilization -hierarchical -hierarchical_depth 3 -file utilization-hierarchical.rpt
    report_ram_utilization -file ram-routed.rpt
    report_timing_summary -file timing-routed.rpt
    report_cdc -details -file cdc-routed.rpt
    report_drc -file drc-routed.rpt
    report_methodology -file methodology-routed.rpt
    report_route_status -file route-status.rpt

    set setup [get_property SLACK [get_timing_paths -delay_type max -max_paths 1]]
    set hold  [get_property SLACK [get_timing_paths -delay_type min -max_paths 1]]
    puts "SIGNOFF_SETUP_WNS_NS=$setup SIGNOFF_HOLD_WHS_NS=$hold"
    if {$setup eq "" || $hold eq "" || $setup < 0 || $hold < 0} {
        puts "WARNING_TIMING_CHECK: setup=$setup hold=$hold"
    }
    exit 0
}

# Dual-clock XSim double-buffered multi-layer streaming test
set sim [get_filesets sim_1]
set example_waves [get_files -of_objects $sim -filter {NAME =~ */xsim_options.tcl}]
if {[llength $example_waves]} { remove_files -fileset sim_1 $example_waves }
add_files -norecurse -fileset $sim [file join $here tb_ddr2_doublebuf.sv]
set_property top tb_ddr2_doublebuf $sim
set_property top_lib xil_defaultlib $sim
set_property xsim.simulate.runtime $runtime $sim
update_compile_order -fileset sim_1
launch_simulation -simset sim_1 -mode behavioral
close_sim
close_project
