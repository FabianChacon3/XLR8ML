set_property -dict {PACKAGE_PIN E3 IOSTANDARD LVCMOS33} [get_ports sys_clk_100]
create_clock -name sys_clk_pin -period 10.000 [get_ports sys_clk_100]
set_property -dict {PACKAGE_PIN C12 IOSTANDARD LVCMOS33} [get_ports sys_resetn]
set_property -dict {PACKAGE_PIN C4 IOSTANDARD LVCMOS33} [get_ports uart0_rxd_i]
set_property -dict {PACKAGE_PIN D4 IOSTANDARD LVCMOS33} [get_ports uart0_txd_o]
set_property -dict {PACKAGE_PIN H17 IOSTANDARD LVCMOS33} [get_ports mig_calibrated_o]

# Async board inputs / outputs
set_false_path -from [get_ports {sys_resetn uart0_rxd_i mode_i[*]}]
set_false_path -to   [get_ports {uart0_txd_o gpio_o[*] mig_calibrated_o}]

# Internal async clock groups handled safely by XPM async FIFOs & xpm_cdc_single
# (clk_100 from u_mmcm CLKOUT0 <-> ui_clk from MIG)
