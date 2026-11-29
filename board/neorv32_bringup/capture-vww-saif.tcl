set scope /xlr8ml_power_tb
add_condition -name first_write "$scope/window_start == 1" { stop }
run 2ms
if {[get_value -radix unsigned $scope/window_start] ne "1"} {
    error "No VWW AXI activity after reset."
}
set start [current_time]
open_saif vww-first-block.saif
log_saif [get_objects -r $scope/dut/*]
add_condition -name last_read "$scope/window_end == 1" { stop }
run 1ms
close_saif
if {[get_value -radix unsigned $scope/window_end] ne "1"} {
    error "The first VWW block did not finish its 68 reads."
}
puts "XLR8ML_SAIF_START=$start"
puts "XLR8ML_SAIF_END=[current_time]"
puts "XLR8ML_SAIF_WRITES=[get_value -radix unsigned $scope/writes]"
puts "XLR8ML_SAIF_READS=[get_value -radix unsigned $scope/reads]"
quit

