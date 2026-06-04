// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Fri Mar 27 10:37:08 2026
// Host        : DESKTOP-I7GOOLL running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               E:/9026fpga/top_nvme/top/ordu_top.srcs/sources_1/bd/dpd_jesd/ip/dpd_jesd_tx_conver_top_0_3/dpd_jesd_tx_conver_top_0_3_stub.v
// Design      : dpd_jesd_tx_conver_top_0_3
// Purpose     : Stub declaration of top-level module interface
// Device      : xczu9cg-ffvc900-2-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "tx_conver_top,Vivado 2019.2" *)
module dpd_jesd_tx_conver_top_0_3(rx_clk, tx_clk, resetn, tx_tready, 
  tx_start_frame, tx_start_multiframe, s_axis_tdata, s_axis_tvalid, s_axis_tuser, 
  s_axis_tlast, s_axis_tready, tx_data, test_valid, chan_num, pwr_tx_data)
/* synthesis syn_black_box black_box_pad_pin="rx_clk,tx_clk,resetn,tx_tready,tx_start_frame[3:0],tx_start_multiframe[3:0],s_axis_tdata[127:0],s_axis_tvalid,s_axis_tuser[31:0],s_axis_tlast,s_axis_tready,tx_data[127:0],test_valid[3:0],chan_num[7:0],pwr_tx_data[127:0]" */;
  input rx_clk;
  input tx_clk;
  input resetn;
  input tx_tready;
  input [3:0]tx_start_frame;
  input [3:0]tx_start_multiframe;
  input [127:0]s_axis_tdata;
  input s_axis_tvalid;
  input [31:0]s_axis_tuser;
  input s_axis_tlast;
  output s_axis_tready;
  output [127:0]tx_data;
  input [3:0]test_valid;
  input [7:0]chan_num;
  output [127:0]pwr_tx_data;
endmodule
