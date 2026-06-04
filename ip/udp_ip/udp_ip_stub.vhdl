-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.1 (win64) Build 2902540 Wed May 27 19:54:49 MDT 2020
-- Date        : Mon Apr 10 13:39:51 2023
-- Host        : DESKTOP-C3F5G4E running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub e:/ax/ku060/1/10g_udp/10g_udp.srcs/sources_1/ip/udp_ip/udp_ip_stub.vhdl
-- Design      : udp_ip
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xczu9eg-ffvb1156-2-i
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity udp_ip is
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

end udp_ip;

architecture stub of udp_ip is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "local_ip_addr[31:0],gateway[31:0],local_mac_addr[47:0],dst_ip_addr[31:0],udp_src_port[15:0],udp_dst_port[15:0],udp_active,rx_axis_aclk,rx_axis_areset,mac_rx_axis_tdata[63:0],mac_rx_axis_tkeep[7:0],mac_rx_axis_tvalid,mac_rx_axis_tlast,mac_rx_axis_tusr,udp_rx_axis_tdata[63:0],udp_rx_axis_tkeep[7:0],udp_rx_axis_tvalid,udp_rx_axis_tlast,udp_rx_axis_tusr,udp_rcvd_src_ip_addr[31:0],tx_axis_aclk,tx_axis_areset,udp_tx_axis_tdata[63:0],udp_tx_axis_tkeep[7:0],udp_tx_axis_tvalid,udp_tx_axis_tlast,udp_tx_axis_tready,mac_tx_axis_tdata[63:0],mac_tx_axis_tkeep[7:0],mac_tx_axis_tvalid,mac_tx_axis_tlast,mac_tx_axis_tready";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "udp_top,Vivado 2020.1";
begin
end;
