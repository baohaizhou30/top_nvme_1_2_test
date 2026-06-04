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

// The following must be inserted into your Verilog file for this
// core to be instantiated. Change the instance name and port connections
// (in parentheses) to your own signal names.

//----------- Begin Cut here for INSTANTIATION Template ---// INST_TAG
pcie your_instance_name (
  .phy_refclk(phy_refclk),                      // input wire phy_refclk
  .phy_gtrefclk(phy_gtrefclk),                  // input wire phy_gtrefclk
  .phy_rst_n(phy_rst_n),                        // input wire phy_rst_n
  .phy_txdata(phy_txdata),                      // input wire [255 : 0] phy_txdata
  .phy_txdatak(phy_txdatak),                    // input wire [7 : 0] phy_txdatak
  .phy_txdata_valid(phy_txdata_valid),          // input wire [3 : 0] phy_txdata_valid
  .phy_txstart_block(phy_txstart_block),        // input wire [3 : 0] phy_txstart_block
  .phy_txsync_header(phy_txsync_header),        // input wire [7 : 0] phy_txsync_header
  .phy_rxp(phy_rxp),                            // input wire [3 : 0] phy_rxp
  .phy_rxn(phy_rxn),                            // input wire [3 : 0] phy_rxn
  .phy_txdetectrx(phy_txdetectrx),              // input wire phy_txdetectrx
  .phy_txelecidle(phy_txelecidle),              // input wire [3 : 0] phy_txelecidle
  .phy_txcompliance(phy_txcompliance),          // input wire [3 : 0] phy_txcompliance
  .phy_rxpolarity(phy_rxpolarity),              // input wire [3 : 0] phy_rxpolarity
  .phy_powerdown(phy_powerdown),                // input wire [1 : 0] phy_powerdown
  .phy_rate(phy_rate),                          // input wire [1 : 0] phy_rate
  .phy_txmargin(phy_txmargin),                  // input wire [2 : 0] phy_txmargin
  .phy_txswing(phy_txswing),                    // input wire phy_txswing
  .phy_txdeemph(phy_txdeemph),                  // input wire phy_txdeemph
  .phy_txeq_ctrl(phy_txeq_ctrl),                // input wire [7 : 0] phy_txeq_ctrl
  .phy_txeq_preset(phy_txeq_preset),            // input wire [15 : 0] phy_txeq_preset
  .phy_txeq_coeff(phy_txeq_coeff),              // input wire [23 : 0] phy_txeq_coeff
  .phy_rxeq_ctrl(phy_rxeq_ctrl),                // input wire [7 : 0] phy_rxeq_ctrl
  .phy_rxeq_txpreset(phy_rxeq_txpreset),        // input wire [15 : 0] phy_rxeq_txpreset
  .as_mac_in_detect(as_mac_in_detect),          // input wire as_mac_in_detect
  .as_cdr_hold_req(as_cdr_hold_req),            // input wire as_cdr_hold_req
  .phy_coreclk(phy_coreclk),                    // output wire phy_coreclk
  .phy_userclk(phy_userclk),                    // output wire phy_userclk
  .phy_mcapclk(phy_mcapclk),                    // output wire phy_mcapclk
  .phy_pclk(phy_pclk),                          // output wire phy_pclk
  .phy_txp(phy_txp),                            // output wire [3 : 0] phy_txp
  .phy_txn(phy_txn),                            // output wire [3 : 0] phy_txn
  .phy_rxdata(phy_rxdata),                      // output wire [255 : 0] phy_rxdata
  .phy_rxdatak(phy_rxdatak),                    // output wire [7 : 0] phy_rxdatak
  .phy_rxdata_valid(phy_rxdata_valid),          // output wire [3 : 0] phy_rxdata_valid
  .phy_rxstart_block(phy_rxstart_block),        // output wire [7 : 0] phy_rxstart_block
  .phy_rxsync_header(phy_rxsync_header),        // output wire [7 : 0] phy_rxsync_header
  .phy_rxvalid(phy_rxvalid),                    // output wire [3 : 0] phy_rxvalid
  .phy_phystatus(phy_phystatus),                // output wire [3 : 0] phy_phystatus
  .phy_phystatus_rst(phy_phystatus_rst),        // output wire phy_phystatus_rst
  .phy_rxelecidle(phy_rxelecidle),              // output wire [3 : 0] phy_rxelecidle
  .phy_rxstatus(phy_rxstatus),                  // output wire [11 : 0] phy_rxstatus
  .phy_txeq_fs(phy_txeq_fs),                    // output wire [5 : 0] phy_txeq_fs
  .phy_txeq_lf(phy_txeq_lf),                    // output wire [5 : 0] phy_txeq_lf
  .phy_txeq_new_coeff(phy_txeq_new_coeff),      // output wire [71 : 0] phy_txeq_new_coeff
  .phy_txeq_done(phy_txeq_done),                // output wire [3 : 0] phy_txeq_done
  .phy_rxeq_preset_sel(phy_rxeq_preset_sel),    // output wire [3 : 0] phy_rxeq_preset_sel
  .phy_rxeq_new_txcoeff(phy_rxeq_new_txcoeff),  // output wire [71 : 0] phy_rxeq_new_txcoeff
  .phy_rxeq_adapt_done(phy_rxeq_adapt_done),    // output wire [3 : 0] phy_rxeq_adapt_done
  .phy_rxeq_done(phy_rxeq_done),                // output wire [3 : 0] phy_rxeq_done
  .gt_gtpowergood(gt_gtpowergood)              // output wire [3 : 0] gt_gtpowergood
);
// INST_TAG_END ------ End INSTANTIATION Template ---------

// You must compile the wrapper file pcie.v when simulating
// the core, pcie. When compiling the wrapper file, be sure to
// reference the Verilog simulation library.

