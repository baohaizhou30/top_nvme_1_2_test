// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Fri Mar 27 10:36:46 2026
// Host        : DESKTOP-I7GOOLL running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               E:/9026fpga/top_nvme/top/ordu_top.srcs/sources_1/bd/dpd_jesd/ip/dpd_jesd_s_axi_lite_0_0/dpd_jesd_s_axi_lite_0_0_stub.v
// Design      : dpd_jesd_s_axi_lite_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xczu9cg-ffvc900-2-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "s_axi_lite,Vivado 2019.2" *)
module dpd_jesd_s_axi_lite_0_0(s_axi_ctrl_aclk, pre_clk, tx_refclk, rx_refclk, 
  s_axi_ctrl_aresetn, s_axi_ctrl_awaddr, s_axi_ctrl_awvalid, s_axi_ctrl_awready, 
  s_axi_ctrl_wdata, s_axi_ctrl_wvalid, s_axi_ctrl_wready, s_axi_ctrl_bresp, 
  s_axi_ctrl_bvalid, s_axi_ctrl_bready, s_axi_ctrl_araddr, s_axi_ctrl_arvalid, 
  s_axi_ctrl_arready, s_axi_ctrl_rdata, s_axi_ctrl_rvalid, s_axi_ctrl_rready, 
  s_axi_ctrl_rresp, cfr_resetn, cpg_resetn, dpd_resetn, jesd_tx_resetn, jesd_rx_resetn, 
  led_test, recv_en, srx_cfg_vld, srx_cfg_user, test_valid, chan_num, rd_vld, rd_data, wr_rd_vld, 
  wr_rd_data)
/* synthesis syn_black_box black_box_pad_pin="s_axi_ctrl_aclk,pre_clk,tx_refclk,rx_refclk,s_axi_ctrl_aresetn,s_axi_ctrl_awaddr[31:0],s_axi_ctrl_awvalid,s_axi_ctrl_awready,s_axi_ctrl_wdata[31:0],s_axi_ctrl_wvalid,s_axi_ctrl_wready,s_axi_ctrl_bresp[1:0],s_axi_ctrl_bvalid,s_axi_ctrl_bready,s_axi_ctrl_araddr[31:0],s_axi_ctrl_arvalid,s_axi_ctrl_arready,s_axi_ctrl_rdata[31:0],s_axi_ctrl_rvalid,s_axi_ctrl_rready,s_axi_ctrl_rresp[1:0],cfr_resetn,cpg_resetn,dpd_resetn,jesd_tx_resetn,jesd_rx_resetn,led_test[1:0],recv_en,srx_cfg_vld[15:0],srx_cfg_user[7:0],test_valid[3:0],chan_num[7:0],rd_vld,rd_data[31:0],wr_rd_vld,wr_rd_data[42:0]" */;
  input s_axi_ctrl_aclk;
  input pre_clk;
  input tx_refclk;
  input rx_refclk;
  input s_axi_ctrl_aresetn;
  input [31:0]s_axi_ctrl_awaddr;
  input s_axi_ctrl_awvalid;
  output s_axi_ctrl_awready;
  input [31:0]s_axi_ctrl_wdata;
  input s_axi_ctrl_wvalid;
  output s_axi_ctrl_wready;
  output [1:0]s_axi_ctrl_bresp;
  output s_axi_ctrl_bvalid;
  input s_axi_ctrl_bready;
  input [31:0]s_axi_ctrl_araddr;
  input s_axi_ctrl_arvalid;
  output s_axi_ctrl_arready;
  output [31:0]s_axi_ctrl_rdata;
  output s_axi_ctrl_rvalid;
  input s_axi_ctrl_rready;
  output [1:0]s_axi_ctrl_rresp;
  output cfr_resetn;
  output cpg_resetn;
  output dpd_resetn;
  output jesd_tx_resetn;
  output jesd_rx_resetn;
  output [1:0]led_test;
  output recv_en;
  output [15:0]srx_cfg_vld;
  output [7:0]srx_cfg_user;
  output [3:0]test_valid;
  output [7:0]chan_num;
  input rd_vld;
  input [31:0]rd_data;
  output wr_rd_vld;
  output [42:0]wr_rd_data;
endmodule
