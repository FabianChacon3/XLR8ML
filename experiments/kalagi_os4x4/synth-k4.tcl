set script_dir [file dirname [file normalize [info script]]]
set output_dir [file join $script_dir results]
file mkdir $output_dir

set variant [lindex $argv 0]
set defines {}
set suffix ""
switch -- $variant {
    "" - auto {}
    dsp {
        set defines {-verilog_define XLR8ML_FORCE_DSP}
        set suffix "-dsp"
    }
    default {error "Use auto o dsp."}
}

read_verilog -sv [file join $script_dir systolic4x4_os.sv]
synth_design -top systolic4x4_os -part xc7a100tcsg324-1 -mode out_of_context -generic K=4 {*}$defines
report_utilization -file [file join $output_dir "synthesis-k4${suffix}-utilization.rpt"]
