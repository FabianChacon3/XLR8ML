set scope /xlr8ml_unified_power_tb
add_condition -name start "$scope/window_start == 1" { stop }
run 5ms
if {[get_value -radix unsigned $scope/window_start] ne "1"} { error "No CNN1 start marker" }
set start_time [current_time]
open_saif unified-cnn1.saif
log_saif [get_objects -r $scope/dut/*]
add_condition -name finish "$scope/window_end == 1" { stop }
run 2ms
close_saif
set finish_time [current_time]
puts "XLR8ML_SAIF_START=$start_time"
puts "XLR8ML_SAIF_END=$finish_time"
foreach {key signal} {WRITES writes READS reads CONV_STARTS conv_starts VEC_STARTS vec_starts CNN1_CYCLES cnn1_cycles HIT_END window_end} {
    puts "XLR8ML_SAIF_$key=[get_value -radix unsigned $scope/$signal]"
}
if {[get_value -radix unsigned $scope/window_end] ne "1"} { error "CNN1 end marker not reached" }
add_condition -name check "$scope/checked == 1" { stop }
run 20us
puts "XLR8ML_REFERENCE_CHECK=[get_value -radix unsigned $scope/checked]"
puts "XLR8ML_REFERENCE_WORD=[get_value -radix hex $scope/result_word]"
if {[get_value -radix unsigned $scope/checked] ne "1"} { error "CNN1 reference check not received" }
quit
