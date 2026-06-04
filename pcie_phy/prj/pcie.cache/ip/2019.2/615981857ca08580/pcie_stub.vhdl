-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
-- Date        : Fri Oct 31 01:49:13 2025
-- Host        : User-001 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ pcie_stub.vhdl
-- Design      : pcie
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xczu9eg-ffvb1156-3-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
    phy_refclk : in STD_LOGIC;
    phy_gtrefclk : in STD_LOGIC;
    phy_rst_n : in STD_LOGIC;
    phy_txdata : in STD_LOGIC_VECTOR ( 255 downto 0 );
    phy_txdatak : in STD_LOGIC_VECTOR ( 7 downto 0 );
    phy_txdata_valid : in STD_LOGIC_VECTOR ( 3 downto 0 );
    phy_txstart_block : in STD_LOGIC_VECTOR ( 3 downto 0 );
    phy_txsync_header : in STD_LOGIC_VECTOR ( 7 downto 0 );
    phy_rxp : in STD_LOGIC_VECTOR ( 3 downto 0 );
    phy_rxn : in STD_LOGIC_VECTOR ( 3 downto 0 );
    phy_txdetectrx : in STD_LOGIC;
    phy_txelecidle : in STD_LOGIC_VECTOR ( 3 downto 0 );
    phy_txcompliance : in STD_LOGIC_VECTOR ( 3 downto 0 );
    phy_rxpolarity : in STD_LOGIC_VECTOR ( 3 downto 0 );
    phy_powerdown : in STD_LOGIC_VECTOR ( 1 downto 0 );
    phy_rate : in STD_LOGIC_VECTOR ( 1 downto 0 );
    phy_txmargin : in STD_LOGIC_VECTOR ( 2 downto 0 );
    phy_txswing : in STD_LOGIC;
    phy_txdeemph : in STD_LOGIC;
    phy_txeq_ctrl : in STD_LOGIC_VECTOR ( 7 downto 0 );
    phy_txeq_preset : in STD_LOGIC_VECTOR ( 15 downto 0 );
    phy_txeq_coeff : in STD_LOGIC_VECTOR ( 23 downto 0 );
    phy_rxeq_ctrl : in STD_LOGIC_VECTOR ( 7 downto 0 );
    phy_rxeq_txpreset : in STD_LOGIC_VECTOR ( 15 downto 0 );
    as_mac_in_detect : in STD_LOGIC;
    as_cdr_hold_req : in STD_LOGIC;
    phy_coreclk : out STD_LOGIC;
    phy_userclk : out STD_LOGIC;
    phy_mcapclk : out STD_LOGIC;
    phy_pclk : out STD_LOGIC;
    phy_txp : out STD_LOGIC_VECTOR ( 3 downto 0 );
    phy_txn : out STD_LOGIC_VECTOR ( 3 downto 0 );
    phy_rxdata : out STD_LOGIC_VECTOR ( 255 downto 0 );
    phy_rxdatak : out STD_LOGIC_VECTOR ( 7 downto 0 );
    phy_rxdata_valid : out STD_LOGIC_VECTOR ( 3 downto 0 );
    phy_rxstart_block : out STD_LOGIC_VECTOR ( 7 downto 0 );
    phy_rxsync_header : out STD_LOGIC_VECTOR ( 7 downto 0 );
    phy_rxvalid : out STD_LOGIC_VECTOR ( 3 downto 0 );
    phy_phystatus : out STD_LOGIC_VECTOR ( 3 downto 0 );
    phy_phystatus_rst : out STD_LOGIC;
    phy_rxelecidle : out STD_LOGIC_VECTOR ( 3 downto 0 );
    phy_rxstatus : out STD_LOGIC_VECTOR ( 11 downto 0 );
    phy_txeq_fs : out STD_LOGIC_VECTOR ( 5 downto 0 );
    phy_txeq_lf : out STD_LOGIC_VECTOR ( 5 downto 0 );
    phy_txeq_new_coeff : out STD_LOGIC_VECTOR ( 71 downto 0 );
    phy_txeq_done : out STD_LOGIC_VECTOR ( 3 downto 0 );
    phy_rxeq_preset_sel : out STD_LOGIC_VECTOR ( 3 downto 0 );
    phy_rxeq_new_txcoeff : out STD_LOGIC_VECTOR ( 71 downto 0 );
    phy_rxeq_adapt_done : out STD_LOGIC_VECTOR ( 3 downto 0 );
    phy_rxeq_done : out STD_LOGIC_VECTOR ( 3 downto 0 );
    gt_gtpowergood : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );

end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "phy_refclk,phy_gtrefclk,phy_rst_n,phy_txdata[255:0],phy_txdatak[7:0],phy_txdata_valid[3:0],phy_txstart_block[3:0],phy_txsync_header[7:0],phy_rxp[3:0],phy_rxn[3:0],phy_txdetectrx,phy_txelecidle[3:0],phy_txcompliance[3:0],phy_rxpolarity[3:0],phy_powerdown[1:0],phy_rate[1:0],phy_txmargin[2:0],phy_txswing,phy_txdeemph,phy_txeq_ctrl[7:0],phy_txeq_preset[15:0],phy_txeq_coeff[23:0],phy_rxeq_ctrl[7:0],phy_rxeq_txpreset[15:0],as_mac_in_detect,as_cdr_hold_req,phy_coreclk,phy_userclk,phy_mcapclk,phy_pclk,phy_txp[3:0],phy_txn[3:0],phy_rxdata[255:0],phy_rxdatak[7:0],phy_rxdata_valid[3:0],phy_rxstart_block[7:0],phy_rxsync_header[7:0],phy_rxvalid[3:0],phy_phystatus[3:0],phy_phystatus_rst,phy_rxelecidle[3:0],phy_rxstatus[11:0],phy_txeq_fs[5:0],phy_txeq_lf[5:0],phy_txeq_new_coeff[71:0],phy_txeq_done[3:0],phy_rxeq_preset_sel[3:0],phy_rxeq_new_txcoeff[71:0],phy_rxeq_adapt_done[3:0],phy_rxeq_done[3:0],gt_gtpowergood[3:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "pcie_core_top,Vivado 2019.2";
begin
end;
