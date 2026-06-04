// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Fri Nov 28 16:59:33 2025
// Host        : BHZ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top dpd_jesd_clk_wiz_0_0 -prefix
//               dpd_jesd_clk_wiz_0_0_ dpd_jesd_clk_wiz_0_0_stub.v
// Design      : dpd_jesd_clk_wiz_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xczu9cg-ffvc900-2-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
module dpd_jesd_clk_wiz_0_0(clk_srst_out, clk_1x_out, clk_2x_out, clk_out4, 
  clk_out5, reset, locked, clk_in1)
/* synthesis syn_black_box black_box_pad_pin="clk_srst_out,clk_1x_out,clk_2x_out,clk_out4,clk_out5,reset,locked,clk_in1" */;
  output clk_srst_out;
  output clk_1x_out;
  output clk_2x_out;
  output clk_out4;
  output clk_out5;
  input reset;
  output locked;
  input clk_in1;
endmodule
