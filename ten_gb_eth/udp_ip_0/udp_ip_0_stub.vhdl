-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.3 (win64) Build 2405991 Thu Dec  6 23:38:27 MST 2018
-- Date        : Sat Nov 18 11:13:12 2023
-- Host        : USER-20230713DM running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               e:/fpga_ku_mac/10g_udp_xczu9cg_new/test/test.srcs/sources_1/ip/udp_ip_0/udp_ip_0_stub.vhdl
-- Design      : udp_ip_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xczu9cg-ffvc900-2-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity udp_ip_0 is
  Port ( 
    local_ip_addr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    gateway : in STD_LOGIC_VECTOR ( 31 downto 0 );
    local_mac_addr : in STD_LOGIC_VECTOR ( 47 downto 0 );
    dst_ip_addr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    udp_src_port : in STD_LOGIC_VECTOR ( 15 downto 0 );
    udp_dst_port : in STD_LOGIC_VECTOR ( 15 downto 0 );
    udp_active : out STD_LOGIC;
    rx_axis_aclk : in STD_LOGIC;
    rx_axis_areset : in STD_LOGIC;
    mac_rx_axis_tdata : in STD_LOGIC_VECTOR ( 63 downto 0 );
    mac_rx_axis_tkeep : in STD_LOGIC_VECTOR ( 7 downto 0 );
    mac_rx_axis_tvalid : in STD_LOGIC;
    mac_rx_axis_tlast : in STD_LOGIC;
    mac_rx_axis_tusr : in STD_LOGIC;
    udp_rx_axis_tdata : out STD_LOGIC_VECTOR ( 63 downto 0 );
    udp_rx_axis_tkeep : out STD_LOGIC_VECTOR ( 7 downto 0 );
    udp_rx_axis_tvalid : out STD_LOGIC;
    udp_rx_axis_tlast : out STD_LOGIC;
    udp_rx_axis_tusr : out STD_LOGIC;
    udp_rcvd_src_ip_addr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    tx_axis_aclk : in STD_LOGIC;
    tx_axis_areset : in STD_LOGIC;
    udp_tx_axis_tdata : in STD_LOGIC_VECTOR ( 63 downto 0 );
    udp_tx_axis_tkeep : in STD_LOGIC_VECTOR ( 7 downto 0 );
    udp_tx_axis_tvalid : in STD_LOGIC;
    udp_tx_axis_tlast : in STD_LOGIC;
    udp_tx_axis_tready : out STD_LOGIC;
    mac_tx_axis_tdata : out STD_LOGIC_VECTOR ( 63 downto 0 );
    mac_tx_axis_tkeep : out STD_LOGIC_VECTOR ( 7 downto 0 );
    mac_tx_axis_tvalid : out STD_LOGIC;
    mac_tx_axis_tlast : out STD_LOGIC;
    mac_tx_axis_tready : in STD_LOGIC
  );

end udp_ip_0;

architecture stub of udp_ip_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "local_ip_addr[31:0],gateway[31:0],local_mac_addr[47:0],dst_ip_addr[31:0],udp_src_port[15:0],udp_dst_port[15:0],udp_active,rx_axis_aclk,rx_axis_areset,mac_rx_axis_tdata[63:0],mac_rx_axis_tkeep[7:0],mac_rx_axis_tvalid,mac_rx_axis_tlast,mac_rx_axis_tusr,udp_rx_axis_tdata[63:0],udp_rx_axis_tkeep[7:0],udp_rx_axis_tvalid,udp_rx_axis_tlast,udp_rx_axis_tusr,udp_rcvd_src_ip_addr[31:0],tx_axis_aclk,tx_axis_areset,udp_tx_axis_tdata[63:0],udp_tx_axis_tkeep[7:0],udp_tx_axis_tvalid,udp_tx_axis_tlast,udp_tx_axis_tready,mac_tx_axis_tdata[63:0],mac_tx_axis_tkeep[7:0],mac_tx_axis_tvalid,mac_tx_axis_tlast,mac_tx_axis_tready";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "udp_top,Vivado 2018.3";
begin
end;
