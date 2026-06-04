// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Fri Oct 31 17:42:31 2025
// Host        : User-001 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ pcie_stub.v
// Design      : pcie
// Purpose     : Stub declaration of top-level module interface
// Device      : xczu9eg-ffvb1156-3-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "pcie_core_top,Vivado 2019.2" *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(phy_refclk, phy_gtrefclk, phy_rst_n, 
  phy_txdata, phy_txdatak, phy_txdata_valid, phy_txstart_block, phy_txsync_header, phy_rxp, 
  phy_rxn, phy_txdetectrx, phy_txelecidle, phy_txcompliance, phy_rxpolarity, phy_powerdown, 
  phy_rate, phy_txmargin, phy_txswing, phy_txdeemph, phy_txeq_ctrl, phy_txeq_preset, 
  phy_txeq_coeff, phy_rxeq_ctrl, phy_rxeq_txpreset, as_mac_in_detect, as_cdr_hold_req, 
  phy_coreclk, phy_userclk, phy_mcapclk, phy_pclk, phy_txp, phy_txn, phy_rxdata, phy_rxdatak, 
  phy_rxdata_valid, phy_rxstart_block, phy_rxsync_header, phy_rxvalid, phy_phystatus, 
  phy_phystatus_rst, phy_rxelecidle, phy_rxstatus, phy_txeq_fs, phy_txeq_lf, 
  phy_txeq_new_coeff, phy_txeq_done, phy_rxeq_preset_sel, phy_rxeq_new_txcoeff, 
  phy_rxeq_adapt_done, phy_rxeq_done, gt_gtpowergood)
/* synthesis syn_black_box black_box_pad_pin="phy_refclk,phy_gtrefclk,phy_rst_n,phy_txdata[255:0],phy_txdatak[7:0],phy_txdata_valid[3:0],phy_txstart_block[3:0],phy_txsync_header[7:0],phy_rxp[3:0],phy_rxn[3:0],phy_txdetectrx,phy_txelecidle[3:0],phy_txcompliance[3:0],phy_rxpolarity[3:0],phy_powerdown[1:0],phy_rate[1:0],phy_txmargin[2:0],phy_txswing,phy_txdeemph,phy_txeq_ctrl[7:0],phy_txeq_preset[15:0],phy_txeq_coeff[23:0],phy_rxeq_ctrl[7:0],phy_rxeq_txpreset[15:0],as_mac_in_detect,as_cdr_hold_req,phy_coreclk,phy_userclk,phy_mcapclk,phy_pclk,phy_txp[3:0],phy_txn[3:0],phy_rxdata[255:0],phy_rxdatak[7:0],phy_rxdata_valid[3:0],phy_rxstart_block[7:0],phy_rxsync_header[7:0],phy_rxvalid[3:0],phy_phystatus[3:0],phy_phystatus_rst,phy_rxelecidle[3:0],phy_rxstatus[11:0],phy_txeq_fs[5:0],phy_txeq_lf[5:0],phy_txeq_new_coeff[71:0],phy_txeq_done[3:0],phy_rxeq_preset_sel[3:0],phy_rxeq_new_txcoeff[71:0],phy_rxeq_adapt_done[3:0],phy_rxeq_done[3:0],gt_gtpowergood[3:0]" */;
  input phy_refclk;
  input phy_gtrefclk;
  input phy_rst_n;
  input [255:0]phy_txdata;
  input [7:0]phy_txdatak;
  input [3:0]phy_txdata_valid;
  input [3:0]phy_txstart_block;
  input [7:0]phy_txsync_header;
  input [3:0]phy_rxp;
  input [3:0]phy_rxn;
  input phy_txdetectrx;
  input [3:0]phy_txelecidle;
  input [3:0]phy_txcompliance;
  input [3:0]phy_rxpolarity;
  input [1:0]phy_powerdown;
  input [1:0]phy_rate;
  input [2:0]phy_txmargin;
  input phy_txswing;
  input phy_txdeemph;
  input [7:0]phy_txeq_ctrl;
  input [15:0]phy_txeq_preset;
  input [23:0]phy_txeq_coeff;
  input [7:0]phy_rxeq_ctrl;
  input [15:0]phy_rxeq_txpreset;
  input as_mac_in_detect;
  input as_cdr_hold_req;
  output phy_coreclk;
  output phy_userclk;
  output phy_mcapclk;
  output phy_pclk;
  output [3:0]phy_txp;
  output [3:0]phy_txn;
  output [255:0]phy_rxdata;
  output [7:0]phy_rxdatak;
  output [3:0]phy_rxdata_valid;
  output [7:0]phy_rxstart_block;
  output [7:0]phy_rxsync_header;
  output [3:0]phy_rxvalid;
  output [3:0]phy_phystatus;
  output phy_phystatus_rst;
  output [3:0]phy_rxelecidle;
  output [11:0]phy_rxstatus;
  output [5:0]phy_txeq_fs;
  output [5:0]phy_txeq_lf;
  output [71:0]phy_txeq_new_coeff;
  output [3:0]phy_txeq_done;
  output [3:0]phy_rxeq_preset_sel;
  output [71:0]phy_rxeq_new_txcoeff;
  output [3:0]phy_rxeq_adapt_done;
  output [3:0]phy_rxeq_done;
  output [3:0]gt_gtpowergood;
endmodule
