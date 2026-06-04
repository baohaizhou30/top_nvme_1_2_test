-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
-- Date        : Fri Mar 27 10:36:49 2026
-- Host        : DESKTOP-I7GOOLL running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               E:/9026fpga/top_nvme/top/ordu_top.srcs/sources_1/bd/dpd_jesd/ip/dpd_jesd_dfe_gain_ctrl_0_0/dpd_jesd_dfe_gain_ctrl_0_0_stub.vhdl
-- Design      : dpd_jesd_dfe_gain_ctrl_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xczu9cg-ffvc900-2-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dpd_jesd_dfe_gain_ctrl_0_0 is
  Port ( 
    s_axi_ctrl_aclk : in STD_LOGIC;
    s_axi_ctrl_aresetn : in STD_LOGIC;
    s_axi_ctrl_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_ctrl_awvalid : in STD_LOGIC;
    s_axi_ctrl_awready : out STD_LOGIC;
    s_axi_ctrl_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_ctrl_wvalid : in STD_LOGIC;
    s_axi_ctrl_wready : out STD_LOGIC;
    s_axi_ctrl_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_ctrl_bvalid : out STD_LOGIC;
    s_axi_ctrl_bready : in STD_LOGIC;
    s_axi_ctrl_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_ctrl_arvalid : in STD_LOGIC;
    s_axi_ctrl_arready : out STD_LOGIC;
    s_axi_ctrl_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_ctrl_rvalid : out STD_LOGIC;
    s_axi_ctrl_rready : in STD_LOGIC;
    s_axi_ctrl_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    dfe_aclk : in STD_LOGIC;
    dfe_aresetn : in STD_LOGIC;
    s_axis_din_tdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    s_axis_din_tvalid : in STD_LOGIC;
    s_axis_din_tlast : in STD_LOGIC;
    s_axis_din_tuser : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_din_tready : out STD_LOGIC;
    m_axis_dout_tdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    m_axis_dout_tvalid : out STD_LOGIC;
    m_axis_dout_tlast : out STD_LOGIC;
    m_axis_dout_tuser : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_dout_tready : in STD_LOGIC
  );

end dpd_jesd_dfe_gain_ctrl_0_0;

architecture stub of dpd_jesd_dfe_gain_ctrl_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "s_axi_ctrl_aclk,s_axi_ctrl_aresetn,s_axi_ctrl_awaddr[31:0],s_axi_ctrl_awvalid,s_axi_ctrl_awready,s_axi_ctrl_wdata[31:0],s_axi_ctrl_wvalid,s_axi_ctrl_wready,s_axi_ctrl_bresp[1:0],s_axi_ctrl_bvalid,s_axi_ctrl_bready,s_axi_ctrl_araddr[31:0],s_axi_ctrl_arvalid,s_axi_ctrl_arready,s_axi_ctrl_rdata[31:0],s_axi_ctrl_rvalid,s_axi_ctrl_rready,s_axi_ctrl_rresp[1:0],dfe_aclk,dfe_aresetn,s_axis_din_tdata[127:0],s_axis_din_tvalid,s_axis_din_tlast,s_axis_din_tuser[31:0],s_axis_din_tready,m_axis_dout_tdata[127:0],m_axis_dout_tvalid,m_axis_dout_tlast,m_axis_dout_tuser[31:0],m_axis_dout_tready";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "dfe_gain_ctrl,Vivado 2019.2";
begin
end;
