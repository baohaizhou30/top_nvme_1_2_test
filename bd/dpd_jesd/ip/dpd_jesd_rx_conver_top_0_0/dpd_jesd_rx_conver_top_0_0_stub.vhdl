-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
-- Date        : Fri Mar 27 10:38:04 2026
-- Host        : DESKTOP-I7GOOLL running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               E:/9026fpga/top_nvme/top/ordu_top.srcs/sources_1/bd/dpd_jesd/ip/dpd_jesd_rx_conver_top_0_0/dpd_jesd_rx_conver_top_0_0_stub.vhdl
-- Design      : dpd_jesd_rx_conver_top_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xczu9cg-ffvc900-2-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dpd_jesd_rx_conver_top_0_0 is
  Port ( 
    rx_clk : in STD_LOGIC;
    tx_clk : in STD_LOGIC;
    resetn : in STD_LOGIC;
    rx_start_of_frame : in STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_end_of_frame : in STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_start_of_multiframe : in STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_end_of_multiframe : in STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_frame_error : in STD_LOGIC_VECTOR ( 7 downto 0 );
    lane_data : in STD_LOGIC_VECTOR ( 63 downto 0 );
    in_valid : in STD_LOGIC;
    tx_data : out STD_LOGIC_VECTOR ( 127 downto 0 );
    tx_valid : out STD_LOGIC;
    rx_tx_enable : in STD_LOGIC_VECTOR ( 7 downto 0 );
    rx_power_trigger : in STD_LOGIC;
    rx_meter_point : in STD_LOGIC_VECTOR ( 15 downto 0 );
    rx_sum_square_vld : out STD_LOGIC;
    rx_sum_square : out STD_LOGIC_VECTOR ( 63 downto 0 );
    rst_sync : in STD_LOGIC;
    jesd_rx_err : out STD_LOGIC_VECTOR ( 16 downto 0 )
  );

end dpd_jesd_rx_conver_top_0_0;

architecture stub of dpd_jesd_rx_conver_top_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "rx_clk,tx_clk,resetn,rx_start_of_frame[3:0],rx_end_of_frame[3:0],rx_start_of_multiframe[3:0],rx_end_of_multiframe[3:0],rx_frame_error[7:0],lane_data[63:0],in_valid,tx_data[127:0],tx_valid,rx_tx_enable[7:0],rx_power_trigger,rx_meter_point[15:0],rx_sum_square_vld,rx_sum_square[63:0],rst_sync,jesd_rx_err[16:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "rx_conver_top,Vivado 2019.2";
begin
end;
