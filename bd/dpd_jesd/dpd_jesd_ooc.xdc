################################################################################

# This XDC is used only for OOC mode of synthesis, implementation
# This constraints file contains default clock frequencies to be used during
# out-of-context flows such as OOC Synthesis and Hierarchical Designs.
# This constraints file is not used in normal top-down synthesis (default flow
# of Vivado)
################################################################################
create_clock -name refclk_122m -period 4.069 [get_ports refclk_122m]
create_clock -name qpll0_refclk_0 -period 10 [get_ports qpll0_refclk_0]
create_clock -name cpll_refclk_0 -period 10 [get_ports cpll_refclk_0]
create_clock -name qpll1_refclk_0 -period 10 [get_ports qpll1_refclk_0]
create_clock -name tx_core_clk -period 2.713 [get_ports tx_core_clk]
create_clock -name rx_core_clk -period 2.713 [get_ports rx_core_clk]
create_clock -name c0_sys_clk_p -period 5 [get_ports c0_sys_clk_p]

################################################################################