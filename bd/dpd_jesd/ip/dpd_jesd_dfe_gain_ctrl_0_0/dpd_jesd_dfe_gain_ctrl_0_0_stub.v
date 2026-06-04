// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Fri Mar 27 10:36:49 2026
// Host        : DESKTOP-I7GOOLL running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               E:/9026fpga/top_nvme/top/ordu_top.srcs/sources_1/bd/dpd_jesd/ip/dpd_jesd_dfe_gain_ctrl_0_0/dpd_jesd_dfe_gain_ctrl_0_0_stub.v
// Design      : dpd_jesd_dfe_gain_ctrl_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xczu9cg-ffvc900-2-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "dfe_gain_ctrl,Vivado 2019.2" *)
module dpd_jesd_dfe_gain_ctrl_0_0(s_axi_ctrl_aclk, s_axi_ctrl_aresetn, 
  s_axi_ctrl_awaddr, s_axi_ctrl_awvalid, s_axi_ctrl_awready, s_axi_ctrl_wdata, 
  s_axi_ctrl_wvalid, s_axi_ctrl_wready, s_axi_ctrl_bresp, s_axi_ctrl_bvalid, 
  s_axi_ctrl_bready, s_axi_ctrl_araddr, s_axi_ctrl_arvalid, s_axi_ctrl_arready, 
  s_axi_ctrl_rdata, s_axi_ctrl_rvalid, s_axi_ctrl_rready, s_axi_ctrl_rresp, dfe_aclk, 
  dfe_aresetn, s_axis_din_tdata, s_axis_din_tvalid, s_axis_din_tlast, s_axis_din_tuser, 
  s_axis_din_tready, m_axis_dout_tdata, m_axis_dout_tvalid, m_axis_dout_tlast, 
  m_axis_dout_tuser, m_axis_dout_tready)
/* synthesis syn_black_box black_box_pad_pin="s_axi_ctrl_aclk,s_axi_ctrl_aresetn,s_axi_ctrl_awaddr[31:0],s_axi_ctrl_awvalid,s_axi_ctrl_awready,s_axi_ctrl_wdata[31:0],s_axi_ctrl_wvalid,s_axi_ctrl_wready,s_axi_ctrl_bresp[1:0],s_axi_ctrl_bvalid,s_axi_ctrl_bready,s_axi_ctrl_araddr[31:0],s_axi_ctrl_arvalid,s_axi_ctrl_arready,s_axi_ctrl_rdata[31:0],s_axi_ctrl_rvalid,s_axi_ctrl_rready,s_axi_ctrl_rresp[1:0],dfe_aclk,dfe_aresetn,s_axis_din_tdata[127:0],s_axis_din_tvalid,s_axis_din_tlast,s_axis_din_tuser[31:0],s_axis_din_tready,m_axis_dout_tdata[127:0],m_axis_dout_tvalid,m_axis_dout_tlast,m_axis_dout_tuser[31:0],m_axis_dout_tready" */;
  input s_axi_ctrl_aclk;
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
  input dfe_aclk;
  input dfe_aresetn;
  input [127:0]s_axis_din_tdata;
  input s_axis_din_tvalid;
  input s_axis_din_tlast;
  input [31:0]s_axis_din_tuser;
  output s_axis_din_tready;
  output [127:0]m_axis_dout_tdata;
  output m_axis_dout_tvalid;
  output m_axis_dout_tlast;
  output [31:0]m_axis_dout_tuser;
  input m_axis_dout_tready;
endmodule
