// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Mon Dec  1 14:54:22 2025
// Host        : User-001 running 64-bit major release  (build 9200)
// Command     : write_verilog -mode synth_stub nvme_hc_prot.v
// Design      : nvme_hc_prot
// Purpose     : Stub declaration of top-level module interface
// Device      : xczu9cg-ffvc900-2-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
module nvme_hc_prot(axi_lite_clk, axi_lite_rstn, axi_clk, axi_rstn, 
  pcie0_pclk, pcie0_uclk, nvme0_clk, nvme0_srst, nvme0_irq, axi0_lite_awaddr, 
  axi0_lite_awvalid, axi0_lite_awready, axi0_lite_wdata, axi0_lite_wvalid, 
  axi0_lite_wready, axi0_lite_bresp, axi0_lite_bvalid, axi0_lite_bready, axi0_lite_araddr, 
  axi0_lite_arvalid, axi0_lite_arready, axi0_lite_rdata, axi0_lite_rresp, axi0_lite_rvalid, 
  axi0_lite_rready, axi0_awid, axi0_awaddr, axi0_awlen, axi0_awsize, axi0_awburst, 
  axi0_awvalid, axi0_awready, axi0_wdata, axi0_wstrb, axi0_wlast, axi0_wvalid, axi0_wready, 
  axi0_bid, axi0_bresp, axi0_bvalid, axi0_bready, axi0_arid, axi0_araddr, axi0_arlen, 
  axi0_arsize, axi0_arburst, axi0_arvalid, axi0_arready, axi0_rid, axi0_rdata, axi0_rresp, 
  axi0_rlast, axi0_rvalid, axi0_rready, phy0_txdata, phy0_txdatak, phy0_txdata_valid, 
  phy0_txstart_block, phy0_txsync_header, phy0_rxdata, phy0_rxdatak, phy0_rxdata_valid, 
  phy0_rxstart_block, phy0_rxsync_header, phy0_txdetectrx, phy0_txelecidle, 
  phy0_txcompliance, phy0_rxpolarity, phy0_powerdown, phy0_rate, phy0_rxlanervs, 
  phy0_rxvalid, phy0_phystatus, phy0_phystatus_rst, phy0_rxelecidle, phy0_rxstatus, 
  phy0_txmargin, phy0_txswing, phy0_txdeemph, phy0_txeq_ctrl, phy0_txeq_preset, 
  phy0_txeq_coeff, phy0_txeq_fs, phy0_txeq_lf, phy0_txeq_new_coeff, phy0_txeq_done, 
  phy0_rxeq_ctrl, phy0_rxeq_txpreset, phy0_rxeq_preset_sel, phy0_rxeq_new_txcoeff, 
  phy0_rxeq_adapt_done, phy0_rxeq_done, as0_mac_in_detect, as0_cdr_hold_req, as0_mac_in_l0, 
  cfg0_rx_pm_state)
