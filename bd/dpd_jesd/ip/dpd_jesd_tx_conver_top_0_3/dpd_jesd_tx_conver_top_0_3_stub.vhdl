-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
-- Date        : Fri Mar 27 10:37:08 2026
-- Host        : DESKTOP-I7GOOLL running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               E:/9026fpga/top_nvme/top/ordu_top.srcs/sources_1/bd/dpd_jesd/ip/dpd_jesd_tx_conver_top_0_3/dpd_jesd_tx_conver_top_0_3_stub.vhdl
-- Design      : dpd_jesd_tx_conver_top_0_3
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xczu9cg-ffvc900-2-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dpd_jesd_tx_conver_top_0_3 is
  Port ( 
    rx_clk : in STD_LOGIC;
    tx_clk : in STD_LOGIC;
    resetn : in STD_LOGIC;
    tx_tready : in STD_LOGIC;
    tx_start_frame : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_start_multiframe : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axis_tdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    s_axis_tvalid : in STD_LOGIC;
    s_axis_tuser : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_tlast : in STD_LOGIC;
    s_axis_tready : out STD_LOGIC;
    tx_data : out STD_LOGIC_VECTOR ( 127 downto 0 );
    test_valid : in STD_LOGIC_VECTOR ( 3 downto 0 );
    chan_num : in STD_LOGIC_VECTOR ( 7 downto 0 );
    pwr_tx_data : out STD_LOGIC_VECTOR ( 127 downto 0 )
  );

end dpd_jesd_tx_conver_top_0_3;

architecture stub of dpd_jesd_tx_conver_top_0_3 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "rx_clk,tx_clk,resetn,tx_tready,tx_start_frame[3:0],tx_start_multiframe[3:0],s_axis_tdata[127:0],s_axis_tvalid,s_axis_tuser[31:0],s_axis_tlast,s_axis_tready,tx_data[127:0],test_valid[3:0],chan_num[7:0],pwr_tx_data[127:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "tx_conver_top,Vivado 2019.2";
begin
end;
