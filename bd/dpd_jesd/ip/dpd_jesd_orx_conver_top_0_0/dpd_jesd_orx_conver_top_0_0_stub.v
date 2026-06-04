// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Fri Mar 27 10:38:23 2026
// Host        : DESKTOP-I7GOOLL running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               E:/9026fpga/top_nvme/top/ordu_top.srcs/sources_1/bd/dpd_jesd/ip/dpd_jesd_orx_conver_top_0_0/dpd_jesd_orx_conver_top_0_0_stub.v
// Design      : dpd_jesd_orx_conver_top_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xczu9cg-ffvc900-2-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "orx_conver_top,Vivado 2019.2" *)
module dpd_jesd_orx_conver_top_0_0(rx_clk, conver_clk, tx_clk, resetn, lane_data, 
  in_valid, rx_start_of_frame, rx_end_of_frame, rx_start_of_multiframe, 
  rx_end_of_multiframe, rx_frame_error, recv_en, srx_cfg_vld, srx_cfg_user, axis_srx_tdata, 
  axis_srx_tvalid, axis_srx_tready, axis_srx_tuser, srx_ctrl_tdata, srx_ctrl_tvalid, 
  srx_ctrl_tready, fb_ctrl, orx_0_flag, tx_orx_map, fre_modfy_flag, orx_1_ctrl, orx_1_enable, 
  orx_3_enable, orx_1_select, orx_3_select, rst_sync, pwr_sts_flag, pwr_sts_infor, 
  pwr_orx_data)
/* synthesis syn_black_box black_box_pad_pin="rx_clk,conver_clk,tx_clk,resetn,lane_data[63:0],in_valid,rx_start_of_frame[3:0],rx_end_of_frame[3:0],rx_start_of_multiframe[3:0],rx_end_of_multiframe[3:0],rx_frame_error[7:0],recv_en,srx_cfg_vld[15:0],srx_cfg_user[7:0],axis_srx_tdata[63:0],axis_srx_tvalid,axis_srx_tready,axis_srx_tuser[7:0],srx_ctrl_tdata[7:0],srx_ctrl_tvalid,srx_ctrl_tready,fb_ctrl[2:0],orx_0_flag,tx_orx_map[7:0],fre_modfy_flag,orx_1_ctrl,orx_1_enable,orx_3_enable,orx_1_select,orx_3_select,rst_sync,pwr_sts_flag,pwr_sts_infor[7:0],pwr_orx_data[31:0]" */;
  input rx_clk;
  input conver_clk;
  input tx_clk;
  input resetn;
  input [63:0]lane_data;
  input in_valid;
  input [3:0]rx_start_of_frame;
  input [3:0]rx_end_of_frame;
  input [3:0]rx_start_of_multiframe;
  input [3:0]rx_end_of_multiframe;
  input [7:0]rx_frame_error;
  input recv_en;
  input [15:0]srx_cfg_vld;
  input [7:0]srx_cfg_user;
  output [63:0]axis_srx_tdata;
  output axis_srx_tvalid;
  input axis_srx_tready;
  output [7:0]axis_srx_tuser;
  input [7:0]srx_ctrl_tdata;
  input srx_ctrl_tvalid;
  output srx_ctrl_tready;
  output [2:0]fb_ctrl;
  input orx_0_flag;
  input [7:0]tx_orx_map;
  input fre_modfy_flag;
  output orx_1_ctrl;
  output orx_1_enable;
  output orx_3_enable;
  output orx_1_select;
  output orx_3_select;
  input rst_sync;
  output pwr_sts_flag;
  output [7:0]pwr_sts_infor;
  output [31:0]pwr_orx_data;
endmodule
