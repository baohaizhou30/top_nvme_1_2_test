// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Wed Jun  3 10:04:01 2026
// Host        : DESKTOP-I7GOOLL running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               E:/9026fpga/top_nvme_lxr_1_2_test/top/ordu_top.srcs/sources_1/ip/ila_axis/ila_axis_stub.v
// Design      : ila_axis
// Purpose     : Stub declaration of top-level module interface
// Device      : xczu9cg-ffvc900-2-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "ila,Vivado 2019.2" *)
module ila_axis(clk, probe0, probe1)
/* synthesis syn_black_box black_box_pad_pin="clk,probe0[149:0],probe1[49:0]" */;
  input clk;
  input [149:0]probe0;
  input [49:0]probe1;
endmodule
