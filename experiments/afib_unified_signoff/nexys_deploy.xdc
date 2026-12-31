set_property -dict {PACKAGE_PIN E3 IOSTANDARD LVCMOS33} [get_ports clk_0]
create_clock -name sys_clk_pin -period 10.000 [get_ports clk_0]
set_property -dict {PACKAGE_PIN C12 IOSTANDARD LVCMOS33} [get_ports resetn_0]
set_property -dict {PACKAGE_PIN C4 IOSTANDARD LVCMOS33} [get_ports uart0_rxd_i_0]
set_property -dict {PACKAGE_PIN D4 IOSTANDARD LVCMOS33} [get_ports uart0_txd_o_0]

# Async external pins (resetn_0 uses a 4-stage XPM reset synchronizer; UART0 is 19200-baud async)
set_input_delay  -clock sys_clk_pin 0.000 [get_ports {resetn_0 uart0_rxd_i_0}]
set_output_delay -clock sys_clk_pin 0.000 [get_ports uart0_txd_o_0]
set_false_path -from [get_ports {resetn_0 uart0_rxd_i_0}]
set_false_path -to   [get_ports uart0_txd_o_0]

set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
