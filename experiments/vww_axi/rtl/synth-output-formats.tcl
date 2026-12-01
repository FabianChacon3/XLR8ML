# Compare the simulated VWW peripheral in isolation on the Nexys part.
if {$argc ni {2 3}} {
    error "usage: vivado -mode batch -source synth-output-formats.tcl -tclargs <project-root> <evidence-dir> ?int32|packed-int8?"
}
lassign $argv project evidence selected
if {$selected ni {{} int32 packed-int8}} {
    error "Invalid output format: $selected"
}
set project [file normalize $project]
set evidence [file normalize $evidence]
set part xc7a100tcsg324-1
set_param general.maxThreads 4

file mkdir $evidence
set inputs [file join $evidence inputs]
file mkdir $inputs
exec tar.exe -xzf [file join $project vendor neorv32-6232d44c.tar.gz] -C $inputs
set core [file join $inputs neorv32 rtl core]
set bridge [file join $inputs neorv32 rtl system_integration xbus2axi4_bridge.vhd]
set peripheral [file join $project experiments axi_gemm xlr8ml_axi_gemm.vhd]
set requantizer [file join $project experiments axi_gemm xlr8ml_vww_requant.vhd]
set array [file join $project experiments kalagi_os4x4 systolic4x4_os.sv]
set top [file join $inputs vww_peripheral_ooc.vhd]
set clocks [file join $inputs clock.xdc]

set fd [open $top w]
puts $fd {
library ieee;
use ieee.std_logic_1164.all;
library neorv32;
use neorv32.neorv32_package.all;

entity vww_peripheral_ooc is
  generic (PACKED_INT8 : boolean := false);
  port (
    clk, resetn : in std_ulogic;
    request_i   : in xbus_req_t;
    response_o  : out xbus_rsp_t
  );
end entity;

architecture rtl of vww_peripheral_ooc is
begin
  peripheral : entity work.xlr8ml_axi_gemm
    generic map (K_DEPTH => 8, PACKED_INT8 => PACKED_INT8)
    port map (
      clk => clk, resetn => resetn, xbus_req_i => request_i, xbus_rsp_o => response_o,
      write_count_o => open, read_count_o => open, tile_count_o => open,
      compute_cycles_o => open, write_service_cycles_o => open,
      read_service_cycles_o => open, requant_cycles_o => open
    );
end architecture;
}
close $fd
set fd [open $clocks w]
puts $fd {create_clock -name core_clk -period 10.000 [get_ports clk]}
close $fd

foreach {format packed} {int32 false packed-int8 true} {
    if {$selected ne "" && $selected ne $format} { continue }
    set output [file join $evidence $format]
    file mkdir $output
    create_project -in_memory -part $part
    set neorv32_sources [list [file join $core neorv32_package.vhd] [file join $core neorv32_prim.vhd] $bridge]
    read_vhdl -vhdl2008 -library neorv32 $neorv32_sources
    read_verilog -sv $array
    read_vhdl -vhdl2008 [list $requantizer $peripheral $top]
    read_xdc $clocks
    synth_design -mode out_of_context -top vww_peripheral_ooc -part $part \
        -generic PACKED_INT8=$packed -verilog_define XLR8ML_FORCE_DSP
    report_utilization -file [file join $output utilization-synth.rpt]
    opt_design
    place_design
    route_design
    report_utilization -file [file join $output utilization-routed.rpt]
    report_timing_summary -file [file join $output timing-routed.rpt]
    report_route_status -file [file join $output route-status.rpt]
    set setup_path [lindex [get_timing_paths -delay_type max -max_paths 1] 0]
    set hold_path [lindex [get_timing_paths -delay_type min -max_paths 1] 0]
    if {$setup_path eq "" || $hold_path eq ""} {
        error "The routed $format design has no constrained timing path."
    }
    set fd [open [file join $output timing-values.txt] w]
    puts $fd "period_ns=10.000"
    puts $fd "wns_ns=[get_property SLACK $setup_path]"
    puts $fd "whs_ns=[get_property SLACK $hold_path]"
    puts $fd "setup_startpoint=[get_property STARTPOINT_PIN $setup_path]"
    puts $fd "setup_endpoint=[get_property ENDPOINT_PIN $setup_path]"
    close $fd
    close_project
}
