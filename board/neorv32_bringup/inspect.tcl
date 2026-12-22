if {$argc >= 1} {
    set project_path [lindex $argv 0]
} elseif {[info exists ::env(XLR8ML_TG_TEST_ROOT)]} {
    set project_path [file join $::env(XLR8ML_TG_TEST_ROOT) neorv32_TG.xpr]
} else {
    error "Define XLR8ML_TG_TEST_ROOT o pasa la ruta a neorv32_TG.xpr como argumento."
}
if {![file exists $project_path]} {
    error "Define XLR8ML_TG_TEST_ROOT o pasa la ruta a neorv32_TG.xpr como argumento. No existe: $project_path"
}
open_project -read_only $project_path
puts "CHECK_PROJECT=[get_property NAME [current_project]]"
puts "CHECK_PART=[get_property PART [current_project]]"
puts "CHECK_BOARD=[get_property BOARD_PART [current_project]]"
puts "CHECK_TOP=[get_property TOP [get_filesets sources_1]]"
foreach run_name {synth_1 impl_1} {
    set run [get_runs -quiet $run_name]
    if {[llength $run]} {
        puts "CHECK_RUN=$run_name [get_property STATUS $run] progress=[get_property PROGRESS $run]"
    }
}
set design_path [get_files -quiet */neorv32.bd]
if {[llength $design_path] == 1} {
    if {[catch {open_bd_design $design_path} bd_error]} {
        puts "CHECK_BD_ERROR=$bd_error"
    } else {
        puts "CHECK_BD_CELLS=[get_bd_cells -quiet]"
        puts "CHECK_BD_PORTS=[get_bd_ports -quiet]"
        set core [get_bd_cells -quiet neorv32_vivado_ip_0]
        if {[llength $core]} {
            puts "CHECK_CORE_VLNV=[get_property VLNV $core]"
            puts "CHECK_CORE_INTERFACES=[get_bd_intf_pins -quiet -of_objects $core]"
            foreach property [list_property $core] {
                if {[regexp {^CONFIG\..*(XBUS|CLOCK_FREQUENCY|BOOT_MODE|IMEM_SIZE|DMEM_SIZE|Zicntr|CFS|UART0)} $property]} {
                    puts "CHECK_CORE_CONFIG=$property [get_property $property $core]"
                }
            }
        }
    }
}
close_project

if {[catch {
    open_hw_manager
    connect_hw_server -url localhost:3121
    set targets [get_hw_targets -quiet]
    puts "CHECK_JTAG_TARGET_COUNT=[llength $targets]"
    if {[llength $targets] == 1} {
        open_hw_target [lindex $targets 0]
        set devices [get_hw_devices -quiet]
        foreach dev $devices {
            puts "CHECK_JTAG_PART=[get_property PART $dev]"
        }
        close_hw_target
    }
} hw_error]} {
    puts "CHECK_JTAG_ERROR=$hw_error"
}
if {[llength [get_hw_servers -quiet]] > 0} { disconnect_hw_server }
catch {close_hw_manager}
puts "CHECK_COMPLETED=1"
