-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
-- Date        : Fri Mar 27 10:38:23 2026
-- Host        : DESKTOP-I7GOOLL running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               E:/9026fpga/top_nvme/top/ordu_top.srcs/sources_1/bd/dpd_jesd/ip/dpd_jesd_orx_conver_top_0_0/dpd_jesd_orx_conver_top_0_0_stub.vhdl
-- Design      : dpd_jesd_orx_conver_top_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xczu9cg-ffvc900-2-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dpd_jesd_orx_conver_top_0_0 is
  Port ( 
    rx_clk : in STD_LOGIC;
    conver_clk : in STD_LOGIC;
    tx_clk : in STD_LOGIC;
    resetn : in STD_LOGIC;
    lane_data : in STD_LOGIC_VECTOR ( 63 downto 0 );
    in_valid : in STD_LOGIC;
    rx_start_of_frame : in STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_end_of_frame : in STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_start_of_multiframe : in STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_end_of_multiframe : in STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_frame_error : in STD_LOGIC_VECTOR ( 7 downto 0 );
    recv_en : in STD_LOGIC;
    srx_cfg_vld : in STD_LOGIC_VECTOR ( 15 downto 0 );
    srx_cfg_user : in STD_LOGIC_VECTOR ( 7 downto 0 );
    axis_srx_tdata : out STD_LOGIC_VECTOR ( 63 downto 0 );
    axis_srx_tvalid : out STD_LOGIC;
    axis_srx_tready : in STD_LOGIC;
    axis_srx_tuser : out STD_LOGIC_VECTOR ( 7 downto 0 );
    srx_ctrl_tdata : in STD_LOGIC_VECTOR ( 7 downto 0 );
    srx_ctrl_tvalid : in STD_LOGIC;
    srx_ctrl_tready : out STD_LOGIC;
    fb_ctrl : out STD_LOGIC_VECTOR ( 2 downto 0 );
    orx_0_flag : in STD_LOGIC;
    tx_orx_map : in STD_LOGIC_VECTOR ( 7 downto 0 );
    fre_modfy_flag : in STD_LOGIC;
    orx_1_ctrl : out STD_LOGIC;
    orx_1_enable : out STD_LOGIC;
    orx_3_enable : out STD_LOGIC;
    orx_1_select : out STD_LOGIC;
    orx_3_select : out STD_LOGIC;
    rst_sync : in STD_LOGIC;
    pwr_sts_flag : out STD_LOGIC;
    pwr_sts_infor : out STD_LOGIC_VECTOR ( 7 downto 0 );
    pwr_orx_data : out STD_LOGIC_VECTOR ( 31 downto 0 )
  );

end dpd_jesd_orx_conver_top_0_0;

architecture stub of dpd_jesd_orx_conver_top_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "rx_clk,conver_clk,tx_clk,resetn,lane_data[63:0],in_valid,rx_start_of_frame[3:0],rx_end_of_frame[3:0],rx_start_of_multiframe[3:0],rx_end_of_multiframe[3:0],rx_frame_error[7:0],recv_en,srx_cfg_vld[15:0],srx_cfg_user[7:0],axis_srx_tdata[63:0],axis_srx_tvalid,axis_srx_tready,axis_srx_tuser[7:0],srx_ctrl_tdata[7:0],srx_ctrl_tvalid,srx_ctrl_tready,fb_ctrl[2:0],orx_0_flag,tx_orx_map[7:0],fre_modfy_flag,orx_1_ctrl,orx_1_enable,orx_3_enable,orx_1_select,orx_3_select,rst_sync,pwr_sts_flag,pwr_sts_infor[7:0],pwr_orx_data[31:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "orx_conver_top,Vivado 2019.2";
begin
end;
