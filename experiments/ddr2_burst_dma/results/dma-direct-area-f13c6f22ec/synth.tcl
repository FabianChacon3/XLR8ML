set src [lindex $argv 0]
read_verilog -sv [list [file join $src ddr2_burst_master.sv] [file join $src ddr2_burst_mmio.sv]]
synth_design -top ddr2_burst_mmio -part xc7a100tcsg324-1 -mode out_of_context -generic ENABLE_DMEM_WRITE=1
report_utilization -file utilization.rpt
report_utilization -hierarchical -file hierarchy.rpt
