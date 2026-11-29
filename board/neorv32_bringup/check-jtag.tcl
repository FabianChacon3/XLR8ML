open_hw_manager
if {[catch {connect_hw_server -url localhost:3121} message]} {
    puts "XLR8ML_JTAG_SERVER_ERROR=$message"
    close_hw_manager
    error "Cannot query local JTAG targets."
}
set targets [get_hw_targets -quiet]
puts "XLR8ML_JTAG_TARGETS=[llength $targets]"
foreach target $targets {
    if {[catch {open_hw_target $target} message]} {
        puts "XLR8ML_JTAG_TARGET_ERROR=$message"
        continue
    }
    foreach device [get_hw_devices -quiet] {
        puts "XLR8ML_JTAG_PART=[get_property PART $device]"
    }
    close_hw_target
}
disconnect_hw_server
close_hw_manager

