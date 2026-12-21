set saif_file "real-e2e.saif"
set scope /xlr8ml_real_power_tb
# Esperar a que termine z-score entero inicial y arranque la primera Conv1D (offset 0x0c)
add_condition -name first_write "$scope/window_start == 1" { stop }
run 5ms
if {[get_value -radix unsigned $scope/window_start] ne "1"} {
    error "No AXI Conv1D start (0x0c) detected within 5ms."
}
set start [current_time]
open_saif $saif_file
log_saif [get_objects -r $scope/dut/*]
add_condition -name last_write "$scope/window_end == 1" { stop }
run 1.5ms
close_saif
puts "XLR8ML_SAIF_START=$start"
puts "XLR8ML_SAIF_END=[current_time]"
puts "XLR8ML_SAIF_WRITES=[get_value -radix unsigned $scope/writes]"
puts "XLR8ML_SAIF_READS=[get_value -radix unsigned $scope/reads]"
puts "XLR8ML_SAIF_HIT_END=[get_value -radix unsigned $scope/window_end]"
quit
