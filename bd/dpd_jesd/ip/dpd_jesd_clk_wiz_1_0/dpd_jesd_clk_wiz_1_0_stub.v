// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Thu Aug 21 17:44:03 2025
// Host        : BHZ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top dpd_jesd_clk_wiz_1_0 -prefix
//               dpd_jesd_clk_wiz_1_0_ dpd_jesd_clk_wiz_1_0_stub.v
// Design      : dpd_jesd_clk_wiz_1_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xczu9cg-ffvc900-2-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
module dpd_jesd_clk_wiz_1_0(clk_122M, clk_245M, clk_491M, clk_15M, reset, 
  locked, clk_in1)
/* synthesis syn_black_box black_box_pad_pin="clk_122M,clk_245M,clk_491M,clk_15M,reset,locked,clk_in1" */;
  output clk_122M;
  output clk_245M;
  output clk_491M;
  output clk_15M;
  input reset;
  output locked;
  input clk_in1;
endmodule
