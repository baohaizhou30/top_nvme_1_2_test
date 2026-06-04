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

-- IP VLNV: xilinx.com:ip:pcie_phy:1.0
-- IP Revision: 12

-- The following code must appear in the VHDL architecture header.

------------- Begin Cut here for COMPONENT Declaration ------ COMP_TAG
COMPONENT pcie
  PORT (
    phy_refclk : IN STD_LOGIC;
    phy_gtrefclk : IN STD_LOGIC;
    phy_rst_n : IN STD_LOGIC;
    phy_txdata : IN STD_LOGIC_VECTOR(255 DOWNTO 0);
    phy_txdatak : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    phy_txdata_valid : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    phy_txstart_block : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    phy_txsync_header : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    phy_rxp : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    phy_rxn : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    phy_txdetectrx : IN STD_LOGIC;
    phy_txelecidle : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    phy_txcompliance : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    phy_rxpolarity : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    phy_powerdown : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    phy_rate : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    phy_txmargin : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    phy_txswing : IN STD_LOGIC;
    phy_txdeemph : IN STD_LOGIC;
    phy_txeq_ctrl : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    phy_txeq_preset : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    phy_txeq_coeff : IN STD_LOGIC_VECTOR(23 DOWNTO 0);
    phy_rxeq_ctrl : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    phy_rxeq_txpreset : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    as_mac_in_detect : IN STD_LOGIC;
    as_cdr_hold_req : IN STD_LOGIC;
    phy_coreclk : OUT STD_LOGIC;
    phy_userclk : OUT STD_LOGIC;
    phy_mcapclk : OUT STD_LOGIC;
    phy_pclk : OUT STD_LOGIC;
    phy_txp : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    phy_txn : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    phy_rxdata : OUT STD_LOGIC_VECTOR(255 DOWNTO 0);
    phy_rxdatak : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    phy_rxdata_valid : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    phy_rxstart_block : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    phy_rxsync_header : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    phy_rxvalid : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    phy_phystatus : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    phy_phystatus_rst : OUT STD_LOGIC;
    phy_rxelecidle : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    phy_rxstatus : OUT STD_LOGIC_VECTOR(11 DOWNTO 0);
    phy_txeq_fs : OUT STD_LOGIC_VECTOR(5 DOWNTO 0);
    phy_txeq_lf : OUT STD_LOGIC_VECTOR(5 DOWNTO 0);
    phy_txeq_new_coeff : OUT STD_LOGIC_VECTOR(71 DOWNTO 0);
    phy_txeq_done : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    phy_rxeq_preset_sel : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    phy_rxeq_new_txcoeff : OUT STD_LOGIC_VECTOR(71 DOWNTO 0);
    phy_rxeq_adapt_done : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    phy_rxeq_done : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    gt_gtpowergood : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
  );
END COMPONENT;
-- COMP_TAG_END ------ End COMPONENT Declaration ------------

-- The following code must appear in the VHDL architecture
-- body. Substitute your own instance name and net names.

------------- Begin Cut here for INSTANTIATION Template ----- INST_TAG
your_instance_name : pcie
  PORT MAP (
    phy_refclk => phy_refclk,
    phy_gtrefclk => phy_gtrefclk,
    phy_rst_n => phy_rst_n,
    phy_txdata => phy_txdata,
    phy_txdatak => phy_txdatak,
    phy_txdata_valid => phy_txdata_valid,
    phy_txstart_block => phy_txstart_block,
    phy_txsync_header => phy_txsync_header,
    phy_rxp => phy_rxp,
    phy_rxn => phy_rxn,
    phy_txdetectrx => phy_txdetectrx,
    phy_txelecidle => phy_txelecidle,
    phy_txcompliance => phy_txcompliance,
    phy_rxpolarity => phy_rxpolarity,
    phy_powerdown => phy_powerdown,
    phy_rate => phy_rate,
    phy_txmargin => phy_txmargin,
    phy_txswing => phy_txswing,
    phy_txdeemph => phy_txdeemph,
    phy_txeq_ctrl => phy_txeq_ctrl,
    phy_txeq_preset => phy_txeq_preset,
    phy_txeq_coeff => phy_txeq_coeff,
    phy_rxeq_ctrl => phy_rxeq_ctrl,
    phy_rxeq_txpreset => phy_rxeq_txpreset,
    as_mac_in_detect => as_mac_in_detect,
    as_cdr_hold_req => as_cdr_hold_req,
    phy_coreclk => phy_coreclk,
    phy_userclk => phy_userclk,
    phy_mcapclk => phy_mcapclk,
    phy_pclk => phy_pclk,
    phy_txp => phy_txp,
    phy_txn => phy_txn,
    phy_rxdata => phy_rxdata,
    phy_rxdatak => phy_rxdatak,
    phy_rxdata_valid => phy_rxdata_valid,
    phy_rxstart_block => phy_rxstart_block,
    phy_rxsync_header => phy_rxsync_header,
    phy_rxvalid => phy_rxvalid,
    phy_phystatus => phy_phystatus,
    phy_phystatus_rst => phy_phystatus_rst,
    phy_rxelecidle => phy_rxelecidle,
    phy_rxstatus => phy_rxstatus,
    phy_txeq_fs => phy_txeq_fs,
    phy_txeq_lf => phy_txeq_lf,
    phy_txeq_new_coeff => phy_txeq_new_coeff,
    phy_txeq_done => phy_txeq_done,
    phy_rxeq_preset_sel => phy_rxeq_preset_sel,
    phy_rxeq_new_txcoeff => phy_rxeq_new_txcoeff,
    phy_rxeq_adapt_done => phy_rxeq_adapt_done,
    phy_rxeq_done => phy_rxeq_done,
    gt_gtpowergood => gt_gtpowergood
  );
-- INST_TAG_END ------ End INSTANTIATION Template ---------

-- You must compile the wrapper file pcie.vhd when simulating
-- the core, pcie. When compiling the wrapper file, be sure to
-- reference the VHDL simulation library.

