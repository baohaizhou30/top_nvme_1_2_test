-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
-- Date        : Fri Mar 27 10:36:46 2026
-- Host        : DESKTOP-I7GOOLL running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               E:/9026fpga/top_nvme/top/ordu_top.srcs/sources_1/bd/dpd_jesd/ip/dpd_jesd_s_axi_lite_0_0/dpd_jesd_s_axi_lite_0_0_stub.vhdl
-- Design      : dpd_jesd_s_axi_lite_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xczu9cg-ffvc900-2-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dpd_jesd_s_axi_lite_0_0 is
  Port ( 
    s_axi_ctrl_aclk : in STD_LOGIC;
    pre_clk : in STD_LOGIC;
    tx_refclk : in STD_LOGIC;
    rx_refclk : in STD_LOGIC;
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
    cfr_resetn : out STD_LOGIC;
    cpg_resetn : out STD_LOGIC;
    dpd_resetn : out STD_LOGIC;
    jesd_tx_resetn : out STD_LOGIC;
    jesd_rx_resetn : out STD_LOGIC;
    led_test : out STD_LOGIC_VECTOR ( 1 downto 0 );
    recv_en : out STD_LOGIC;
    srx_cfg_vld : out STD_LOGIC_VECTOR ( 15 downto 0 );
    srx_cfg_user : out STD_LOGIC_VECTOR ( 7 downto 0 );
    test_valid : out STD_LOGIC_VECTOR ( 3 downto 0 );
    chan_num : out STD_LOGIC_VECTOR ( 7 downto 0 );
    rd_vld : in STD_LOGIC;
    rd_data : in STD_LOGIC_VECTOR ( 31 downto 0 );
    wr_rd_vld : out STD_LOGIC;
    wr_rd_data : out STD_LOGIC_VECTOR ( 42 downto 0 )
  );

end dpd_jesd_s_axi_lite_0_0;

architecture stub of dpd_jesd_s_axi_lite_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "s_axi_ctrl_aclk,pre_clk,tx_refclk,rx_refclk,s_axi_ctrl_aresetn,s_axi_ctrl_awaddr[31:0],s_axi_ctrl_awvalid,s_axi_ctrl_awready,s_axi_ctrl_wdata[31:0],s_axi_ctrl_wvalid,s_axi_ctrl_wready,s_axi_ctrl_bresp[1:0],s_axi_ctrl_bvalid,s_axi_ctrl_bready,s_axi_ctrl_araddr[31:0],s_axi_ctrl_arvalid,s_axi_ctrl_arready,s_axi_ctrl_rdata[31:0],s_axi_ctrl_rvalid,s_axi_ctrl_rready,s_axi_ctrl_rresp[1:0],cfr_resetn,cpg_resetn,dpd_resetn,jesd_tx_resetn,jesd_rx_resetn,led_test[1:0],recv_en,srx_cfg_vld[15:0],srx_cfg_user[7:0],test_valid[3:0],chan_num[7:0],rd_vld,rd_data[31:0],wr_rd_vld,wr_rd_data[42:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "s_axi_lite,Vivado 2019.2";
begin
end;
