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

// IP VLNV: xilinx.com:ip:gtwizard_ultrascale:1.7
// IP Revision: 7

// The following must be inserted into your Verilog file for this
// core to be instantiated. Change the instance name and port connections
// (in parentheses) to your own signal names.

//----------- Begin Cut here for INSTANTIATION Template ---// INST_TAG
pcie_gt your_instance_name (
  .gtwiz_userclk_tx_reset_in(gtwiz_userclk_tx_reset_in),                              // input wire [0 : 0] gtwiz_userclk_tx_reset_in
  .gtwiz_userclk_tx_active_in(gtwiz_userclk_tx_active_in),                            // input wire [0 : 0] gtwiz_userclk_tx_active_in
  .gtwiz_userclk_rx_active_in(gtwiz_userclk_rx_active_in),                            // input wire [0 : 0] gtwiz_userclk_rx_active_in
  .gtwiz_reset_tx_done_in(gtwiz_reset_tx_done_in),                                    // input wire [0 : 0] gtwiz_reset_tx_done_in
  .gtwiz_reset_rx_done_in(gtwiz_reset_rx_done_in),                                    // input wire [0 : 0] gtwiz_reset_rx_done_in
  .gtwiz_gthe4_cpll_cal_txoutclk_period_in(gtwiz_gthe4_cpll_cal_txoutclk_period_in),  // input wire [71 : 0] gtwiz_gthe4_cpll_cal_txoutclk_period_in
  .gtwiz_gthe4_cpll_cal_cnt_tol_in(gtwiz_gthe4_cpll_cal_cnt_tol_in),                  // input wire [71 : 0] gtwiz_gthe4_cpll_cal_cnt_tol_in
  .gtwiz_gthe4_cpll_cal_bufg_ce_in(gtwiz_gthe4_cpll_cal_bufg_ce_in),                  // input wire [3 : 0] gtwiz_gthe4_cpll_cal_bufg_ce_in
  .drpaddr_common_in(drpaddr_common_in),                                              // input wire [15 : 0] drpaddr_common_in
  .drpclk_common_in(drpclk_common_in),                                                // input wire [0 : 0] drpclk_common_in
  .drpdi_common_in(drpdi_common_in),                                                  // input wire [15 : 0] drpdi_common_in
  .drpen_common_in(drpen_common_in),                                                  // input wire [0 : 0] drpen_common_in
  .drpwe_common_in(drpwe_common_in),                                                  // input wire [0 : 0] drpwe_common_in
  .gtrefclk00_in(gtrefclk00_in),                                                      // input wire [0 : 0] gtrefclk00_in
  .gtrefclk01_in(gtrefclk01_in),                                                      // input wire [0 : 0] gtrefclk01_in
  .pcierateqpll0_in(pcierateqpll0_in),                                                // input wire [2 : 0] pcierateqpll0_in
  .pcierateqpll1_in(pcierateqpll1_in),                                                // input wire [2 : 0] pcierateqpll1_in
  .qpll0pd_in(qpll0pd_in),                                                            // input wire [0 : 0] qpll0pd_in
  .qpll0reset_in(qpll0reset_in),                                                      // input wire [0 : 0] qpll0reset_in
  .qpll1pd_in(qpll1pd_in),                                                            // input wire [0 : 0] qpll1pd_in
  .qpll1reset_in(qpll1reset_in),                                                      // input wire [0 : 0] qpll1reset_in
  .rcalenb_in(rcalenb_in),                                                            // input wire [0 : 0] rcalenb_in
  .drpdo_common_out(drpdo_common_out),                                                // output wire [15 : 0] drpdo_common_out
  .drprdy_common_out(drprdy_common_out),                                              // output wire [0 : 0] drprdy_common_out
  .qpll0lock_out(qpll0lock_out),                                                      // output wire [0 : 0] qpll0lock_out
  .qpll0outclk_out(qpll0outclk_out),                                                  // output wire [0 : 0] qpll0outclk_out
  .qpll0outrefclk_out(qpll0outrefclk_out),                                            // output wire [0 : 0] qpll0outrefclk_out
  .qpll1lock_out(qpll1lock_out),                                                      // output wire [0 : 0] qpll1lock_out
  .qpll1outclk_out(qpll1outclk_out),                                                  // output wire [0 : 0] qpll1outclk_out
  .qpll1outrefclk_out(qpll1outrefclk_out),                                            // output wire [0 : 0] qpll1outrefclk_out
  .cpllfreqlock_in(cpllfreqlock_in),                                                  // input wire [3 : 0] cpllfreqlock_in
  .cpllpd_in(cpllpd_in),                                                              // input wire [3 : 0] cpllpd_in
  .cpllreset_in(cpllreset_in),                                                        // input wire [3 : 0] cpllreset_in
  .drpaddr_in(drpaddr_in),                                                            // input wire [39 : 0] drpaddr_in
  .drpclk_in(drpclk_in),                                                              // input wire [3 : 0] drpclk_in
  .drpdi_in(drpdi_in),                                                                // input wire [63 : 0] drpdi_in
  .drpen_in(drpen_in),                                                                // input wire [3 : 0] drpen_in
  .drprst_in(drprst_in),                                                              // input wire [3 : 0] drprst_in
  .drpwe_in(drpwe_in),                                                                // input wire [3 : 0] drpwe_in
  .gthrxn_in(gthrxn_in),                                                              // input wire [3 : 0] gthrxn_in
  .gthrxp_in(gthrxp_in),                                                              // input wire [3 : 0] gthrxp_in
  .gtrefclk0_in(gtrefclk0_in),                                                        // input wire [3 : 0] gtrefclk0_in
  .gtrxreset_in(gtrxreset_in),                                                        // input wire [3 : 0] gtrxreset_in
  .gttxreset_in(gttxreset_in),                                                        // input wire [3 : 0] gttxreset_in
  .loopback_in(loopback_in),                                                          // input wire [11 : 0] loopback_in
  .pcieeqrxeqadaptdone_in(pcieeqrxeqadaptdone_in),                                    // input wire [3 : 0] pcieeqrxeqadaptdone_in
  .pcierstidle_in(pcierstidle_in),                                                    // input wire [3 : 0] pcierstidle_in
  .pciersttxsyncstart_in(pciersttxsyncstart_in),                                      // input wire [3 : 0] pciersttxsyncstart_in
  .pcieuserratedone_in(pcieuserratedone_in),                                          // input wire [3 : 0] pcieuserratedone_in
  .qpll0freqlock_in(qpll0freqlock_in),                                                // input wire [3 : 0] qpll0freqlock_in
  .qpll1freqlock_in(qpll1freqlock_in),                                                // input wire [3 : 0] qpll1freqlock_in
  .resetovrd_in(resetovrd_in),                                                        // input wire [3 : 0] resetovrd_in
  .rx8b10ben_in(rx8b10ben_in),                                                        // input wire [3 : 0] rx8b10ben_in
  .rxbufreset_in(rxbufreset_in),                                                      // input wire [3 : 0] rxbufreset_in
  .rxcdrfreqreset_in(rxcdrfreqreset_in),                                              // input wire [3 : 0] rxcdrfreqreset_in
  .rxcdrhold_in(rxcdrhold_in),                                                        // input wire [3 : 0] rxcdrhold_in
  .rxcdrreset_in(rxcdrreset_in),                                                      // input wire [3 : 0] rxcdrreset_in
  .rxcommadeten_in(rxcommadeten_in),                                                  // input wire [3 : 0] rxcommadeten_in
  .rxdfeagchold_in(rxdfeagchold_in),                                                  // input wire [3 : 0] rxdfeagchold_in
  .rxdfecfokhold_in(rxdfecfokhold_in),                                                // input wire [3 : 0] rxdfecfokhold_in
  .rxdfekhhold_in(rxdfekhhold_in),                                                    // input wire [3 : 0] rxdfekhhold_in
  .rxdfelfhold_in(rxdfelfhold_in),                                                    // input wire [3 : 0] rxdfelfhold_in
  .rxdfelpmreset_in(rxdfelpmreset_in),                                                // input wire [3 : 0] rxdfelpmreset_in
  .rxdfetap10hold_in(rxdfetap10hold_in),                                              // input wire [3 : 0] rxdfetap10hold_in
  .rxdfetap11hold_in(rxdfetap11hold_in),                                              // input wire [3 : 0] rxdfetap11hold_in
  .rxdfetap12hold_in(rxdfetap12hold_in),                                              // input wire [3 : 0] rxdfetap12hold_in
  .rxdfetap13hold_in(rxdfetap13hold_in),                                              // input wire [3 : 0] rxdfetap13hold_in
  .rxdfetap14hold_in(rxdfetap14hold_in),                                              // input wire [3 : 0] rxdfetap14hold_in
  .rxdfetap15hold_in(rxdfetap15hold_in),                                              // input wire [3 : 0] rxdfetap15hold_in
  .rxdfetap2hold_in(rxdfetap2hold_in),                                                // input wire [3 : 0] rxdfetap2hold_in
  .rxdfetap3hold_in(rxdfetap3hold_in),                                                // input wire [3 : 0] rxdfetap3hold_in
  .rxdfetap4hold_in(rxdfetap4hold_in),                                                // input wire [3 : 0] rxdfetap4hold_in
  .rxdfetap5hold_in(rxdfetap5hold_in),                                                // input wire [3 : 0] rxdfetap5hold_in
  .rxdfetap6hold_in(rxdfetap6hold_in),                                                // input wire [3 : 0] rxdfetap6hold_in
  .rxdfetap7hold_in(rxdfetap7hold_in),                                                // input wire [3 : 0] rxdfetap7hold_in
  .rxdfetap8hold_in(rxdfetap8hold_in),                                                // input wire [3 : 0] rxdfetap8hold_in
  .rxdfetap9hold_in(rxdfetap9hold_in),                                                // input wire [3 : 0] rxdfetap9hold_in
  .rxdfeuthold_in(rxdfeuthold_in),                                                    // input wire [3 : 0] rxdfeuthold_in
  .rxdfevphold_in(rxdfevphold_in),                                                    // input wire [3 : 0] rxdfevphold_in
  .rxlpmen_in(rxlpmen_in),                                                            // input wire [3 : 0] rxlpmen_in
  .rxlpmgchold_in(rxlpmgchold_in),                                                    // input wire [3 : 0] rxlpmgchold_in
  .rxlpmhfhold_in(rxlpmhfhold_in),                                                    // input wire [3 : 0] rxlpmhfhold_in
  .rxlpmlfhold_in(rxlpmlfhold_in),                                                    // input wire [3 : 0] rxlpmlfhold_in
  .rxlpmoshold_in(rxlpmoshold_in),                                                    // input wire [3 : 0] rxlpmoshold_in
  .rxmcommaalignen_in(rxmcommaalignen_in),                                            // input wire [3 : 0] rxmcommaalignen_in
  .rxoshold_in(rxoshold_in),                                                          // input wire [3 : 0] rxoshold_in
  .rxpcommaalignen_in(rxpcommaalignen_in),                                            // input wire [3 : 0] rxpcommaalignen_in
  .rxpcsreset_in(rxpcsreset_in),                                                      // input wire [3 : 0] rxpcsreset_in
  .rxpd_in(rxpd_in),                                                                  // input wire [7 : 0] rxpd_in
  .rxpmareset_in(rxpmareset_in),                                                      // input wire [3 : 0] rxpmareset_in
  .rxpolarity_in(rxpolarity_in),                                                      // input wire [3 : 0] rxpolarity_in
  .rxprbscntreset_in(rxprbscntreset_in),                                              // input wire [3 : 0] rxprbscntreset_in
  .rxprbssel_in(rxprbssel_in),                                                        // input wire [15 : 0] rxprbssel_in
  .rxprogdivreset_in(rxprogdivreset_in),                                              // input wire [3 : 0] rxprogdivreset_in
  .rxrate_in(rxrate_in),                                                              // input wire [11 : 0] rxrate_in
  .rxslide_in(rxslide_in),                                                            // input wire [3 : 0] rxslide_in
  .rxtermination_in(rxtermination_in),                                                // input wire [3 : 0] rxtermination_in
  .rxuserrdy_in(rxuserrdy_in),                                                        // input wire [3 : 0] rxuserrdy_in
  .rxusrclk_in(rxusrclk_in),                                                          // input wire [3 : 0] rxusrclk_in
  .rxusrclk2_in(rxusrclk2_in),                                                        // input wire [3 : 0] rxusrclk2_in
  .tx8b10ben_in(tx8b10ben_in),                                                        // input wire [3 : 0] tx8b10ben_in
  .txctrl0_in(txctrl0_in),                                                            // input wire [63 : 0] txctrl0_in
  .txctrl1_in(txctrl1_in),                                                            // input wire [63 : 0] txctrl1_in
  .txctrl2_in(txctrl2_in),                                                            // input wire [31 : 0] txctrl2_in
  .txdata_in(txdata_in),                                                              // input wire [511 : 0] txdata_in
  .txdeemph_in(txdeemph_in),                                                          // input wire [7 : 0] txdeemph_in
  .txdetectrx_in(txdetectrx_in),                                                      // input wire [3 : 0] txdetectrx_in
  .txdlybypass_in(txdlybypass_in),                                                    // input wire [3 : 0] txdlybypass_in
  .txdlyen_in(txdlyen_in),                                                            // input wire [3 : 0] txdlyen_in
  .txdlyhold_in(txdlyhold_in),                                                        // input wire [3 : 0] txdlyhold_in
  .txdlyovrden_in(txdlyovrden_in),                                                    // input wire [3 : 0] txdlyovrden_in
  .txdlysreset_in(txdlysreset_in),                                                    // input wire [3 : 0] txdlysreset_in
  .txdlyupdown_in(txdlyupdown_in),                                                    // input wire [3 : 0] txdlyupdown_in
  .txelecidle_in(txelecidle_in),                                                      // input wire [3 : 0] txelecidle_in
  .txmaincursor_in(txmaincursor_in),                                                  // input wire [27 : 0] txmaincursor_in
  .txmargin_in(txmargin_in),                                                          // input wire [11 : 0] txmargin_in
  .txoutclksel_in(txoutclksel_in),                                                    // input wire [11 : 0] txoutclksel_in
  .txpcsreset_in(txpcsreset_in),                                                      // input wire [3 : 0] txpcsreset_in
  .txpd_in(txpd_in),                                                                  // input wire [7 : 0] txpd_in
  .txphalign_in(txphalign_in),                                                        // input wire [3 : 0] txphalign_in
  .txphalignen_in(txphalignen_in),                                                    // input wire [3 : 0] txphalignen_in
  .txphdlypd_in(txphdlypd_in),                                                        // input wire [3 : 0] txphdlypd_in
  .txphdlyreset_in(txphdlyreset_in),                                                  // input wire [3 : 0] txphdlyreset_in
  .txphdlytstclk_in(txphdlytstclk_in),                                                // input wire [3 : 0] txphdlytstclk_in
  .txphinit_in(txphinit_in),                                                          // input wire [3 : 0] txphinit_in
  .txphovrden_in(txphovrden_in),                                                      // input wire [3 : 0] txphovrden_in
  .txpisopd_in(txpisopd_in),                                                          // input wire [3 : 0] txpisopd_in
  .txpmareset_in(txpmareset_in),                                                      // input wire [3 : 0] txpmareset_in
  .txpostcursor_in(txpostcursor_in),                                                  // input wire [19 : 0] txpostcursor_in
  .txprbsforceerr_in(txprbsforceerr_in),                                              // input wire [3 : 0] txprbsforceerr_in
  .txprbssel_in(txprbssel_in),                                                        // input wire [15 : 0] txprbssel_in
  .txprecursor_in(txprecursor_in),                                                    // input wire [19 : 0] txprecursor_in
  .txprogdivreset_in(txprogdivreset_in),                                              // input wire [3 : 0] txprogdivreset_in
  .txrate_in(txrate_in),                                                              // input wire [11 : 0] txrate_in
  .txswing_in(txswing_in),                                                            // input wire [3 : 0] txswing_in
  .txsyncallin_in(txsyncallin_in),                                                    // input wire [3 : 0] txsyncallin_in
  .txsyncin_in(txsyncin_in),                                                          // input wire [3 : 0] txsyncin_in
  .txsyncmode_in(txsyncmode_in),                                                      // input wire [3 : 0] txsyncmode_in
  .txuserrdy_in(txuserrdy_in),                                                        // input wire [3 : 0] txuserrdy_in
  .txusrclk_in(txusrclk_in),                                                          // input wire [3 : 0] txusrclk_in
  .txusrclk2_in(txusrclk2_in),                                                        // input wire [3 : 0] txusrclk2_in
  .bufgtce_out(bufgtce_out),                                                          // output wire [3 : 0] bufgtce_out
  .bufgtcemask_out(bufgtcemask_out),                                                  // output wire [11 : 0] bufgtcemask_out
  .bufgtdiv_out(bufgtdiv_out),                                                        // output wire [35 : 0] bufgtdiv_out
  .bufgtreset_out(bufgtreset_out),                                                    // output wire [3 : 0] bufgtreset_out
  .bufgtrstmask_out(bufgtrstmask_out),                                                // output wire [11 : 0] bufgtrstmask_out
  .cplllock_out(cplllock_out),                                                        // output wire [3 : 0] cplllock_out
  .drpdo_out(drpdo_out),                                                              // output wire [63 : 0] drpdo_out
  .drprdy_out(drprdy_out),                                                            // output wire [3 : 0] drprdy_out
  .gthtxn_out(gthtxn_out),                                                            // output wire [3 : 0] gthtxn_out
  .gthtxp_out(gthtxp_out),                                                            // output wire [3 : 0] gthtxp_out
  .gtpowergood_out(gtpowergood_out),                                                  // output wire [3 : 0] gtpowergood_out
  .pcierategen3_out(pcierategen3_out),                                                // output wire [3 : 0] pcierategen3_out
  .pcierateidle_out(pcierateidle_out),                                                // output wire [3 : 0] pcierateidle_out
  .pcierateqpllpd_out(pcierateqpllpd_out),                                            // output wire [7 : 0] pcierateqpllpd_out
  .pcierateqpllreset_out(pcierateqpllreset_out),                                      // output wire [7 : 0] pcierateqpllreset_out
  .pciesynctxsyncdone_out(pciesynctxsyncdone_out),                                    // output wire [3 : 0] pciesynctxsyncdone_out
  .pcieusergen3rdy_out(pcieusergen3rdy_out),                                          // output wire [3 : 0] pcieusergen3rdy_out
  .pcieuserphystatusrst_out(pcieuserphystatusrst_out),                                // output wire [3 : 0] pcieuserphystatusrst_out
  .pcieuserratestart_out(pcieuserratestart_out),                                      // output wire [3 : 0] pcieuserratestart_out
  .phystatus_out(phystatus_out),                                                      // output wire [3 : 0] phystatus_out
  .rxbufstatus_out(rxbufstatus_out),                                                  // output wire [11 : 0] rxbufstatus_out
  .rxbyteisaligned_out(rxbyteisaligned_out),                                          // output wire [3 : 0] rxbyteisaligned_out
  .rxbyterealign_out(rxbyterealign_out),                                              // output wire [3 : 0] rxbyterealign_out
  .rxcdrlock_out(rxcdrlock_out),                                                      // output wire [3 : 0] rxcdrlock_out
  .rxclkcorcnt_out(rxclkcorcnt_out),                                                  // output wire [7 : 0] rxclkcorcnt_out
  .rxcommadet_out(rxcommadet_out),                                                    // output wire [3 : 0] rxcommadet_out
  .rxctrl0_out(rxctrl0_out),                                                          // output wire [63 : 0] rxctrl0_out
  .rxctrl1_out(rxctrl1_out),                                                          // output wire [63 : 0] rxctrl1_out
  .rxctrl2_out(rxctrl2_out),                                                          // output wire [31 : 0] rxctrl2_out
  .rxctrl3_out(rxctrl3_out),                                                          // output wire [31 : 0] rxctrl3_out
  .rxdata_out(rxdata_out),                                                            // output wire [511 : 0] rxdata_out
  .rxelecidle_out(rxelecidle_out),                                                    // output wire [3 : 0] rxelecidle_out
  .rxoutclk_out(rxoutclk_out),                                                        // output wire [3 : 0] rxoutclk_out
  .rxoutclkfabric_out(rxoutclkfabric_out),                                            // output wire [3 : 0] rxoutclkfabric_out
  .rxoutclkpcs_out(rxoutclkpcs_out),                                                  // output wire [3 : 0] rxoutclkpcs_out
  .rxpmaresetdone_out(rxpmaresetdone_out),                                            // output wire [3 : 0] rxpmaresetdone_out
  .rxprbserr_out(rxprbserr_out),                                                      // output wire [3 : 0] rxprbserr_out
  .rxprbslocked_out(rxprbslocked_out),                                                // output wire [3 : 0] rxprbslocked_out
  .rxratedone_out(rxratedone_out),                                                    // output wire [3 : 0] rxratedone_out
  .rxrecclkout_out(rxrecclkout_out),                                                  // output wire [3 : 0] rxrecclkout_out
  .rxresetdone_out(rxresetdone_out),                                                  // output wire [3 : 0] rxresetdone_out
  .rxstatus_out(rxstatus_out),                                                        // output wire [11 : 0] rxstatus_out
  .rxvalid_out(rxvalid_out),                                                          // output wire [3 : 0] rxvalid_out
  .txdlysresetdone_out(txdlysresetdone_out),                                          // output wire [3 : 0] txdlysresetdone_out
  .txoutclk_out(txoutclk_out),                                                        // output wire [3 : 0] txoutclk_out
  .txoutclkfabric_out(txoutclkfabric_out),                                            // output wire [3 : 0] txoutclkfabric_out
  .txoutclkpcs_out(txoutclkpcs_out),                                                  // output wire [3 : 0] txoutclkpcs_out
  .txphaligndone_out(txphaligndone_out),                                              // output wire [3 : 0] txphaligndone_out
  .txphinitdone_out(txphinitdone_out),                                                // output wire [3 : 0] txphinitdone_out
  .txpmaresetdone_out(txpmaresetdone_out),                                            // output wire [3 : 0] txpmaresetdone_out
  .txprgdivresetdone_out(txprgdivresetdone_out),                                      // output wire [3 : 0] txprgdivresetdone_out
  .txresetdone_out(txresetdone_out),                                                  // output wire [3 : 0] txresetdone_out
  .txsyncdone_out(txsyncdone_out),                                                    // output wire [3 : 0] txsyncdone_out
  .txsyncout_out(txsyncout_out)                                                      // output wire [3 : 0] txsyncout_out
);
// INST_TAG_END ------ End INSTANTIATION Template ---------

// You must compile the wrapper file pcie_gt.v when simulating
// the core, pcie_gt. When compiling the wrapper file, be sure to
// reference the Verilog simulation library.

