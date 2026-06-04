-- (c) Copyright 1995-2025 Xilinx, Inc. All rights reserved.
-- 
-- This file contains confidential and proprietary information
-- of Xilinx, Inc. and is protected under U.S. and
-- international copyright and other intellectual property
-- laws.
-- 
-- DISCLAIMER
-- This disclaimer is not a license and does not grant any
-- rights to the materials distributed herewith. Except as
-- otherwise provided in a valid license issued to you by
-- Xilinx, and to the maximum extent permitted by applicable
-- law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
-- WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
-- AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
-- BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
-- INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
-- (2) Xilinx shall not be liable (whether in contract or tort,
-- including negligence, or under any other theory of
-- liability) for any loss or damage of any kind or nature
-- related to, arising under or in connection with these
-- materials, including for any direct, or any indirect,
-- special, incidental, or consequential loss or damage
-- (including loss of data, profits, goodwill, or any type of
-- loss or damage suffered as a result of any action brought
-- by a third party) even if such damage or loss was
-- reasonably foreseeable or Xilinx had been advised of the
-- possibility of the same.
-- 
-- CRITICAL APPLICATIONS
-- Xilinx products are not designed or intended to be fail-
-- safe, or for use in any application requiring fail-safe
-- performance, such as life-support or safety devices or
-- systems, Class III medical devices, nuclear facilities,
-- applications related to the deployment of airbags, or any
-- other applications that could lead to death, personal
-- injury, or severe property or environmental damage
-- (individually and collectively, "Critical
-- Applications"). Customer assumes the sole risk and
-- liability of any use of Xilinx products in Critical
-- Applications, subject only to applicable laws and
-- regulations governing limitations on product liability.
-- 
-- THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
-- PART OF THIS FILE AT ALL TIMES.
-- 
-- DO NOT MODIFY THIS FILE.

-- IP VLNV: xilinx.com:ip:gtwizard_ultrascale:1.7
-- IP Revision: 7

-- The following code must appear in the VHDL architecture header.

------------- Begin Cut here for COMPONENT Declaration ------ COMP_TAG
COMPONENT pcie_gt
  PORT (
    gtwiz_userclk_tx_reset_in : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    gtwiz_userclk_tx_active_in : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    gtwiz_userclk_rx_active_in : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    gtwiz_reset_tx_done_in : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    gtwiz_reset_rx_done_in : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    gtwiz_gthe4_cpll_cal_txoutclk_period_in : IN STD_LOGIC_VECTOR(71 DOWNTO 0);
    gtwiz_gthe4_cpll_cal_cnt_tol_in : IN STD_LOGIC_VECTOR(71 DOWNTO 0);
    gtwiz_gthe4_cpll_cal_bufg_ce_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    drpaddr_common_in : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    drpclk_common_in : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    drpdi_common_in : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    drpen_common_in : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    drpwe_common_in : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    gtrefclk00_in : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    gtrefclk01_in : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    pcierateqpll0_in : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    pcierateqpll1_in : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    qpll0pd_in : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    qpll0reset_in : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    qpll1pd_in : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    qpll1reset_in : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    rcalenb_in : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    drpdo_common_out : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
    drprdy_common_out : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    qpll0lock_out : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    qpll0outclk_out : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    qpll0outrefclk_out : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    qpll1lock_out : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    qpll1outclk_out : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    qpll1outrefclk_out : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    cpllfreqlock_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    cpllpd_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    cpllreset_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    drpaddr_in : IN STD_LOGIC_VECTOR(39 DOWNTO 0);
    drpclk_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    drpdi_in : IN STD_LOGIC_VECTOR(63 DOWNTO 0);
    drpen_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    drprst_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    drpwe_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    gthrxn_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    gthrxp_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    gtrefclk0_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    gtrxreset_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    gttxreset_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    loopback_in : IN STD_LOGIC_VECTOR(11 DOWNTO 0);
    pcieeqrxeqadaptdone_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    pcierstidle_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    pciersttxsyncstart_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    pcieuserratedone_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    qpll0freqlock_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    qpll1freqlock_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    resetovrd_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rx8b10ben_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxbufreset_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxcdrfreqreset_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxcdrhold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxcdrreset_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxcommadeten_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfeagchold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfecfokhold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfekhhold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfelfhold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfelpmreset_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfetap10hold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfetap11hold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfetap12hold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfetap13hold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfetap14hold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfetap15hold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfetap2hold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfetap3hold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfetap4hold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfetap5hold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfetap6hold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfetap7hold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfetap8hold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfetap9hold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfeuthold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxdfevphold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxlpmen_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxlpmgchold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxlpmhfhold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxlpmlfhold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxlpmoshold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxmcommaalignen_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxoshold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxpcommaalignen_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxpcsreset_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxpd_in : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    rxpmareset_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxpolarity_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxprbscntreset_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxprbssel_in : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    rxprogdivreset_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxrate_in : IN STD_LOGIC_VECTOR(11 DOWNTO 0);
    rxslide_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxtermination_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxuserrdy_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxusrclk_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxusrclk2_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    tx8b10ben_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txctrl0_in : IN STD_LOGIC_VECTOR(63 DOWNTO 0);
    txctrl1_in : IN STD_LOGIC_VECTOR(63 DOWNTO 0);
    txctrl2_in : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    txdata_in : IN STD_LOGIC_VECTOR(511 DOWNTO 0);
    txdeemph_in : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    txdetectrx_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txdlybypass_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txdlyen_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txdlyhold_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txdlyovrden_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txdlysreset_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txdlyupdown_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txelecidle_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txmaincursor_in : IN STD_LOGIC_VECTOR(27 DOWNTO 0);
    txmargin_in : IN STD_LOGIC_VECTOR(11 DOWNTO 0);
    txoutclksel_in : IN STD_LOGIC_VECTOR(11 DOWNTO 0);
    txpcsreset_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txpd_in : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    txphalign_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txphalignen_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txphdlypd_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txphdlyreset_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txphdlytstclk_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txphinit_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txphovrden_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txpisopd_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txpmareset_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txpostcursor_in : IN STD_LOGIC_VECTOR(19 DOWNTO 0);
    txprbsforceerr_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txprbssel_in : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    txprecursor_in : IN STD_LOGIC_VECTOR(19 DOWNTO 0);
    txprogdivreset_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txrate_in : IN STD_LOGIC_VECTOR(11 DOWNTO 0);
    txswing_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txsyncallin_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txsyncin_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txsyncmode_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txuserrdy_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txusrclk_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    txusrclk2_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    bufgtce_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    bufgtcemask_out : OUT STD_LOGIC_VECTOR(11 DOWNTO 0);
    bufgtdiv_out : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
    bufgtreset_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    bufgtrstmask_out : OUT STD_LOGIC_VECTOR(11 DOWNTO 0);
    cplllock_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    drpdo_out : OUT STD_LOGIC_VECTOR(63 DOWNTO 0);
    drprdy_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    gthtxn_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    gthtxp_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    gtpowergood_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    pcierategen3_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    pcierateidle_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    pcierateqpllpd_out : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    pcierateqpllreset_out : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    pciesynctxsyncdone_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    pcieusergen3rdy_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    pcieuserphystatusrst_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    pcieuserratestart_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    phystatus_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxbufstatus_out : OUT STD_LOGIC_VECTOR(11 DOWNTO 0);
    rxbyteisaligned_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxbyterealign_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxcdrlock_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxclkcorcnt_out : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    rxcommadet_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxctrl0_out : OUT STD_LOGIC_VECTOR(63 DOWNTO 0);
    rxctrl1_out : OUT STD_LOGIC_VECTOR(63 DOWNTO 0);
    rxctrl2_out : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    rxctrl3_out : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    rxdata_out : OUT STD_LOGIC_VECTOR(511 DOWNTO 0);
    rxelecidle_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxoutclk_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxoutclkfabric_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxoutclkpcs_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxpmaresetdone_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxprbserr_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxprbslocked_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxratedone_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxrecclkout_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxresetdone_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    rxstatus_out : OUT STD_LOGIC_VECTOR(11 DOWNTO 0);
    rxvalid_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    txdlysresetdone_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    txoutclk_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    txoutclkfabric_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    txoutclkpcs_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    txphaligndone_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    txphinitdone_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    txpmaresetdone_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    txprgdivresetdone_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    txresetdone_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    txsyncdone_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    txsyncout_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
  );
END COMPONENT;
-- COMP_TAG_END ------ End COMPONENT Declaration ------------

-- The following code must appear in the VHDL architecture
-- body. Substitute your own instance name and net names.

------------- Begin Cut here for INSTANTIATION Template ----- INST_TAG
your_instance_name : pcie_gt
  PORT MAP (
    gtwiz_userclk_tx_reset_in => gtwiz_userclk_tx_reset_in,
    gtwiz_userclk_tx_active_in => gtwiz_userclk_tx_active_in,
    gtwiz_userclk_rx_active_in => gtwiz_userclk_rx_active_in,
    gtwiz_reset_tx_done_in => gtwiz_reset_tx_done_in,
    gtwiz_reset_rx_done_in => gtwiz_reset_rx_done_in,
    gtwiz_gthe4_cpll_cal_txoutclk_period_in => gtwiz_gthe4_cpll_cal_txoutclk_period_in,
    gtwiz_gthe4_cpll_cal_cnt_tol_in => gtwiz_gthe4_cpll_cal_cnt_tol_in,
    gtwiz_gthe4_cpll_cal_bufg_ce_in => gtwiz_gthe4_cpll_cal_bufg_ce_in,
    drpaddr_common_in => drpaddr_common_in,
    drpclk_common_in => drpclk_common_in,
    drpdi_common_in => drpdi_common_in,
    drpen_common_in => drpen_common_in,
    drpwe_common_in => drpwe_common_in,
    gtrefclk00_in => gtrefclk00_in,
    gtrefclk01_in => gtrefclk01_in,
    pcierateqpll0_in => pcierateqpll0_in,
    pcierateqpll1_in => pcierateqpll1_in,
    qpll0pd_in => qpll0pd_in,
    qpll0reset_in => qpll0reset_in,
    qpll1pd_in => qpll1pd_in,
    qpll1reset_in => qpll1reset_in,
    rcalenb_in => rcalenb_in,
    drpdo_common_out => drpdo_common_out,
    drprdy_common_out => drprdy_common_out,
    qpll0lock_out => qpll0lock_out,
    qpll0outclk_out => qpll0outclk_out,
    qpll0outrefclk_out => qpll0outrefclk_out,
    qpll1lock_out => qpll1lock_out,
    qpll1outclk_out => qpll1outclk_out,
    qpll1outrefclk_out => qpll1outrefclk_out,
    cpllfreqlock_in => cpllfreqlock_in,
    cpllpd_in => cpllpd_in,
    cpllreset_in => cpllreset_in,
    drpaddr_in => drpaddr_in,
    drpclk_in => drpclk_in,
    drpdi_in => drpdi_in,
    drpen_in => drpen_in,
    drprst_in => drprst_in,
    drpwe_in => drpwe_in,
    gthrxn_in => gthrxn_in,
    gthrxp_in => gthrxp_in,
    gtrefclk0_in => gtrefclk0_in,
    gtrxreset_in => gtrxreset_in,
    gttxreset_in => gttxreset_in,
    loopback_in => loopback_in,
    pcieeqrxeqadaptdone_in => pcieeqrxeqadaptdone_in,
    pcierstidle_in => pcierstidle_in,
    pciersttxsyncstart_in => pciersttxsyncstart_in,
    pcieuserratedone_in => pcieuserratedone_in,
    qpll0freqlock_in => qpll0freqlock_in,
    qpll1freqlock_in => qpll1freqlock_in,
    resetovrd_in => resetovrd_in,
    rx8b10ben_in => rx8b10ben_in,
    rxbufreset_in => rxbufreset_in,
    rxcdrfreqreset_in => rxcdrfreqreset_in,
    rxcdrhold_in => rxcdrhold_in,
    rxcdrreset_in => rxcdrreset_in,
    rxcommadeten_in => rxcommadeten_in,
    rxdfeagchold_in => rxdfeagchold_in,
    rxdfecfokhold_in => rxdfecfokhold_in,
    rxdfekhhold_in => rxdfekhhold_in,
    rxdfelfhold_in => rxdfelfhold_in,
    rxdfelpmreset_in => rxdfelpmreset_in,
    rxdfetap10hold_in => rxdfetap10hold_in,
    rxdfetap11hold_in => rxdfetap11hold_in,
    rxdfetap12hold_in => rxdfetap12hold_in,
    rxdfetap13hold_in => rxdfetap13hold_in,
    rxdfetap14hold_in => rxdfetap14hold_in,
    rxdfetap15hold_in => rxdfetap15hold_in,
    rxdfetap2hold_in => rxdfetap2hold_in,
    rxdfetap3hold_in => rxdfetap3hold_in,
    rxdfetap4hold_in => rxdfetap4hold_in,
    rxdfetap5hold_in => rxdfetap5hold_in,
    rxdfetap6hold_in => rxdfetap6hold_in,
    rxdfetap7hold_in => rxdfetap7hold_in,
    rxdfetap8hold_in => rxdfetap8hold_in,
    rxdfetap9hold_in => rxdfetap9hold_in,
    rxdfeuthold_in => rxdfeuthold_in,
    rxdfevphold_in => rxdfevphold_in,
    rxlpmen_in => rxlpmen_in,
    rxlpmgchold_in => rxlpmgchold_in,
    rxlpmhfhold_in => rxlpmhfhold_in,
    rxlpmlfhold_in => rxlpmlfhold_in,
    rxlpmoshold_in => rxlpmoshold_in,
    rxmcommaalignen_in => rxmcommaalignen_in,
    rxoshold_in => rxoshold_in,
    rxpcommaalignen_in => rxpcommaalignen_in,
    rxpcsreset_in => rxpcsreset_in,
    rxpd_in => rxpd_in,
    rxpmareset_in => rxpmareset_in,
    rxpolarity_in => rxpolarity_in,
    rxprbscntreset_in => rxprbscntreset_in,
    rxprbssel_in => rxprbssel_in,
    rxprogdivreset_in => rxprogdivreset_in,
    rxrate_in => rxrate_in,
    rxslide_in => rxslide_in,
    rxtermination_in => rxtermination_in,
    rxuserrdy_in => rxuserrdy_in,
    rxusrclk_in => rxusrclk_in,
    rxusrclk2_in => rxusrclk2_in,
    tx8b10ben_in => tx8b10ben_in,
    txctrl0_in => txctrl0_in,
    txctrl1_in => txctrl1_in,
    txctrl2_in => txctrl2_in,
    txdata_in => txdata_in,
    txdeemph_in => txdeemph_in,
    txdetectrx_in => txdetectrx_in,
    txdlybypass_in => txdlybypass_in,
    txdlyen_in => txdlyen_in,
    txdlyhold_in => txdlyhold_in,
    txdlyovrden_in => txdlyovrden_in,
    txdlysreset_in => txdlysreset_in,
    txdlyupdown_in => txdlyupdown_in,
    txelecidle_in => txelecidle_in,
    txmaincursor_in => txmaincursor_in,
    txmargin_in => txmargin_in,
    txoutclksel_in => txoutclksel_in,
    txpcsreset_in => txpcsreset_in,
    txpd_in => txpd_in,
    txphalign_in => txphalign_in,
    txphalignen_in => txphalignen_in,
    txphdlypd_in => txphdlypd_in,
    txphdlyreset_in => txphdlyreset_in,
    txphdlytstclk_in => txphdlytstclk_in,
    txphinit_in => txphinit_in,
    txphovrden_in => txphovrden_in,
    txpisopd_in => txpisopd_in,
    txpmareset_in => txpmareset_in,
    txpostcursor_in => txpostcursor_in,
    txprbsforceerr_in => txprbsforceerr_in,
    txprbssel_in => txprbssel_in,
    txprecursor_in => txprecursor_in,
    txprogdivreset_in => txprogdivreset_in,
    txrate_in => txrate_in,
    txswing_in => txswing_in,
    txsyncallin_in => txsyncallin_in,
    txsyncin_in => txsyncin_in,
    txsyncmode_in => txsyncmode_in,
    txuserrdy_in => txuserrdy_in,
    txusrclk_in => txusrclk_in,
    txusrclk2_in => txusrclk2_in,
    bufgtce_out => bufgtce_out,
    bufgtcemask_out => bufgtcemask_out,
    bufgtdiv_out => bufgtdiv_out,
    bufgtreset_out => bufgtreset_out,
    bufgtrstmask_out => bufgtrstmask_out,
    cplllock_out => cplllock_out,
    drpdo_out => drpdo_out,
    drprdy_out => drprdy_out,
    gthtxn_out => gthtxn_out,
    gthtxp_out => gthtxp_out,
    gtpowergood_out => gtpowergood_out,
    pcierategen3_out => pcierategen3_out,
    pcierateidle_out => pcierateidle_out,
    pcierateqpllpd_out => pcierateqpllpd_out,
    pcierateqpllreset_out => pcierateqpllreset_out,
    pciesynctxsyncdone_out => pciesynctxsyncdone_out,
    pcieusergen3rdy_out => pcieusergen3rdy_out,
    pcieuserphystatusrst_out => pcieuserphystatusrst_out,
    pcieuserratestart_out => pcieuserratestart_out,
    phystatus_out => phystatus_out,
    rxbufstatus_out => rxbufstatus_out,
    rxbyteisaligned_out => rxbyteisaligned_out,
    rxbyterealign_out => rxbyterealign_out,
    rxcdrlock_out => rxcdrlock_out,
    rxclkcorcnt_out => rxclkcorcnt_out,
    rxcommadet_out => rxcommadet_out,
    rxctrl0_out => rxctrl0_out,
    rxctrl1_out => rxctrl1_out,
    rxctrl2_out => rxctrl2_out,
    rxctrl3_out => rxctrl3_out,
    rxdata_out => rxdata_out,
    rxelecidle_out => rxelecidle_out,
    rxoutclk_out => rxoutclk_out,
    rxoutclkfabric_out => rxoutclkfabric_out,
    rxoutclkpcs_out => rxoutclkpcs_out,
    rxpmaresetdone_out => rxpmaresetdone_out,
    rxprbserr_out => rxprbserr_out,
    rxprbslocked_out => rxprbslocked_out,
    rxratedone_out => rxratedone_out,
    rxrecclkout_out => rxrecclkout_out,
    rxresetdone_out => rxresetdone_out,
    rxstatus_out => rxstatus_out,
    rxvalid_out => rxvalid_out,
    txdlysresetdone_out => txdlysresetdone_out,
    txoutclk_out => txoutclk_out,
    txoutclkfabric_out => txoutclkfabric_out,
    txoutclkpcs_out => txoutclkpcs_out,
    txphaligndone_out => txphaligndone_out,
    txphinitdone_out => txphinitdone_out,
    txpmaresetdone_out => txpmaresetdone_out,
    txprgdivresetdone_out => txprgdivresetdone_out,
    txresetdone_out => txresetdone_out,
    txsyncdone_out => txsyncdone_out,
    txsyncout_out => txsyncout_out
  );
-- INST_TAG_END ------ End INSTANTIATION Template ---------

-- You must compile the wrapper file pcie_gt.vhd when simulating
-- the core, pcie_gt. When compiling the wrapper file, be sure to
-- reference the VHDL simulation library.