/* synthesis syn_black_box black_box_pad_pin="axi_lite_clk,axi_lite_rstn,axi_clk,axi_rstn,pcie0_pclk,pcie0_uclk,nvme0_clk,nvme0_srst,nvme0_irq,axi0_lite_awaddr[15:0],axi0_lite_awvalid,axi0_lite_awready,axi0_lite_wdata[31:0],axi0_lite_wvalid,axi0_lite_wready,axi0_lite_bresp[1:0],axi0_lite_bvalid,axi0_lite_bready,axi0_lite_araddr[15:0],axi0_lite_arvalid,axi0_lite_arready,axi0_lite_rdata[31:0],axi0_lite_rresp[1:0],axi0_lite_rvalid,axi0_lite_rready,axi0_awid[3:0],axi0_awaddr[63:0],axi0_awlen[7:0],axi0_awsize[2:0],axi0_awburst[1:0],axi0_awvalid,axi0_awready,axi0_wdata[255:0],axi0_wstrb[31:0],axi0_wlast,axi0_wvalid,axi0_wready,axi0_bid[3:0],axi0_bresp[1:0],axi0_bvalid,axi0_bready,axi0_arid[3:0],axi0_araddr[63:0],axi0_arlen[7:0],axi0_arsize[2:0],axi0_arburst[1:0],axi0_arvalid,axi0_arready,axi0_rid[3:0],axi0_rdata[255:0],axi0_rresp[1:0],axi0_rlast,axi0_rvalid,axi0_rready,phy0_txdata[255:0],phy0_txdatak[7:0],phy0_txdata_valid[3:0],phy0_txstart_block[3:0],phy0_txsync_header[7:0],phy0_rxdata[255:0],phy0_rxdatak[7:0],phy0_rxdata_valid[3:0],phy0_rxstart_block[7:0],phy0_rxsync_header[7:0],phy0_txdetectrx,phy0_txelecidle[3:0],phy0_txcompliance[3:0],phy0_rxpolarity[3:0],phy0_powerdown[1:0],phy0_rate[1:0],phy0_rxlanervs,phy0_rxvalid[3:0],phy0_phystatus[3:0],phy0_phystatus_rst,phy0_rxelecidle[3:0],phy0_rxstatus[11:0],phy0_txmargin[2:0],phy0_txswing,phy0_txdeemph,phy0_txeq_ctrl[7:0],phy0_txeq_preset[15:0],phy0_txeq_coeff[23:0],phy0_txeq_fs[5:0],phy0_txeq_lf[5:0],phy0_txeq_new_coeff[71:0],phy0_txeq_done[3:0],phy0_rxeq_ctrl[7:0],phy0_rxeq_txpreset[15:0],phy0_rxeq_preset_sel[3:0],phy0_rxeq_new_txcoeff[71:0],phy0_rxeq_adapt_done[3:0],phy0_rxeq_done[3:0],as0_mac_in_detect,as0_cdr_hold_req,as0_mac_in_l0,cfg0_rx_pm_state[1:0]" */;
  input axi_lite_clk;
  input axi_lite_rstn;
  input axi_clk;
  input axi_rstn;
  input pcie0_pclk;
  input pcie0_uclk;
  input nvme0_clk;
  input nvme0_srst;
  output nvme0_irq;
  input [15:0]axi0_lite_awaddr;
  input axi0_lite_awvalid;
  output axi0_lite_awready;
  input [31:0]axi0_lite_wdata;
  input axi0_lite_wvalid;
  output axi0_lite_wready;
  output [1:0]axi0_lite_bresp;
  output axi0_lite_bvalid;
  input axi0_lite_bready;
  input [15:0]axi0_lite_araddr;
  input axi0_lite_arvalid;
  output axi0_lite_arready;
  output [31:0]axi0_lite_rdata;
  output [1:0]axi0_lite_rresp;
  output axi0_lite_rvalid;
  input axi0_lite_rready;
  output [3:0]axi0_awid;
  output [63:0]axi0_awaddr;
  output [7:0]axi0_awlen;
  output [2:0]axi0_awsize;
  output [1:0]axi0_awburst;
  output axi0_awvalid;
  input axi0_awready;
  output [255:0]axi0_wdata;
  output [31:0]axi0_wstrb;
  output axi0_wlast;
  output axi0_wvalid;
  input axi0_wready;
  input [3:0]axi0_bid;
  input [1:0]axi0_bresp;
  input axi0_bvalid;
  output axi0_bready;
  output [3:0]axi0_arid;
  output [63:0]axi0_araddr;
  output [7:0]axi0_arlen;
  output [2:0]axi0_arsize;
  output [1:0]axi0_arburst;
  output axi0_arvalid;
  input axi0_arready;
  input [3:0]axi0_rid;
  input [255:0]axi0_rdata;
  input [1:0]axi0_rresp;
  input axi0_rlast;
  input axi0_rvalid;
  output axi0_rready;
  output [255:0]phy0_txdata;
  output [7:0]phy0_txdatak;
  output [3:0]phy0_txdata_valid;
  output [3:0]phy0_txstart_block;
  output [7:0]phy0_txsync_header;
  input [255:0]phy0_rxdata;
  input [7:0]phy0_rxdatak;
  input [3:0]phy0_rxdata_valid;
  input [7:0]phy0_rxstart_block;
  input [7:0]phy0_rxsync_header;
  output phy0_txdetectrx;
  output [3:0]phy0_txelecidle;
  output [3:0]phy0_txcompliance;
  output [3:0]phy0_rxpolarity;
  output [1:0]phy0_powerdown;
  output [1:0]phy0_rate;
  output phy0_rxlanervs;
  input [3:0]phy0_rxvalid;
  input [3:0]phy0_phystatus;
  input phy0_phystatus_rst;
  input [3:0]phy0_rxelecidle;
  input [11:0]phy0_rxstatus;
  output [2:0]phy0_txmargin;
  output phy0_txswing;
  output phy0_txdeemph;
  output [7:0]phy0_txeq_ctrl;
  output [15:0]phy0_txeq_preset;
  output [23:0]phy0_txeq_coeff;
  input [5:0]phy0_txeq_fs;
  input [5:0]phy0_txeq_lf;
  input [71:0]phy0_txeq_new_coeff;
  input [3:0]phy0_txeq_done;
  output [7:0]phy0_rxeq_ctrl;
  output [15:0]phy0_rxeq_txpreset;
  input [3:0]phy0_rxeq_preset_sel;
  input [71:0]phy0_rxeq_new_txcoeff;
  input [3:0]phy0_rxeq_adapt_done;
  input [3:0]phy0_rxeq_done;
  output as0_mac_in_detect;
  output as0_cdr_hold_req;
  output as0_mac_in_l0;
  output [1:0]cfg0_rx_pm_state;
endmodule
