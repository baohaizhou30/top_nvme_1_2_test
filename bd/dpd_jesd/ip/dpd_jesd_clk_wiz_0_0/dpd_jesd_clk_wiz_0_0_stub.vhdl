-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
-- Date        : Fri Nov 28 16:59:33 2025
-- Host        : BHZ running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub -rename_top dpd_jesd_clk_wiz_0_0 -prefix
--               dpd_jesd_clk_wiz_0_0_ dpd_jesd_clk_wiz_0_0_stub.vhdl
-- Design      : dpd_jesd_clk_wiz_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xczu9cg-ffvc900-2-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dpd_jesd_clk_wiz_0_0 is
  Port ( 
    clk_srst_out : out STD_LOGIC;
    clk_1x_out : out STD_LOGIC;
    clk_2x_out : out STD_LOGIC;
    clk_out4 : out STD_LOGIC;
    clk_out5 : out STD_LOGIC;
    reset : in STD_LOGIC;
    locked : out STD_LOGIC;
    clk_in1 : in STD_LOGIC
  );

end dpd_jesd_clk_wiz_0_0;

architecture stub of dpd_jesd_clk_wiz_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk_srst_out,clk_1x_out,clk_2x_out,clk_out4,clk_out5,reset,locked,clk_in1";
begin
end;
