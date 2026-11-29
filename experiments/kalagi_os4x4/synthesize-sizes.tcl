if {$argc != 1} { error "Usage: synthesize-sizes.tcl <output-directory>" }
set source_dir [file dirname [file normalize [info script]]]
set output_dir [file normalize [lindex $argv 0]]
set_param general.maxThreads 4
foreach {rows cols} {4 4 4 8 8 4 8 8} {
    set label "${rows}x${cols}"
    create_project -in_memory "tile_$label" -part xc7a100tcsg324-1
    read_verilog -sv [file join $source_dir systolic4x4_os.sv]
    synth_design -mode out_of_context -top systolic4x4_os \
        -generic [list K=8 ROWS=$rows COLS=$cols] -verilog_define XLR8ML_FORCE_DSP
    report_utilization -file [file join $output_dir "utilization-$label.rpt"]
    close_project
}
