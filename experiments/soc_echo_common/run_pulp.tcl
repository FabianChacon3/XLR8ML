if {$argc != 3} { error "usage: run_pulp.tcl stage variant experiment" }
lassign $argv stage variant experiment
set stage [file normalize $stage]
set variant [file normalize $variant]
set experiment [file normalize $experiment]
set board [file join $variant fpga pulpissimo-nexys]
set_param general.maxThreads 4
create_project pulp_common [file join $stage project] -part xc7a100tcsg324-1 -force
set compile [file join $stage pulp_compile.tcl]
source $compile
foreach legacy {axi_slice_dc_slave_wrap.sv axi_slice_dc_master_wrap.sv pad_functional_xilinx.sv riscv_ex_stage.sv} {
    set old_sources [get_files -quiet "*/$legacy"]
    if {[llength $old_sources]} { remove_files $old_sources }
}
remove_files [get_files [file join $variant overlay pulp_soc.sv]]
add_files -norecurse [list \
    [file join $stage pulp_soc_echo.sv] \
    [file join $stage xilinx_pulpissimo_xsim.v] \
    [file join $stage xlr8ml_axi_echo_target.vhd] \
    [file join $experiment pulp_echo_link.sv] \
    [file join $experiment pulp_bootrom.sv]]
set_property file_type {VHDL 2008} [get_files [file join $stage xlr8ml_axi_echo_target.vhd]]
set_property verilog_define {FPGA_TARGET_XILINX=1 PULP_FPGA_EMUL=1 AXI4_XCHECK_OFF=1 NEXYS=1 XSIM=1} [get_filesets sources_1]
foreach leaf {fpga_clk_gen.sv fpga_slow_clk_gen.sv pad_functional_xilinx.sv pulp_clock_gating_xilinx.sv pulp_clock_legacy_xilinx.sv patched_riscv_ex_stage.sv} {
    add_files -norecurse [file join $board rtl $leaf]
}
foreach ip {xilinx_clk_mngr xilinx_slow_clk_mngr} {
    set gen [file join $board ips $ip $ip.gen sources_1 ip $ip]
    add_files -norecurse [list [file join $gen $ip.v] [file join $gen $ip\_clk_wiz.v]]
    set includes [get_property include_dirs [get_filesets sources_1]]
    set_property include_dirs [concat $includes [list $gen]] [get_filesets sources_1]
}
set sim [get_filesets sim_1]
set_property include_dirs [get_property include_dirs [get_filesets sources_1]] $sim
set_property verilog_define [get_property verilog_define [get_filesets sources_1]] $sim
add_files -norecurse -fileset $sim [file join $experiment pulp_tb.sv]
set_property top pulp_tb $sim
set_property -name xsim.elaborate.xelab.more_options -value {--timescale 1ns/1ps --ignore_assertions} -objects $sim
set_property xsim.simulate.runtime 5ms $sim
set run [file join $stage project pulp_common.sim sim_1 behav xsim]
file mkdir $run
update_compile_order -fileset sim_1
launch_simulation -simset sim_1 -mode behavioral -scripts_only
file copy -force [file join $stage pulpissimo.hex] [file join $run pulpissimo.hex]
close_project

