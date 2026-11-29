set out_dir [file dirname [file normalize [info script]]]
set bd_root {D:/TG_test/rtl/system_integration/neorv32_vivado_ip_work/neorv32_TG}
open_project -read_only [file join $bd_root neorv32_TG.xpr]
report_ip_status -file [file join $out_dir ip-status.rpt]
close_project

set checkpoint [file join $bd_root neorv32_TG.runs impl_1 neorv32_wrapper_routed.dcp]
open_checkpoint $checkpoint
set part [get_property PART [current_design]]
puts "CHECK_CHECKPOINT_PART=$part"
if {$part ne "xc7a100tcsg324-1"} {
    error "Unexpected part in saved route: $part"
}
write_bitstream [file join $out_dir neorv32_profiler_base.bit]
puts "CHECK_BASELINE_BITSTREAM=1"
