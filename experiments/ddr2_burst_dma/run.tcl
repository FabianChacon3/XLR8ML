# Invoke from a scratch directory. All generated IP and projects live here.
lassign $argv action preset neo imem cnn1_mode
set here [file dirname [file normalize [info script]]]
set rtl [list [file join $here ddr2_burst_master.sv] [file join $here ddr2_burst_mmio.sv]]
set part xc7a100tcsg324-1

proc report_area {label} {
    report_utilization -file ${label}-utilization.rpt
    report_utilization -hierarchical -file ${label}-hierarchy.rpt
}

if {$action eq "dma-area"} {
    read_verilog -sv $rtl
    synth_design -top ddr2_burst_mmio -part $part -mode out_of_context
    report_area dma-only
    exit
}

set top [file join $here ddr2_burst_top.sv]
set example_project [file join [pwd] example ddr2_mig_ex ddr2_mig_ex.xpr]

if {$action eq "cnn1" && [file isfile $example_project]} {
    open_project $example_project
} else {
    create_project ddr2_burst [file join [pwd] mig_project] -part $part
    set_property target_language Verilog [current_project]
    create_ip -name mig_7series -vendor xilinx.com -library ip -version 4.2 -module_name ddr2_mig
    set mig [get_ips ddr2_mig]
    set_property -dict [list CONFIG.XML_INPUT_FILE [file normalize $preset]] $mig

    if {$action in {mig-area link-area}} {
        set_property generate_synth_checkpoint false [get_files -filter {FILE_TYPE == IP && NAME =~ */ddr2_mig.xci}]
        generate_target synthesis $mig
        if {$action eq "mig-area"} {
            synth_design -top ddr2_mig -part $part -mode out_of_context
            report_area mig-only
        } else {
            add_files -norecurse [concat $rtl [list $top]]
            synth_design -top ddr2_burst_top -part $part -mode out_of_context
            report_area mig-and-dma
        }
        exit
    }

    generate_target all $mig
    # Reuse the vendor pin-level model, calibration mode and library configuration.
    open_example_project -dir [file join [pwd] example] $mig
    if {[get_property NAME [current_project]] ne "ddr2_mig_ex"} {
        close_project
        open_project $example_project
    }
}
set sim [get_filesets sim_1]
set example_waves [get_files -of_objects $sim -filter {NAME =~ */xsim_options.tcl}]
if {[llength $example_waves]} { remove_files -fileset sim_1 $example_waves }
add_files -norecurse -fileset $sim [concat $rtl [list $top]]
set sim_top ddr2_burst_tb
set runtime 1ms
if {$action eq "cnn1"} {
    set root [file normalize [file join $here ../..]]
    set board [file join $root board neorv32_bringup]
    set scratchpad [file join $root experiments afib_scratchpad]
    set staged_top [file join [pwd] xlr8ml_nexys_top.vhd]
    if {![file isfile $staged_top]} { error "Missing staged CNN1 top: $staged_top" }
    set_property XPM_LIBRARIES XPM_MEMORY [current_project]
    set sim_top cnn1_ddr2_tb
    set runtime 50ms
    if {$cnn1_mode ni {0 1 2 3}} { error "Invalid CNN1 mode: $cnn1_mode" }
    set_property verilog_define CNN1_MODE=$cnn1_mode $sim

    set soc [list $staged_top [file join $scratchpad xlr8ml_axi_conv1d_target.vhd] \
        [file join $board xlr8ml_axi_gemm_target.vhd] [file join $board xlr8ml_axi_conv_target.vhd] \
        [file join $root experiments axi_gemm xlr8ml_vww_requant.vhd]]
    add_files -norecurse -fileset $sim $soc
    set_property file_type {VHDL 2008} [get_files $soc]
    add_files -norecurse -fileset $sim [list [file join $root experiments afib_1d conv1d_sliding_tile.sv] \
        [file join $root experiments kalagi_os4x4 systolic4x4_os.sv] \
        [file join $root experiments conv_dataflows conv_dataflow_tile.sv]]
}
if {$action in {cpu cnn1}} {
    set core [lsearch -all -inline -not -glob [glob -directory [file join $neo rtl core] *.vhd] */neorv32_imem_image.vhd]
    lappend core $imem [file join $neo rtl system_integration xbus2axi4_bridge.vhd]
    lappend core [file join $neo rtl system_integration neorv32_vivado_ip.vhd]
    add_files -norecurse -fileset $sim $core
    set_property library neorv32 [get_files $core]
    set_property file_type {VHDL 2008} [get_files $core]
    if {$action eq "cpu"} {
        set soc [file normalize [file join $here .. ddr2_transport ddr2_probe_soc.vhd]]
        add_files -norecurse -fileset $sim $soc
        set_property file_type {VHDL 2008} [get_files $soc]
        set_property verilog_define NEORV32_SMOKE $sim
    } else {
        set shared_dmem [file join $scratchpad xlr8ml_shared_dmem.vhd]
        add_files -norecurse -fileset $sim $shared_dmem
        set_property file_type {VHDL 2008} [get_files $shared_dmem]
        set_property library neorv32 [get_files $shared_dmem]
    }
}
add_files -norecurse -fileset $sim [file join $here ${sim_top}.sv]
set_property top $sim_top $sim
set_property top_lib xil_defaultlib $sim
set_property xsim.simulate.runtime $runtime $sim
update_compile_order -fileset sim_1
launch_simulation -simset sim_1 -mode behavioral
close_sim
close_project
