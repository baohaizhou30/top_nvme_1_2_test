// (c) Copyright 1995-2025 Xilinx, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of Xilinx, Inc. and is protected under U.S. and
// international copyright and other intellectual property
// laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// Xilinx, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) Xilinx shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or Xilinx had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// Xilinx products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of Xilinx products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


// IP VLNV: xilinx.com:ip:pcie_phy:1.0
// IP Revision: 12

(* X_CORE_INFO = "pcie_core_top,Vivado 2019.2" *)
(* CHECK_LICENSE_TYPE = "pcie,pcie_core_top,{}" *)
(* CORE_GENERATION_INFO = "pcie,pcie_core_top,{x_ipProduct=Vivado 2019.2,x_ipVendor=xilinx.com,x_ipLibrary=ip,x_ipName=pcie_phy,x_ipVersion=1.0,x_ipCoreRevision=12,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,COMPONENT_NAME=pcie_phy_0,PHY_LANE=4,PHY_MAX_SPEED=3,PHY_REFCLK_FREQ=0,PHY_USERCLK_FREQ=3,PHY_CORECLK_FREQ=1,PLL_TYPE=QPLL1,PIPELINE_STAGES=2,REFCLK1_LOCATION=Bank_229_MGTREFCLK0,PHY_ASYNC_EN=FALSE,TX_PRESET=4,INS_LOSS_PROFILE=ADD_IN_CARD,GT_TYPE=GTH,FPGA_FAMILY=USM,SILICON_VER_STR=Production,PHY_DATA_WIDTH=64,RX_DETEC\
T=0,ASPM=No_ASPM,FPGA_XCVR=H,EXT_CH_GT_DRP=FALSE,GTCOM_IN_CORE=1}" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module pcie (
  phy_refclk,
  phy_gtrefclk,
  phy_rst_n,
  phy_txdata,
  phy_txdatak,
  phy_txdata_valid,
  phy_txstart_block,
  phy_txsync_header,
  phy_rxp,
  phy_rxn,
  phy_txdetectrx,
  phy_txelecidle,
  phy_txcompliance,
  phy_rxpolarity,
  phy_powerdown,
  phy_rate,
  phy_txmargin,
  phy_txswing,
  phy_txdeemph,
  phy_txeq_ctrl,
  phy_txeq_preset,
  phy_txeq_coeff,
  phy_rxeq_ctrl,
  phy_rxeq_txpreset,
  as_mac_in_detect,
  as_cdr_hold_req,
  phy_coreclk,
  phy_userclk,
  phy_mcapclk,
  phy_pclk,
  phy_txp,
  phy_txn,
  phy_rxdata,
  phy_rxdatak,
  phy_rxdata_valid,
  phy_rxstart_block,
  phy_rxsync_header,
  phy_rxvalid,
  phy_phystatus,
  phy_phystatus_rst,
  phy_rxelecidle,
  phy_rxstatus,
  phy_txeq_fs,
  phy_txeq_lf,
  phy_txeq_new_coeff,
  phy_txeq_done,
  phy_rxeq_preset_sel,
  phy_rxeq_new_txcoeff,
  phy_rxeq_adapt_done,
  phy_rxeq_done,
  gt_gtpowergood
);

(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.PHY_REF_CLK, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.PHY_REF_CLK CLK" *)
input wire phy_refclk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.PHY_GTREFCLK, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.PHY_GTREFCLK CLK" *)
input wire phy_gtrefclk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.PHY_RST_N, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.PHY_RST_N RST" *)
input wire phy_rst_n;
input wire [255 : 0] phy_txdata;
input wire [7 : 0] phy_txdatak;
input wire [3 : 0] phy_txdata_valid;
input wire [3 : 0] phy_txstart_block;
input wire [7 : 0] phy_txsync_header;
(* X_INTERFACE_INFO = "xilinx.com:interface:pcie_7x_mgt:1.0 pcie_mgt rxn" *)
input wire [3 : 0] phy_rxp;
(* X_INTERFACE_INFO = "xilinx.com:interface:pcie_7x_mgt:1.0 pcie_mgt rxp" *)
input wire [3 : 0] phy_rxn;
input wire phy_txdetectrx;
input wire [3 : 0] phy_txelecidle;
input wire [3 : 0] phy_txcompliance;
input wire [3 : 0] phy_rxpolarity;
input wire [1 : 0] phy_powerdown;
input wire [1 : 0] phy_rate;
input wire [2 : 0] phy_txmargin;
input wire phy_txswing;
input wire phy_txdeemph;
input wire [7 : 0] phy_txeq_ctrl;
input wire [15 : 0] phy_txeq_preset;
input wire [23 : 0] phy_txeq_coeff;
input wire [7 : 0] phy_rxeq_ctrl;
input wire [15 : 0] phy_rxeq_txpreset;
input wire as_mac_in_detect;
input wire as_cdr_hold_req;
output wire phy_coreclk;
output wire phy_userclk;
output wire phy_mcapclk;
output wire phy_pclk;
(* X_INTERFACE_INFO = "xilinx.com:interface:pcie_7x_mgt:1.0 pcie_mgt txn" *)
output wire [3 : 0] phy_txp;
(* X_INTERFACE_INFO = "xilinx.com:interface:pcie_7x_mgt:1.0 pcie_mgt txp" *)
output wire [3 : 0] phy_txn;
output wire [255 : 0] phy_rxdata;
output wire [7 : 0] phy_rxdatak;
output wire [3 : 0] phy_rxdata_valid;
output wire [7 : 0] phy_rxstart_block;
output wire [7 : 0] phy_rxsync_header;
output wire [3 : 0] phy_rxvalid;
output wire [3 : 0] phy_phystatus;
output wire phy_phystatus_rst;
output wire [3 : 0] phy_rxelecidle;
output wire [11 : 0] phy_rxstatus;
output wire [5 : 0] phy_txeq_fs;
output wire [5 : 0] phy_txeq_lf;
output wire [71 : 0] phy_txeq_new_coeff;
output wire [3 : 0] phy_txeq_done;
output wire [3 : 0] phy_rxeq_preset_sel;
output wire [71 : 0] phy_rxeq_new_txcoeff;
output wire [3 : 0] phy_rxeq_adapt_done;
output wire [3 : 0] phy_rxeq_done;
output wire [3 : 0] gt_gtpowergood;

  pcie_core_top #(
    .COMPONENT_NAME("pcie_phy_0"),
    .PHY_LANE(4),
    .PHY_MAX_SPEED(3),
    .PHY_REFCLK_FREQ(0),
    .PHY_USERCLK_FREQ(3),
    .PHY_CORECLK_FREQ(1),
    .PLL_TYPE("QPLL1"),
    .PIPELINE_STAGES(2),
    .REFCLK1_LOCATION("Bank_229_MGTREFCLK0"),
    .PHY_ASYNC_EN("FALSE"),
    .TX_PRESET(4),
    .INS_LOSS_PROFILE("ADD_IN_CARD"),
    .GT_TYPE("GTH"),
    .FPGA_FAMILY("USM"),
    .SILICON_VER_STR("Production"),
    .PHY_DATA_WIDTH(64),
    .RX_DETECT(0),
    .ASPM("No_ASPM"),
    .FPGA_XCVR("H"),
    .EXT_CH_GT_DRP("FALSE"),
    .GTCOM_IN_CORE(1)
  ) inst (
    .phy_refclk(phy_refclk),
    .phy_gtrefclk(phy_gtrefclk),
    .phy_rst_n(phy_rst_n),
    .phy_txdata(phy_txdata),
    .phy_txdatak(phy_txdatak),
    .phy_txdata_valid(phy_txdata_valid),
    .phy_txstart_block(phy_txstart_block),
    .phy_txsync_header(phy_txsync_header),
    .phy_rxp(phy_rxp),
    .phy_rxn(phy_rxn),
    .phy_txdetectrx(phy_txdetectrx),
    .phy_txelecidle(phy_txelecidle),
    .phy_txcompliance(phy_txcompliance),
    .phy_rxpolarity(phy_rxpolarity),
    .phy_powerdown(phy_powerdown),
    .phy_rate(phy_rate),
    .phy_txmargin(phy_txmargin),
    .phy_txswing(phy_txswing),
    .phy_txdeemph(phy_txdeemph),
    .phy_txeq_ctrl(phy_txeq_ctrl),
    .phy_txeq_preset(phy_txeq_preset),
    .phy_txeq_coeff(phy_txeq_coeff),
    .phy_rxeq_ctrl(phy_rxeq_ctrl),
    .phy_rxeq_txpreset(phy_rxeq_txpreset),
    .as_mac_in_L0(1'B0),
    .cfg_rx_pm_state(2'B0),
    .as_mac_in_detect(as_mac_in_detect),
    .as_cdr_hold_req(as_cdr_hold_req),
    .phy_coreclk(phy_coreclk),
    .phy_userclk(phy_userclk),
    .phy_mcapclk(phy_mcapclk),
    .phy_pclk(phy_pclk),
    .phy_txp(phy_txp),
    .phy_txn(phy_txn),
    .phy_rxdata(phy_rxdata),
    .phy_rxdatak(phy_rxdatak),
    .phy_rxdata_valid(phy_rxdata_valid),
    .phy_rxstart_block(phy_rxstart_block),
    .phy_rxsync_header(phy_rxsync_header),
    .phy_rxvalid(phy_rxvalid),
    .phy_phystatus(phy_phystatus),
    .phy_phystatus_rst(phy_phystatus_rst),
    .phy_rxelecidle(phy_rxelecidle),
    .phy_rxstatus(phy_rxstatus),
    .phy_txeq_fs(phy_txeq_fs),
    .phy_txeq_lf(phy_txeq_lf),
    .phy_txeq_new_coeff(phy_txeq_new_coeff),
    .phy_txeq_done(phy_txeq_done),
    .phy_rxeq_preset_sel(phy_rxeq_preset_sel),
    .phy_rxeq_new_txcoeff(phy_rxeq_new_txcoeff),
    .phy_rxeq_adapt_done(phy_rxeq_adapt_done),
    .phy_rxeq_done(phy_rxeq_done),
    .gt_drpaddr(40'B0),
    .gt_drpen(4'B0),
    .gt_drpdi(64'B0),
    .gt_drpwe(4'B0),
    .gt_drpdo(),
    .gt_drprdy(),
    .gt_gtpowergood(gt_gtpowergood),
    .ext_qpllxrefclk(),
    .ext_qpllxrate(),
    .ext_qpllxrcalenb(),
    .ext_qpll0pd(),
    .ext_qpll0reset(),
    .ext_qpll0lock_out(1'B0),
    .ext_qpll0outclk_out(1'B0),
    .ext_qpll0outrefclk_out(1'B0),
    .ext_qpll1pd(),
    .ext_qpll1reset(),
    .ext_qpll1lock_out(1'B0),
    .ext_qpll1outclk_out(1'B0),
    .ext_qpll1outrefclk_out(1'B0)
  );
endmodule
