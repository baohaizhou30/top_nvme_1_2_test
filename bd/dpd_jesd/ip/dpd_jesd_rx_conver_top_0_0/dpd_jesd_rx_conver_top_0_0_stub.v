// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Fri Mar 27 10:38:04 2026
// Host        : DESKTOP-I7GOOLL running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               E:/9026fpga/top_nvme/top/ordu_top.srcs/sources_1/bd/dpd_jesd/ip/dpd_jesd_rx_conver_top_0_0/dpd_jesd_rx_conver_top_0_0_stub.v
// Design      : dpd_jesd_rx_conver_top_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xczu9cg-ffvc900-2-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "rx_conver_top,Vivado 2019.2" *)
module dpd_jesd_rx_conver_top_0_0(rx_clk, tx_clk, resetn, rx_start_of_frame, 
  rx_end_of_frame, rx_start_of_multiframe, rx_end_of_multiframe, rx_frame_error, lane_data, 
  in_valid, tx_data, tx_valid, rx_tx_enable, rx_power_trigger, rx_meter_point, 
  rx_sum_square_vld, rx_sum_square, rst_sync, jesd_rx_err)
/* synthesis syn_black_box black_box_pad_pin="rx_clk,tx_clk,resetn,rx_start_of_frame[3:0],rx_end_of_frame[3:0],rx_start_of_multiframe[3:0],rx_end_of_multiframe[3:0],rx_frame_error[7:0],lane_data[63:0],in_valid,tx_data[127:0],tx_valid,rx_tx_enable[7:0],rx_power_trigger,rx_meter_point[15:0],rx_sum_square_vld,rx_sum_square[63:0],rst_sync,jesd_rx_err[16:0]" */;
  input rx_clk;
  input tx_clk;
  input resetn;
  input [3:0]rx_start_of_frame;
  input [3:0]rx_end_of_frame;
  input [3:0]rx_start_of_multiframe;
  input [3:0]rx_end_of_multiframe;
  input [7:0]rx_frame_error;
  input [63:0]lane_data;
  input in_valid;
  output [127:0]tx_data;
  output tx_valid;
  input [7:0]rx_tx_enable;
  input rx_power_trigger;
  input [15:0]rx_meter_point;
  output rx_sum_square_vld;
  output [63:0]rx_sum_square;
  input rst_sync;
  output [16:0]jesd_rx_err;
endmodule
