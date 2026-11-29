if {$argc < 1 || $argc > 2} { error "Usage: synthesize.tcl <output-directory> ?flow?" }
set experiment [file dirname [file normalize [info script]]]
set out [file normalize [lindex $argv 0]]
set flows {0 1 2}
if {$argc == 2} {
    set flow [lindex $argv 1]
    if {$flow ni $flows} { error "Flow must be 0, 1 or 2." }
    set flows [list $flow]
}
set_param general.maxThreads 4
foreach flow $flows {
    set mode [lindex {os ws rs} $flow]
    create_project -in_memory "strip_$mode" -part xc7a100tcsg324-1
    read_verilog -sv [file join $experiment conv_dataflow_tile.sv]
    synth_design -mode out_of_context -top conv_dataflow_tile \
        -generic [list FLOW=$flow LANES=8 OUTPUT_CHANNELS=4 INPUT_CHANNELS=8 FILTER=3]
    report_utilization -file [file join $out "utilization-$mode.rpt"]
    close_project
}
