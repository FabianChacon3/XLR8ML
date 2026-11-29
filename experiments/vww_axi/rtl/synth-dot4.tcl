if {$argc != 2} {
    error "Usage: vivado -mode batch -source synth-dot4.tcl -tclargs <cfu.vhd> <utilization.rpt>"
}
lassign $argv cfu report
set_param general.maxThreads 4
read_vhdl -vhdl2008 [file normalize $cfu]
synth_design -mode out_of_context -top neorv32_cpu_alu_cfu -part xc7a100tcsg324-1
report_utilization -file [file normalize $report]
