// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Fri Nov 24 10:00:48 2023
// Host        : DESKTOP-4OSQ5QK running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               D:/ADRV9025A/Latest_fpga_project/9cg_pro/ordu_top.srcs/sources_1/ten_gb_eth/axis_fifo/axis_fifo_stub.v
// Design      : axis_fifo
// Purpose     : Stub declaration of top-level module interface
// Device      : xczu9cg-ffvc900-2-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "fifo_generator_v13_2_5,Vivado 2019.2" *)
module axis_fifo(rst, wr_clk, rd_clk, din, wr_en, rd_en, dout, full, 
  empty)
/* synthesis syn_black_box black_box_pad_pin="rst,wr_clk,rd_clk,din[73:0],wr_en,rd_en,dout[73:0],full,empty" */;
  input rst;
  input wr_clk;
  input rd_clk;
  input [73:0]din;
  input wr_en;
  input rd_en;
  output [73:0]dout;
  output full;
  output empty;
endmodule
