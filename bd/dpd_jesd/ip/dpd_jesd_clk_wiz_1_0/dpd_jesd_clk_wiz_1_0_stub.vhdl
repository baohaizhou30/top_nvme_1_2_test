-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
-- Date        : Thu Aug 21 17:44:03 2025
-- Host        : BHZ running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub -rename_top dpd_jesd_clk_wiz_1_0 -prefix
--               dpd_jesd_clk_wiz_1_0_ dpd_jesd_clk_wiz_1_0_stub.vhdl
-- Design      : dpd_jesd_clk_wiz_1_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xczu9cg-ffvc900-2-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dpd_jesd_clk_wiz_1_0 is
  Port ( 
    clk_122M : out STD_LOGIC;
    clk_245M : out STD_LOGIC;
    clk_491M : out STD_LOGIC;
    clk_15M : out STD_LOGIC;
    reset : in STD_LOGIC;
    locked : out STD_LOGIC;
    clk_in1 : in STD_LOGIC
  );

end dpd_jesd_clk_wiz_1_0;

architecture stub of dpd_jesd_clk_wiz_1_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk_122M,clk_245M,clk_491M,clk_15M,reset,locked,clk_in1";
begin
end;
