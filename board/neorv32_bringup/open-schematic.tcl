# Abre el esquema RTL elaborado de xlr8ml_nexys_top en Vivado GUI en memoria,
# sin crear ni guardar un proyecto .xpr en disco.
set board_dir [file dirname [file normalize [info script]]]
set project_root [file normalize [file join $board_dir ../..]]
set original_ip ""
set depth [expr {$argc >= 1 ? [lindex $argv 0] : 8}]

if {$argc >= 2} {
    set original_ip [lindex $argv 1]
} elseif {[info exists ::env(XLR8ML_TG_TEST_IP)]} {
    set original_ip $::env(XLR8ML_TG_TEST_IP)
}
if {$original_ip eq "" || ![file isdirectory $original_ip]} {
    error "Uso: open-schematic.tcl [4|8] <ruta_packaged_ip> (o define XLR8ML_TG_TEST_IP)"
}
if {$depth ni {4 8}} {
    error "Uso: open-schematic.tcl \[4|8\] \[ruta_packaged_ip\]"
}

set core_sources [glob -directory [file join $original_ip src neorv32] *.vhd]
read_vhdl -vhdl2008 -library neorv32 $core_sources
read_vhdl -vhdl2008 [list \
    [file join $project_root experiments axi_gemm xlr8ml_vww_requant.vhd] \
    [file join $board_dir xlr8ml_axi_echo_target.vhd] \
    [file join $board_dir xlr8ml_axi_gemm_target.vhd] \
    [file join $board_dir xlr8ml_nexys_top.vhd]]
read_verilog -sv [file join $project_root experiments kalagi_os4x4 systolic4x4_os.sv]

synth_design -rtl -top xlr8ml_nexys_top -part xc7a100tcsg324-1 -generic K_DEPTH=$depth
start_gui
show_schematic [get_cells]
