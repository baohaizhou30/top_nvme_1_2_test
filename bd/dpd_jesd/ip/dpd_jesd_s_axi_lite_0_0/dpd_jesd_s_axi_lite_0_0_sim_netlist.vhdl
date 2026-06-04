-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
-- Date        : Fri Mar 27 10:36:46 2026
-- Host        : DESKTOP-I7GOOLL running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               E:/9026fpga/top_nvme/top/ordu_top.srcs/sources_1/bd/dpd_jesd/ip/dpd_jesd_s_axi_lite_0_0/dpd_jesd_s_axi_lite_0_0_sim_netlist.vhdl
-- Design      : dpd_jesd_s_axi_lite_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xczu9cg-ffvc900-2-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single is
  port (
    src_clk : in STD_LOGIC;
    src_in : in STD_LOGIC_VECTOR ( 6 downto 0 );
    dest_clk : in STD_LOGIC;
    dest_out : out STD_LOGIC_VECTOR ( 6 downto 0 )
  );
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single : entity is 4;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single : entity is 0;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single : entity is "xpm_cdc_array_single";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single : entity is 0;
  attribute SRC_INPUT_REG : integer;
  attribute SRC_INPUT_REG of dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single : entity is 0;
  attribute WIDTH : integer;
  attribute WIDTH of dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single : entity is 7;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single : entity is "ARRAY_SINGLE";
end dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single;

architecture STRUCTURE of dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single is
  signal async_path_bit : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal \syncstages_ff[0]\ : STD_LOGIC_VECTOR ( 6 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of \syncstages_ff[0]\ : signal is "true";
  attribute async_reg : string;
  attribute async_reg of \syncstages_ff[0]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[0]\ : signal is "ARRAY_SINGLE";
  signal \syncstages_ff[1]\ : STD_LOGIC_VECTOR ( 6 downto 0 );
  attribute RTL_KEEP of \syncstages_ff[1]\ : signal is "true";
  attribute async_reg of \syncstages_ff[1]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[1]\ : signal is "ARRAY_SINGLE";
  signal \syncstages_ff[2]\ : STD_LOGIC_VECTOR ( 6 downto 0 );
  attribute RTL_KEEP of \syncstages_ff[2]\ : signal is "true";
  attribute async_reg of \syncstages_ff[2]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[2]\ : signal is "ARRAY_SINGLE";
  signal \syncstages_ff[3]\ : STD_LOGIC_VECTOR ( 6 downto 0 );
  attribute RTL_KEEP of \syncstages_ff[3]\ : signal is "true";
  attribute async_reg of \syncstages_ff[3]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[3]\ : signal is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean : boolean;
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][0]\ : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of \syncstages_ff_reg[0][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][3]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][4]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][4]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][4]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][5]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][5]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][5]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][6]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][6]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][6]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][0]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][3]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][4]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][4]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][4]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][5]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][5]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][5]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][6]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][6]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][6]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][0]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][3]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][4]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][4]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][4]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][5]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][5]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][5]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][6]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][6]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][6]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][0]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][3]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][4]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][4]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][4]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][5]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][5]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][5]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][6]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][6]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][6]\ : label is "ARRAY_SINGLE";
begin
  async_path_bit(6 downto 0) <= src_in(6 downto 0);
  dest_out(6 downto 0) <= \syncstages_ff[3]\(6 downto 0);
\syncstages_ff_reg[0][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(0),
      Q => \syncstages_ff[0]\(0),
      R => '0'
    );
\syncstages_ff_reg[0][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(1),
      Q => \syncstages_ff[0]\(1),
      R => '0'
    );
\syncstages_ff_reg[0][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(2),
      Q => \syncstages_ff[0]\(2),
      R => '0'
    );
\syncstages_ff_reg[0][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(3),
      Q => \syncstages_ff[0]\(3),
      R => '0'
    );
\syncstages_ff_reg[0][4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(4),
      Q => \syncstages_ff[0]\(4),
      R => '0'
    );
\syncstages_ff_reg[0][5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(5),
      Q => \syncstages_ff[0]\(5),
      R => '0'
    );
\syncstages_ff_reg[0][6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(6),
      Q => \syncstages_ff[0]\(6),
      R => '0'
    );
\syncstages_ff_reg[1][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(0),
      Q => \syncstages_ff[1]\(0),
      R => '0'
    );
\syncstages_ff_reg[1][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(1),
      Q => \syncstages_ff[1]\(1),
      R => '0'
    );
\syncstages_ff_reg[1][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(2),
      Q => \syncstages_ff[1]\(2),
      R => '0'
    );
\syncstages_ff_reg[1][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(3),
      Q => \syncstages_ff[1]\(3),
      R => '0'
    );
\syncstages_ff_reg[1][4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(4),
      Q => \syncstages_ff[1]\(4),
      R => '0'
    );
\syncstages_ff_reg[1][5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(5),
      Q => \syncstages_ff[1]\(5),
      R => '0'
    );
\syncstages_ff_reg[1][6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(6),
      Q => \syncstages_ff[1]\(6),
      R => '0'
    );
\syncstages_ff_reg[2][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(0),
      Q => \syncstages_ff[2]\(0),
      R => '0'
    );
\syncstages_ff_reg[2][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(1),
      Q => \syncstages_ff[2]\(1),
      R => '0'
    );
\syncstages_ff_reg[2][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(2),
      Q => \syncstages_ff[2]\(2),
      R => '0'
    );
\syncstages_ff_reg[2][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(3),
      Q => \syncstages_ff[2]\(3),
      R => '0'
    );
\syncstages_ff_reg[2][4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(4),
      Q => \syncstages_ff[2]\(4),
      R => '0'
    );
\syncstages_ff_reg[2][5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(5),
      Q => \syncstages_ff[2]\(5),
      R => '0'
    );
\syncstages_ff_reg[2][6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(6),
      Q => \syncstages_ff[2]\(6),
      R => '0'
    );
\syncstages_ff_reg[3][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(0),
      Q => \syncstages_ff[3]\(0),
      R => '0'
    );
\syncstages_ff_reg[3][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(1),
      Q => \syncstages_ff[3]\(1),
      R => '0'
    );
\syncstages_ff_reg[3][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(2),
      Q => \syncstages_ff[3]\(2),
      R => '0'
    );
\syncstages_ff_reg[3][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(3),
      Q => \syncstages_ff[3]\(3),
      R => '0'
    );
\syncstages_ff_reg[3][4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(4),
      Q => \syncstages_ff[3]\(4),
      R => '0'
    );
\syncstages_ff_reg[3][5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(5),
      Q => \syncstages_ff[3]\(5),
      R => '0'
    );
\syncstages_ff_reg[3][6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(6),
      Q => \syncstages_ff[3]\(6),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized0\ is
  port (
    src_clk : in STD_LOGIC;
    src_in : in STD_LOGIC_VECTOR ( 15 downto 0 );
    dest_clk : in STD_LOGIC;
    dest_out : out STD_LOGIC_VECTOR ( 15 downto 0 )
  );
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized0\ : entity is 4;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized0\ : entity is 0;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized0\ : entity is "xpm_cdc_array_single";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized0\ : entity is 0;
  attribute SRC_INPUT_REG : integer;
  attribute SRC_INPUT_REG of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized0\ : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized0\ : entity is 0;
  attribute WIDTH : integer;
  attribute WIDTH of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized0\ : entity is 16;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized0\ : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized0\ : entity is "ARRAY_SINGLE";
end \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized0\;

architecture STRUCTURE of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized0\ is
  signal async_path_bit : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \syncstages_ff[0]\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of \syncstages_ff[0]\ : signal is "true";
  attribute async_reg : string;
  attribute async_reg of \syncstages_ff[0]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[0]\ : signal is "ARRAY_SINGLE";
  signal \syncstages_ff[1]\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  attribute RTL_KEEP of \syncstages_ff[1]\ : signal is "true";
  attribute async_reg of \syncstages_ff[1]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[1]\ : signal is "ARRAY_SINGLE";
  signal \syncstages_ff[2]\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  attribute RTL_KEEP of \syncstages_ff[2]\ : signal is "true";
  attribute async_reg of \syncstages_ff[2]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[2]\ : signal is "ARRAY_SINGLE";
  signal \syncstages_ff[3]\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  attribute RTL_KEEP of \syncstages_ff[3]\ : signal is "true";
  attribute async_reg of \syncstages_ff[3]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[3]\ : signal is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean : boolean;
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][0]\ : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of \syncstages_ff_reg[0][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][10]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][10]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][10]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][11]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][11]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][11]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][12]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][12]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][12]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][13]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][13]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][13]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][14]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][14]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][14]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][15]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][15]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][15]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][3]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][4]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][4]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][4]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][5]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][5]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][5]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][6]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][6]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][6]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][7]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][7]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][7]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][8]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][8]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][8]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][9]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][9]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][9]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][0]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][10]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][10]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][10]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][11]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][11]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][11]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][12]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][12]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][12]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][13]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][13]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][13]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][14]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][14]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][14]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][15]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][15]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][15]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][3]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][4]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][4]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][4]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][5]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][5]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][5]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][6]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][6]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][6]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][7]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][7]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][7]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][8]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][8]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][8]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][9]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][9]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][9]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][0]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][10]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][10]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][10]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][11]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][11]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][11]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][12]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][12]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][12]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][13]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][13]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][13]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][14]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][14]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][14]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][15]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][15]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][15]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][3]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][4]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][4]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][4]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][5]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][5]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][5]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][6]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][6]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][6]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][7]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][7]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][7]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][8]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][8]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][8]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][9]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][9]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][9]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][0]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][10]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][10]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][10]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][11]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][11]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][11]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][12]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][12]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][12]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][13]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][13]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][13]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][14]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][14]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][14]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][15]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][15]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][15]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][3]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][4]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][4]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][4]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][5]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][5]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][5]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][6]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][6]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][6]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][7]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][7]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][7]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][8]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][8]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][8]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][9]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][9]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][9]\ : label is "ARRAY_SINGLE";
begin
  async_path_bit(15 downto 0) <= src_in(15 downto 0);
  dest_out(15 downto 0) <= \syncstages_ff[3]\(15 downto 0);
\syncstages_ff_reg[0][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(0),
      Q => \syncstages_ff[0]\(0),
      R => '0'
    );
\syncstages_ff_reg[0][10]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(10),
      Q => \syncstages_ff[0]\(10),
      R => '0'
    );
\syncstages_ff_reg[0][11]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(11),
      Q => \syncstages_ff[0]\(11),
      R => '0'
    );
\syncstages_ff_reg[0][12]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(12),
      Q => \syncstages_ff[0]\(12),
      R => '0'
    );
\syncstages_ff_reg[0][13]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(13),
      Q => \syncstages_ff[0]\(13),
      R => '0'
    );
\syncstages_ff_reg[0][14]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(14),
      Q => \syncstages_ff[0]\(14),
      R => '0'
    );
\syncstages_ff_reg[0][15]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(15),
      Q => \syncstages_ff[0]\(15),
      R => '0'
    );
\syncstages_ff_reg[0][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(1),
      Q => \syncstages_ff[0]\(1),
      R => '0'
    );
\syncstages_ff_reg[0][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(2),
      Q => \syncstages_ff[0]\(2),
      R => '0'
    );
\syncstages_ff_reg[0][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(3),
      Q => \syncstages_ff[0]\(3),
      R => '0'
    );
\syncstages_ff_reg[0][4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(4),
      Q => \syncstages_ff[0]\(4),
      R => '0'
    );
\syncstages_ff_reg[0][5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(5),
      Q => \syncstages_ff[0]\(5),
      R => '0'
    );
\syncstages_ff_reg[0][6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(6),
      Q => \syncstages_ff[0]\(6),
      R => '0'
    );
\syncstages_ff_reg[0][7]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(7),
      Q => \syncstages_ff[0]\(7),
      R => '0'
    );
\syncstages_ff_reg[0][8]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(8),
      Q => \syncstages_ff[0]\(8),
      R => '0'
    );
\syncstages_ff_reg[0][9]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(9),
      Q => \syncstages_ff[0]\(9),
      R => '0'
    );
\syncstages_ff_reg[1][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(0),
      Q => \syncstages_ff[1]\(0),
      R => '0'
    );
\syncstages_ff_reg[1][10]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(10),
      Q => \syncstages_ff[1]\(10),
      R => '0'
    );
\syncstages_ff_reg[1][11]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(11),
      Q => \syncstages_ff[1]\(11),
      R => '0'
    );
\syncstages_ff_reg[1][12]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(12),
      Q => \syncstages_ff[1]\(12),
      R => '0'
    );
\syncstages_ff_reg[1][13]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(13),
      Q => \syncstages_ff[1]\(13),
      R => '0'
    );
\syncstages_ff_reg[1][14]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(14),
      Q => \syncstages_ff[1]\(14),
      R => '0'
    );
\syncstages_ff_reg[1][15]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(15),
      Q => \syncstages_ff[1]\(15),
      R => '0'
    );
\syncstages_ff_reg[1][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(1),
      Q => \syncstages_ff[1]\(1),
      R => '0'
    );
\syncstages_ff_reg[1][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(2),
      Q => \syncstages_ff[1]\(2),
      R => '0'
    );
\syncstages_ff_reg[1][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(3),
      Q => \syncstages_ff[1]\(3),
      R => '0'
    );
\syncstages_ff_reg[1][4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(4),
      Q => \syncstages_ff[1]\(4),
      R => '0'
    );
\syncstages_ff_reg[1][5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(5),
      Q => \syncstages_ff[1]\(5),
      R => '0'
    );
\syncstages_ff_reg[1][6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(6),
      Q => \syncstages_ff[1]\(6),
      R => '0'
    );
\syncstages_ff_reg[1][7]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(7),
      Q => \syncstages_ff[1]\(7),
      R => '0'
    );
\syncstages_ff_reg[1][8]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(8),
      Q => \syncstages_ff[1]\(8),
      R => '0'
    );
\syncstages_ff_reg[1][9]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(9),
      Q => \syncstages_ff[1]\(9),
      R => '0'
    );
\syncstages_ff_reg[2][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(0),
      Q => \syncstages_ff[2]\(0),
      R => '0'
    );
\syncstages_ff_reg[2][10]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(10),
      Q => \syncstages_ff[2]\(10),
      R => '0'
    );
\syncstages_ff_reg[2][11]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(11),
      Q => \syncstages_ff[2]\(11),
      R => '0'
    );
\syncstages_ff_reg[2][12]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(12),
      Q => \syncstages_ff[2]\(12),
      R => '0'
    );
\syncstages_ff_reg[2][13]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(13),
      Q => \syncstages_ff[2]\(13),
      R => '0'
    );
\syncstages_ff_reg[2][14]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(14),
      Q => \syncstages_ff[2]\(14),
      R => '0'
    );
\syncstages_ff_reg[2][15]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(15),
      Q => \syncstages_ff[2]\(15),
      R => '0'
    );
\syncstages_ff_reg[2][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(1),
      Q => \syncstages_ff[2]\(1),
      R => '0'
    );
\syncstages_ff_reg[2][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(2),
      Q => \syncstages_ff[2]\(2),
      R => '0'
    );
\syncstages_ff_reg[2][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(3),
      Q => \syncstages_ff[2]\(3),
      R => '0'
    );
\syncstages_ff_reg[2][4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(4),
      Q => \syncstages_ff[2]\(4),
      R => '0'
    );
\syncstages_ff_reg[2][5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(5),
      Q => \syncstages_ff[2]\(5),
      R => '0'
    );
\syncstages_ff_reg[2][6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(6),
      Q => \syncstages_ff[2]\(6),
      R => '0'
    );
\syncstages_ff_reg[2][7]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(7),
      Q => \syncstages_ff[2]\(7),
      R => '0'
    );
\syncstages_ff_reg[2][8]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(8),
      Q => \syncstages_ff[2]\(8),
      R => '0'
    );
\syncstages_ff_reg[2][9]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(9),
      Q => \syncstages_ff[2]\(9),
      R => '0'
    );
\syncstages_ff_reg[3][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(0),
      Q => \syncstages_ff[3]\(0),
      R => '0'
    );
\syncstages_ff_reg[3][10]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(10),
      Q => \syncstages_ff[3]\(10),
      R => '0'
    );
\syncstages_ff_reg[3][11]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(11),
      Q => \syncstages_ff[3]\(11),
      R => '0'
    );
\syncstages_ff_reg[3][12]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(12),
      Q => \syncstages_ff[3]\(12),
      R => '0'
    );
\syncstages_ff_reg[3][13]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(13),
      Q => \syncstages_ff[3]\(13),
      R => '0'
    );
\syncstages_ff_reg[3][14]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(14),
      Q => \syncstages_ff[3]\(14),
      R => '0'
    );
\syncstages_ff_reg[3][15]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(15),
      Q => \syncstages_ff[3]\(15),
      R => '0'
    );
\syncstages_ff_reg[3][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(1),
      Q => \syncstages_ff[3]\(1),
      R => '0'
    );
\syncstages_ff_reg[3][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(2),
      Q => \syncstages_ff[3]\(2),
      R => '0'
    );
\syncstages_ff_reg[3][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(3),
      Q => \syncstages_ff[3]\(3),
      R => '0'
    );
\syncstages_ff_reg[3][4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(4),
      Q => \syncstages_ff[3]\(4),
      R => '0'
    );
\syncstages_ff_reg[3][5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(5),
      Q => \syncstages_ff[3]\(5),
      R => '0'
    );
\syncstages_ff_reg[3][6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(6),
      Q => \syncstages_ff[3]\(6),
      R => '0'
    );
\syncstages_ff_reg[3][7]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(7),
      Q => \syncstages_ff[3]\(7),
      R => '0'
    );
\syncstages_ff_reg[3][8]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(8),
      Q => \syncstages_ff[3]\(8),
      R => '0'
    );
\syncstages_ff_reg[3][9]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(9),
      Q => \syncstages_ff[3]\(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1\ is
  port (
    src_clk : in STD_LOGIC;
    src_in : in STD_LOGIC_VECTOR ( 7 downto 0 );
    dest_clk : in STD_LOGIC;
    dest_out : out STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1\ : entity is 4;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1\ : entity is 0;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1\ : entity is "xpm_cdc_array_single";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1\ : entity is 0;
  attribute SRC_INPUT_REG : integer;
  attribute SRC_INPUT_REG of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1\ : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1\ : entity is 0;
  attribute WIDTH : integer;
  attribute WIDTH of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1\ : entity is 8;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1\ : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1\ : entity is "ARRAY_SINGLE";
end \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1\;

architecture STRUCTURE of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1\ is
  signal async_path_bit : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \syncstages_ff[0]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of \syncstages_ff[0]\ : signal is "true";
  attribute async_reg : string;
  attribute async_reg of \syncstages_ff[0]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[0]\ : signal is "ARRAY_SINGLE";
  signal \syncstages_ff[1]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute RTL_KEEP of \syncstages_ff[1]\ : signal is "true";
  attribute async_reg of \syncstages_ff[1]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[1]\ : signal is "ARRAY_SINGLE";
  signal \syncstages_ff[2]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute RTL_KEEP of \syncstages_ff[2]\ : signal is "true";
  attribute async_reg of \syncstages_ff[2]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[2]\ : signal is "ARRAY_SINGLE";
  signal \syncstages_ff[3]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute RTL_KEEP of \syncstages_ff[3]\ : signal is "true";
  attribute async_reg of \syncstages_ff[3]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[3]\ : signal is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean : boolean;
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][0]\ : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of \syncstages_ff_reg[0][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][3]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][4]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][4]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][4]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][5]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][5]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][5]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][6]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][6]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][6]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][7]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][7]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][7]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][0]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][3]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][4]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][4]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][4]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][5]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][5]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][5]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][6]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][6]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][6]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][7]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][7]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][7]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][0]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][3]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][4]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][4]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][4]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][5]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][5]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][5]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][6]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][6]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][6]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][7]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][7]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][7]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][0]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][3]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][4]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][4]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][4]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][5]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][5]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][5]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][6]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][6]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][6]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][7]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][7]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][7]\ : label is "ARRAY_SINGLE";
begin
  async_path_bit(7 downto 0) <= src_in(7 downto 0);
  dest_out(7 downto 0) <= \syncstages_ff[3]\(7 downto 0);
\syncstages_ff_reg[0][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(0),
      Q => \syncstages_ff[0]\(0),
      R => '0'
    );
\syncstages_ff_reg[0][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(1),
      Q => \syncstages_ff[0]\(1),
      R => '0'
    );
\syncstages_ff_reg[0][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(2),
      Q => \syncstages_ff[0]\(2),
      R => '0'
    );
\syncstages_ff_reg[0][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(3),
      Q => \syncstages_ff[0]\(3),
      R => '0'
    );
\syncstages_ff_reg[0][4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(4),
      Q => \syncstages_ff[0]\(4),
      R => '0'
    );
\syncstages_ff_reg[0][5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(5),
      Q => \syncstages_ff[0]\(5),
      R => '0'
    );
\syncstages_ff_reg[0][6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(6),
      Q => \syncstages_ff[0]\(6),
      R => '0'
    );
\syncstages_ff_reg[0][7]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(7),
      Q => \syncstages_ff[0]\(7),
      R => '0'
    );
\syncstages_ff_reg[1][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(0),
      Q => \syncstages_ff[1]\(0),
      R => '0'
    );
\syncstages_ff_reg[1][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(1),
      Q => \syncstages_ff[1]\(1),
      R => '0'
    );
\syncstages_ff_reg[1][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(2),
      Q => \syncstages_ff[1]\(2),
      R => '0'
    );
\syncstages_ff_reg[1][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(3),
      Q => \syncstages_ff[1]\(3),
      R => '0'
    );
\syncstages_ff_reg[1][4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(4),
      Q => \syncstages_ff[1]\(4),
      R => '0'
    );
\syncstages_ff_reg[1][5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(5),
      Q => \syncstages_ff[1]\(5),
      R => '0'
    );
\syncstages_ff_reg[1][6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(6),
      Q => \syncstages_ff[1]\(6),
      R => '0'
    );
\syncstages_ff_reg[1][7]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(7),
      Q => \syncstages_ff[1]\(7),
      R => '0'
    );
\syncstages_ff_reg[2][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(0),
      Q => \syncstages_ff[2]\(0),
      R => '0'
    );
\syncstages_ff_reg[2][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(1),
      Q => \syncstages_ff[2]\(1),
      R => '0'
    );
\syncstages_ff_reg[2][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(2),
      Q => \syncstages_ff[2]\(2),
      R => '0'
    );
\syncstages_ff_reg[2][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(3),
      Q => \syncstages_ff[2]\(3),
      R => '0'
    );
\syncstages_ff_reg[2][4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(4),
      Q => \syncstages_ff[2]\(4),
      R => '0'
    );
\syncstages_ff_reg[2][5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(5),
      Q => \syncstages_ff[2]\(5),
      R => '0'
    );
\syncstages_ff_reg[2][6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(6),
      Q => \syncstages_ff[2]\(6),
      R => '0'
    );
\syncstages_ff_reg[2][7]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(7),
      Q => \syncstages_ff[2]\(7),
      R => '0'
    );
\syncstages_ff_reg[3][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(0),
      Q => \syncstages_ff[3]\(0),
      R => '0'
    );
\syncstages_ff_reg[3][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(1),
      Q => \syncstages_ff[3]\(1),
      R => '0'
    );
\syncstages_ff_reg[3][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(2),
      Q => \syncstages_ff[3]\(2),
      R => '0'
    );
\syncstages_ff_reg[3][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(3),
      Q => \syncstages_ff[3]\(3),
      R => '0'
    );
\syncstages_ff_reg[3][4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(4),
      Q => \syncstages_ff[3]\(4),
      R => '0'
    );
\syncstages_ff_reg[3][5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(5),
      Q => \syncstages_ff[3]\(5),
      R => '0'
    );
\syncstages_ff_reg[3][6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(6),
      Q => \syncstages_ff[3]\(6),
      R => '0'
    );
\syncstages_ff_reg[3][7]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(7),
      Q => \syncstages_ff[3]\(7),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1__2\ is
  port (
    src_clk : in STD_LOGIC;
    src_in : in STD_LOGIC_VECTOR ( 7 downto 0 );
    dest_clk : in STD_LOGIC;
    dest_out : out STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1__2\ : entity is 4;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1__2\ : entity is 0;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1__2\ : entity is "xpm_cdc_array_single";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1__2\ : entity is 0;
  attribute SRC_INPUT_REG : integer;
  attribute SRC_INPUT_REG of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1__2\ : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1__2\ : entity is 0;
  attribute WIDTH : integer;
  attribute WIDTH of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1__2\ : entity is 8;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1__2\ : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1__2\ : entity is "ARRAY_SINGLE";
end \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1__2\;

architecture STRUCTURE of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1__2\ is
  signal async_path_bit : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \syncstages_ff[0]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of \syncstages_ff[0]\ : signal is "true";
  attribute async_reg : string;
  attribute async_reg of \syncstages_ff[0]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[0]\ : signal is "ARRAY_SINGLE";
  signal \syncstages_ff[1]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute RTL_KEEP of \syncstages_ff[1]\ : signal is "true";
  attribute async_reg of \syncstages_ff[1]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[1]\ : signal is "ARRAY_SINGLE";
  signal \syncstages_ff[2]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute RTL_KEEP of \syncstages_ff[2]\ : signal is "true";
  attribute async_reg of \syncstages_ff[2]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[2]\ : signal is "ARRAY_SINGLE";
  signal \syncstages_ff[3]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute RTL_KEEP of \syncstages_ff[3]\ : signal is "true";
  attribute async_reg of \syncstages_ff[3]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[3]\ : signal is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean : boolean;
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][0]\ : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of \syncstages_ff_reg[0][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][3]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][4]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][4]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][4]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][5]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][5]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][5]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][6]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][6]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][6]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][7]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][7]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][7]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][0]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][3]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][4]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][4]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][4]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][5]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][5]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][5]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][6]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][6]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][6]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][7]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][7]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][7]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][0]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][3]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][4]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][4]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][4]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][5]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][5]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][5]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][6]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][6]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][6]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][7]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][7]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][7]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][0]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][3]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][4]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][4]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][4]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][5]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][5]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][5]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][6]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][6]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][6]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][7]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][7]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][7]\ : label is "ARRAY_SINGLE";
begin
  async_path_bit(7 downto 0) <= src_in(7 downto 0);
  dest_out(7 downto 0) <= \syncstages_ff[3]\(7 downto 0);
\syncstages_ff_reg[0][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(0),
      Q => \syncstages_ff[0]\(0),
      R => '0'
    );
\syncstages_ff_reg[0][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(1),
      Q => \syncstages_ff[0]\(1),
      R => '0'
    );
\syncstages_ff_reg[0][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(2),
      Q => \syncstages_ff[0]\(2),
      R => '0'
    );
\syncstages_ff_reg[0][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(3),
      Q => \syncstages_ff[0]\(3),
      R => '0'
    );
\syncstages_ff_reg[0][4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(4),
      Q => \syncstages_ff[0]\(4),
      R => '0'
    );
\syncstages_ff_reg[0][5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(5),
      Q => \syncstages_ff[0]\(5),
      R => '0'
    );
\syncstages_ff_reg[0][6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(6),
      Q => \syncstages_ff[0]\(6),
      R => '0'
    );
\syncstages_ff_reg[0][7]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(7),
      Q => \syncstages_ff[0]\(7),
      R => '0'
    );
\syncstages_ff_reg[1][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(0),
      Q => \syncstages_ff[1]\(0),
      R => '0'
    );
\syncstages_ff_reg[1][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(1),
      Q => \syncstages_ff[1]\(1),
      R => '0'
    );
\syncstages_ff_reg[1][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(2),
      Q => \syncstages_ff[1]\(2),
      R => '0'
    );
\syncstages_ff_reg[1][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(3),
      Q => \syncstages_ff[1]\(3),
      R => '0'
    );
\syncstages_ff_reg[1][4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(4),
      Q => \syncstages_ff[1]\(4),
      R => '0'
    );
\syncstages_ff_reg[1][5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(5),
      Q => \syncstages_ff[1]\(5),
      R => '0'
    );
\syncstages_ff_reg[1][6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(6),
      Q => \syncstages_ff[1]\(6),
      R => '0'
    );
\syncstages_ff_reg[1][7]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(7),
      Q => \syncstages_ff[1]\(7),
      R => '0'
    );
\syncstages_ff_reg[2][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(0),
      Q => \syncstages_ff[2]\(0),
      R => '0'
    );
\syncstages_ff_reg[2][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(1),
      Q => \syncstages_ff[2]\(1),
      R => '0'
    );
\syncstages_ff_reg[2][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(2),
      Q => \syncstages_ff[2]\(2),
      R => '0'
    );
\syncstages_ff_reg[2][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(3),
      Q => \syncstages_ff[2]\(3),
      R => '0'
    );
\syncstages_ff_reg[2][4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(4),
      Q => \syncstages_ff[2]\(4),
      R => '0'
    );
\syncstages_ff_reg[2][5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(5),
      Q => \syncstages_ff[2]\(5),
      R => '0'
    );
\syncstages_ff_reg[2][6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(6),
      Q => \syncstages_ff[2]\(6),
      R => '0'
    );
\syncstages_ff_reg[2][7]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(7),
      Q => \syncstages_ff[2]\(7),
      R => '0'
    );
\syncstages_ff_reg[3][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(0),
      Q => \syncstages_ff[3]\(0),
      R => '0'
    );
\syncstages_ff_reg[3][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(1),
      Q => \syncstages_ff[3]\(1),
      R => '0'
    );
\syncstages_ff_reg[3][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(2),
      Q => \syncstages_ff[3]\(2),
      R => '0'
    );
\syncstages_ff_reg[3][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(3),
      Q => \syncstages_ff[3]\(3),
      R => '0'
    );
\syncstages_ff_reg[3][4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(4),
      Q => \syncstages_ff[3]\(4),
      R => '0'
    );
\syncstages_ff_reg[3][5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(5),
      Q => \syncstages_ff[3]\(5),
      R => '0'
    );
\syncstages_ff_reg[3][6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(6),
      Q => \syncstages_ff[3]\(6),
      R => '0'
    );
\syncstages_ff_reg[3][7]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(7),
      Q => \syncstages_ff[3]\(7),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized2\ is
  port (
    src_clk : in STD_LOGIC;
    src_in : in STD_LOGIC_VECTOR ( 3 downto 0 );
    dest_clk : in STD_LOGIC;
    dest_out : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized2\ : entity is 4;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized2\ : entity is 0;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized2\ : entity is "xpm_cdc_array_single";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized2\ : entity is 0;
  attribute SRC_INPUT_REG : integer;
  attribute SRC_INPUT_REG of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized2\ : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized2\ : entity is 0;
  attribute WIDTH : integer;
  attribute WIDTH of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized2\ : entity is 4;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized2\ : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized2\ : entity is "ARRAY_SINGLE";
end \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized2\;

architecture STRUCTURE of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized2\ is
  signal async_path_bit : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \syncstages_ff[0]\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of \syncstages_ff[0]\ : signal is "true";
  attribute async_reg : string;
  attribute async_reg of \syncstages_ff[0]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[0]\ : signal is "ARRAY_SINGLE";
  signal \syncstages_ff[1]\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute RTL_KEEP of \syncstages_ff[1]\ : signal is "true";
  attribute async_reg of \syncstages_ff[1]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[1]\ : signal is "ARRAY_SINGLE";
  signal \syncstages_ff[2]\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute RTL_KEEP of \syncstages_ff[2]\ : signal is "true";
  attribute async_reg of \syncstages_ff[2]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[2]\ : signal is "ARRAY_SINGLE";
  signal \syncstages_ff[3]\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute RTL_KEEP of \syncstages_ff[3]\ : signal is "true";
  attribute async_reg of \syncstages_ff[3]\ : signal is "true";
  attribute xpm_cdc of \syncstages_ff[3]\ : signal is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean : boolean;
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][0]\ : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of \syncstages_ff_reg[0][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[0][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0][3]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][0]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1][3]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][0]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2][3]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][0]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][0]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][1]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][2]\ : label is "ARRAY_SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3][3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3][3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3][3]\ : label is "ARRAY_SINGLE";
begin
  async_path_bit(3 downto 0) <= src_in(3 downto 0);
  dest_out(3 downto 0) <= \syncstages_ff[3]\(3 downto 0);
\syncstages_ff_reg[0][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(0),
      Q => \syncstages_ff[0]\(0),
      R => '0'
    );
\syncstages_ff_reg[0][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(1),
      Q => \syncstages_ff[0]\(1),
      R => '0'
    );
\syncstages_ff_reg[0][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(2),
      Q => \syncstages_ff[0]\(2),
      R => '0'
    );
\syncstages_ff_reg[0][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => async_path_bit(3),
      Q => \syncstages_ff[0]\(3),
      R => '0'
    );
\syncstages_ff_reg[1][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(0),
      Q => \syncstages_ff[1]\(0),
      R => '0'
    );
\syncstages_ff_reg[1][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(1),
      Q => \syncstages_ff[1]\(1),
      R => '0'
    );
\syncstages_ff_reg[1][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(2),
      Q => \syncstages_ff[1]\(2),
      R => '0'
    );
\syncstages_ff_reg[1][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[0]\(3),
      Q => \syncstages_ff[1]\(3),
      R => '0'
    );
\syncstages_ff_reg[2][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(0),
      Q => \syncstages_ff[2]\(0),
      R => '0'
    );
\syncstages_ff_reg[2][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(1),
      Q => \syncstages_ff[2]\(1),
      R => '0'
    );
\syncstages_ff_reg[2][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(2),
      Q => \syncstages_ff[2]\(2),
      R => '0'
    );
\syncstages_ff_reg[2][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[1]\(3),
      Q => \syncstages_ff[2]\(3),
      R => '0'
    );
\syncstages_ff_reg[3][0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(0),
      Q => \syncstages_ff[3]\(0),
      R => '0'
    );
\syncstages_ff_reg[3][1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(1),
      Q => \syncstages_ff[3]\(1),
      R => '0'
    );
\syncstages_ff_reg[3][2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(2),
      Q => \syncstages_ff[3]\(2),
      R => '0'
    );
\syncstages_ff_reg[3][3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => \syncstages_ff[2]\(3),
      Q => \syncstages_ff[3]\(3),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst is
  port (
    src_arst : in STD_LOGIC;
    dest_clk : in STD_LOGIC;
    dest_arst : out STD_LOGIC
  );
  attribute DEF_VAL : string;
  attribute DEF_VAL of dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst : entity is "1'b1";
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst : entity is 8;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst : entity is 0;
  attribute INV_DEF_VAL : string;
  attribute INV_DEF_VAL of dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst : entity is "1'b0";
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst : entity is "xpm_cdc_async_rst";
  attribute RST_ACTIVE_HIGH : integer;
  attribute RST_ACTIVE_HIGH of dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst : entity is 0;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst : entity is "ASYNC_RST";
end dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst;

architecture STRUCTURE of dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst is
  signal arststages_ff : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of arststages_ff : signal is "true";
  attribute async_reg : string;
  attribute async_reg of arststages_ff : signal is "true";
  attribute xpm_cdc of arststages_ff : signal is "ASYNC_RST";
  signal reset_pol : STD_LOGIC;
  attribute ASYNC_REG_boolean : boolean;
  attribute ASYNC_REG_boolean of \arststages_ff_reg[0]\ : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of \arststages_ff_reg[0]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[0]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[1]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[1]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[1]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[2]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[2]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[2]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[3]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[3]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[3]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[4]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[4]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[4]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[5]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[5]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[5]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[6]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[6]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[6]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[7]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[7]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[7]\ : label is "ASYNC_RST";
begin
  dest_arst <= arststages_ff(7);
\arststages_ff[7]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => src_arst,
      O => reset_pol
    );
\arststages_ff_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => '1',
      Q => arststages_ff(0)
    );
\arststages_ff_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(0),
      Q => arststages_ff(1)
    );
\arststages_ff_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(1),
      Q => arststages_ff(2)
    );
\arststages_ff_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(2),
      Q => arststages_ff(3)
    );
\arststages_ff_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(3),
      Q => arststages_ff(4)
    );
\arststages_ff_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(4),
      Q => arststages_ff(5)
    );
\arststages_ff_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(5),
      Q => arststages_ff(6)
    );
\arststages_ff_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(6),
      Q => arststages_ff(7)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__1\ is
  port (
    src_arst : in STD_LOGIC;
    dest_clk : in STD_LOGIC;
    dest_arst : out STD_LOGIC
  );
  attribute DEF_VAL : string;
  attribute DEF_VAL of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__1\ : entity is "1'b1";
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__1\ : entity is 8;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__1\ : entity is 0;
  attribute INV_DEF_VAL : string;
  attribute INV_DEF_VAL of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__1\ : entity is "1'b0";
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__1\ : entity is "xpm_cdc_async_rst";
  attribute RST_ACTIVE_HIGH : integer;
  attribute RST_ACTIVE_HIGH of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__1\ : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__1\ : entity is 0;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__1\ : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__1\ : entity is "ASYNC_RST";
end \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__1\;

architecture STRUCTURE of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__1\ is
  signal arststages_ff : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of arststages_ff : signal is "true";
  attribute async_reg : string;
  attribute async_reg of arststages_ff : signal is "true";
  attribute xpm_cdc of arststages_ff : signal is "ASYNC_RST";
  signal reset_pol : STD_LOGIC;
  attribute ASYNC_REG_boolean : boolean;
  attribute ASYNC_REG_boolean of \arststages_ff_reg[0]\ : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of \arststages_ff_reg[0]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[0]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[1]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[1]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[1]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[2]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[2]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[2]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[3]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[3]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[3]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[4]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[4]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[4]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[5]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[5]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[5]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[6]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[6]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[6]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[7]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[7]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[7]\ : label is "ASYNC_RST";
begin
  dest_arst <= arststages_ff(7);
\arststages_ff[7]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => src_arst,
      O => reset_pol
    );
\arststages_ff_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => '1',
      Q => arststages_ff(0)
    );
\arststages_ff_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(0),
      Q => arststages_ff(1)
    );
\arststages_ff_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(1),
      Q => arststages_ff(2)
    );
\arststages_ff_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(2),
      Q => arststages_ff(3)
    );
\arststages_ff_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(3),
      Q => arststages_ff(4)
    );
\arststages_ff_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(4),
      Q => arststages_ff(5)
    );
\arststages_ff_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(5),
      Q => arststages_ff(6)
    );
\arststages_ff_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(6),
      Q => arststages_ff(7)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__2\ is
  port (
    src_arst : in STD_LOGIC;
    dest_clk : in STD_LOGIC;
    dest_arst : out STD_LOGIC
  );
  attribute DEF_VAL : string;
  attribute DEF_VAL of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__2\ : entity is "1'b1";
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__2\ : entity is 8;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__2\ : entity is 0;
  attribute INV_DEF_VAL : string;
  attribute INV_DEF_VAL of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__2\ : entity is "1'b0";
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__2\ : entity is "xpm_cdc_async_rst";
  attribute RST_ACTIVE_HIGH : integer;
  attribute RST_ACTIVE_HIGH of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__2\ : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__2\ : entity is 0;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__2\ : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__2\ : entity is "ASYNC_RST";
end \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__2\;

architecture STRUCTURE of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__2\ is
  signal arststages_ff : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of arststages_ff : signal is "true";
  attribute async_reg : string;
  attribute async_reg of arststages_ff : signal is "true";
  attribute xpm_cdc of arststages_ff : signal is "ASYNC_RST";
  signal reset_pol : STD_LOGIC;
  attribute ASYNC_REG_boolean : boolean;
  attribute ASYNC_REG_boolean of \arststages_ff_reg[0]\ : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of \arststages_ff_reg[0]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[0]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[1]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[1]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[1]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[2]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[2]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[2]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[3]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[3]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[3]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[4]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[4]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[4]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[5]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[5]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[5]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[6]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[6]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[6]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[7]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[7]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[7]\ : label is "ASYNC_RST";
begin
  dest_arst <= arststages_ff(7);
\arststages_ff[7]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => src_arst,
      O => reset_pol
    );
\arststages_ff_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => '1',
      Q => arststages_ff(0)
    );
\arststages_ff_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(0),
      Q => arststages_ff(1)
    );
\arststages_ff_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(1),
      Q => arststages_ff(2)
    );
\arststages_ff_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(2),
      Q => arststages_ff(3)
    );
\arststages_ff_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(3),
      Q => arststages_ff(4)
    );
\arststages_ff_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(4),
      Q => arststages_ff(5)
    );
\arststages_ff_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(5),
      Q => arststages_ff(6)
    );
\arststages_ff_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(6),
      Q => arststages_ff(7)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__3\ is
  port (
    src_arst : in STD_LOGIC;
    dest_clk : in STD_LOGIC;
    dest_arst : out STD_LOGIC
  );
  attribute DEF_VAL : string;
  attribute DEF_VAL of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__3\ : entity is "1'b1";
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__3\ : entity is 8;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__3\ : entity is 0;
  attribute INV_DEF_VAL : string;
  attribute INV_DEF_VAL of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__3\ : entity is "1'b0";
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__3\ : entity is "xpm_cdc_async_rst";
  attribute RST_ACTIVE_HIGH : integer;
  attribute RST_ACTIVE_HIGH of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__3\ : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__3\ : entity is 0;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__3\ : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__3\ : entity is "ASYNC_RST";
end \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__3\;

architecture STRUCTURE of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__3\ is
  signal arststages_ff : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of arststages_ff : signal is "true";
  attribute async_reg : string;
  attribute async_reg of arststages_ff : signal is "true";
  attribute xpm_cdc of arststages_ff : signal is "ASYNC_RST";
  signal reset_pol : STD_LOGIC;
  attribute ASYNC_REG_boolean : boolean;
  attribute ASYNC_REG_boolean of \arststages_ff_reg[0]\ : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of \arststages_ff_reg[0]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[0]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[1]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[1]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[1]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[2]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[2]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[2]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[3]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[3]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[3]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[4]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[4]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[4]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[5]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[5]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[5]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[6]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[6]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[6]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[7]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[7]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[7]\ : label is "ASYNC_RST";
begin
  dest_arst <= arststages_ff(7);
\arststages_ff[7]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => src_arst,
      O => reset_pol
    );
\arststages_ff_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => '1',
      Q => arststages_ff(0)
    );
\arststages_ff_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(0),
      Q => arststages_ff(1)
    );
\arststages_ff_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(1),
      Q => arststages_ff(2)
    );
\arststages_ff_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(2),
      Q => arststages_ff(3)
    );
\arststages_ff_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(3),
      Q => arststages_ff(4)
    );
\arststages_ff_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(4),
      Q => arststages_ff(5)
    );
\arststages_ff_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(5),
      Q => arststages_ff(6)
    );
\arststages_ff_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(6),
      Q => arststages_ff(7)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__4\ is
  port (
    src_arst : in STD_LOGIC;
    dest_clk : in STD_LOGIC;
    dest_arst : out STD_LOGIC
  );
  attribute DEF_VAL : string;
  attribute DEF_VAL of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__4\ : entity is "1'b1";
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__4\ : entity is 8;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__4\ : entity is 0;
  attribute INV_DEF_VAL : string;
  attribute INV_DEF_VAL of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__4\ : entity is "1'b0";
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__4\ : entity is "xpm_cdc_async_rst";
  attribute RST_ACTIVE_HIGH : integer;
  attribute RST_ACTIVE_HIGH of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__4\ : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__4\ : entity is 0;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__4\ : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__4\ : entity is "ASYNC_RST";
end \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__4\;

architecture STRUCTURE of \dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__4\ is
  signal arststages_ff : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of arststages_ff : signal is "true";
  attribute async_reg : string;
  attribute async_reg of arststages_ff : signal is "true";
  attribute xpm_cdc of arststages_ff : signal is "ASYNC_RST";
  signal reset_pol : STD_LOGIC;
  attribute ASYNC_REG_boolean : boolean;
  attribute ASYNC_REG_boolean of \arststages_ff_reg[0]\ : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of \arststages_ff_reg[0]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[0]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[1]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[1]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[1]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[2]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[2]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[2]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[3]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[3]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[3]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[4]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[4]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[4]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[5]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[5]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[5]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[6]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[6]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[6]\ : label is "ASYNC_RST";
  attribute ASYNC_REG_boolean of \arststages_ff_reg[7]\ : label is std.standard.true;
  attribute KEEP of \arststages_ff_reg[7]\ : label is "true";
  attribute XPM_CDC of \arststages_ff_reg[7]\ : label is "ASYNC_RST";
begin
  dest_arst <= arststages_ff(7);
\arststages_ff[7]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => src_arst,
      O => reset_pol
    );
\arststages_ff_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => '1',
      Q => arststages_ff(0)
    );
\arststages_ff_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(0),
      Q => arststages_ff(1)
    );
\arststages_ff_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(1),
      Q => arststages_ff(2)
    );
\arststages_ff_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(2),
      Q => arststages_ff(3)
    );
\arststages_ff_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(3),
      Q => arststages_ff(4)
    );
\arststages_ff_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(4),
      Q => arststages_ff(5)
    );
\arststages_ff_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(5),
      Q => arststages_ff(6)
    );
\arststages_ff_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => dest_clk,
      CE => '1',
      CLR => reset_pol,
      D => arststages_ff(6),
      Q => arststages_ff(7)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_s_axi_lite_0_0_xpm_cdc_single is
  port (
    src_clk : in STD_LOGIC;
    src_in : in STD_LOGIC;
    dest_clk : in STD_LOGIC;
    dest_out : out STD_LOGIC
  );
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of dpd_jesd_s_axi_lite_0_0_xpm_cdc_single : entity is 4;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of dpd_jesd_s_axi_lite_0_0_xpm_cdc_single : entity is 0;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of dpd_jesd_s_axi_lite_0_0_xpm_cdc_single : entity is "xpm_cdc_single";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of dpd_jesd_s_axi_lite_0_0_xpm_cdc_single : entity is 0;
  attribute SRC_INPUT_REG : integer;
  attribute SRC_INPUT_REG of dpd_jesd_s_axi_lite_0_0_xpm_cdc_single : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of dpd_jesd_s_axi_lite_0_0_xpm_cdc_single : entity is 0;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of dpd_jesd_s_axi_lite_0_0_xpm_cdc_single : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of dpd_jesd_s_axi_lite_0_0_xpm_cdc_single : entity is "SINGLE";
end dpd_jesd_s_axi_lite_0_0_xpm_cdc_single;

architecture STRUCTURE of dpd_jesd_s_axi_lite_0_0_xpm_cdc_single is
  signal syncstages_ff : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of syncstages_ff : signal is "true";
  attribute async_reg : string;
  attribute async_reg of syncstages_ff : signal is "true";
  attribute xpm_cdc of syncstages_ff : signal is "SINGLE";
  attribute ASYNC_REG_boolean : boolean;
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[0]\ : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of \syncstages_ff_reg[0]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[0]\ : label is "SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[1]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[1]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[1]\ : label is "SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[2]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[2]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[2]\ : label is "SINGLE";
  attribute ASYNC_REG_boolean of \syncstages_ff_reg[3]\ : label is std.standard.true;
  attribute KEEP of \syncstages_ff_reg[3]\ : label is "true";
  attribute XPM_CDC of \syncstages_ff_reg[3]\ : label is "SINGLE";
begin
  dest_out <= syncstages_ff(3);
\syncstages_ff_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => src_in,
      Q => syncstages_ff(0),
      R => '0'
    );
\syncstages_ff_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => syncstages_ff(0),
      Q => syncstages_ff(1),
      R => '0'
    );
\syncstages_ff_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => syncstages_ff(1),
      Q => syncstages_ff(2),
      R => '0'
    );
\syncstages_ff_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => syncstages_ff(2),
      Q => syncstages_ff(3),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_s_axi_lite_0_0_s_axi_lite is
  port (
    s_axi_ctrl_rvalid_reg_0 : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    src_in : out STD_LOGIC_VECTOR ( 4 downto 0 );
    recv_en : out STD_LOGIC;
    srx_cfg_vld : out STD_LOGIC_VECTOR ( 15 downto 0 );
    srx_cfg_user : out STD_LOGIC_VECTOR ( 7 downto 0 );
    test_valid : out STD_LOGIC_VECTOR ( 3 downto 0 );
    chan_num : out STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_ctrl_awready : out STD_LOGIC;
    led_test : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_ctrl_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    wr_rd_data : out STD_LOGIC_VECTOR ( 42 downto 0 );
    s_axi_ctrl_wready_reg_0 : out STD_LOGIC;
    s_axi_ctrl_bvalid : out STD_LOGIC;
    wr_rd_vld : out STD_LOGIC;
    s_axi_ctrl_rready : in STD_LOGIC;
    s_axi_ctrl_arvalid : in STD_LOGIC;
    s_axi_ctrl_araddr : in STD_LOGIC_VECTOR ( 9 downto 0 );
    s_axi_ctrl_aclk : in STD_LOGIC;
    pre_clk : in STD_LOGIC;
    s_axi_ctrl_aresetn : in STD_LOGIC;
    s_axi_ctrl_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_ctrl_wvalid : in STD_LOGIC;
    rd_vld : in STD_LOGIC;
    s_axi_ctrl_awvalid : in STD_LOGIC;
    s_axi_ctrl_awaddr : in STD_LOGIC_VECTOR ( 9 downto 0 );
    rd_data : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_ctrl_bready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of dpd_jesd_s_axi_lite_0_0_s_axi_lite : entity is "s_axi_lite";
end dpd_jesd_s_axi_lite_0_0_s_axi_lite;

architecture STRUCTURE of dpd_jesd_s_axi_lite_0_0_s_axi_lite is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal cpg_rstn : STD_LOGIC;
  signal \cur_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \cur_state[2]_i_2_n_0\ : STD_LOGIC;
  signal \cur_state_reg_n_0_[1]\ : STD_LOGIC;
  signal dpd_rstn : STD_LOGIC;
  signal jesd_tx_rstn : STD_LOGIC;
  signal led_reg : STD_LOGIC_VECTOR ( 31 downto 2 );
  signal \led_reg[1]_i_2_n_0\ : STD_LOGIC;
  signal led_reg_1 : STD_LOGIC;
  signal \^led_test\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal mm_addr : STD_LOGIC_VECTOR ( 5 downto 2 );
  signal \mm_addr[11]_i_1_n_0\ : STD_LOGIC;
  signal \mm_addr_reg_n_0_[10]\ : STD_LOGIC;
  signal \mm_addr_reg_n_0_[11]\ : STD_LOGIC;
  signal \mm_addr_reg_n_0_[6]\ : STD_LOGIC;
  signal \mm_addr_reg_n_0_[7]\ : STD_LOGIC;
  signal \mm_addr_reg_n_0_[8]\ : STD_LOGIC;
  signal \mm_addr_reg_n_0_[9]\ : STD_LOGIC;
  signal mm_rd_data : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \mm_rd_data[0]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[10]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[11]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[12]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[13]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[14]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[15]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[16]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[17]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[18]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[19]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[1]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[20]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[21]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[22]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[23]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[24]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[25]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[26]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[27]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[28]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[29]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[2]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[30]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[31]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[3]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[4]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[5]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[6]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[7]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[8]_i_1_n_0\ : STD_LOGIC;
  signal \mm_rd_data[9]_i_1_n_0\ : STD_LOGIC;
  signal mm_wr_data : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal mm_wr_en : STD_LOGIC;
  signal mm_wr_rd_en : STD_LOGIC;
  signal mm_wr_rd_en0 : STD_LOGIC;
  signal next_state : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal orx_recv_en : STD_LOGIC;
  signal \orx_recv_en[0]_i_1_n_0\ : STD_LOGIC;
  signal \orx_recv_en[0]_i_2_n_0\ : STD_LOGIC;
  signal orx_srx_user : STD_LOGIC;
  signal \orx_srx_user_reg_n_0_[0]\ : STD_LOGIC;
  signal \orx_srx_user_reg_n_0_[1]\ : STD_LOGIC;
  signal \orx_srx_user_reg_n_0_[2]\ : STD_LOGIC;
  signal \orx_srx_user_reg_n_0_[3]\ : STD_LOGIC;
  signal \orx_srx_user_reg_n_0_[4]\ : STD_LOGIC;
  signal \orx_srx_user_reg_n_0_[5]\ : STD_LOGIC;
  signal \orx_srx_user_reg_n_0_[6]\ : STD_LOGIC;
  signal \orx_srx_user_reg_n_0_[7]\ : STD_LOGIC;
  signal orx_srx_vld : STD_LOGIC;
  signal \orx_srx_vld_reg_n_0_[0]\ : STD_LOGIC;
  signal \orx_srx_vld_reg_n_0_[10]\ : STD_LOGIC;
  signal \orx_srx_vld_reg_n_0_[11]\ : STD_LOGIC;
  signal \orx_srx_vld_reg_n_0_[12]\ : STD_LOGIC;
  signal \orx_srx_vld_reg_n_0_[13]\ : STD_LOGIC;
  signal \orx_srx_vld_reg_n_0_[14]\ : STD_LOGIC;
  signal \orx_srx_vld_reg_n_0_[15]\ : STD_LOGIC;
  signal \orx_srx_vld_reg_n_0_[1]\ : STD_LOGIC;
  signal \orx_srx_vld_reg_n_0_[2]\ : STD_LOGIC;
  signal \orx_srx_vld_reg_n_0_[3]\ : STD_LOGIC;
  signal \orx_srx_vld_reg_n_0_[4]\ : STD_LOGIC;
  signal \orx_srx_vld_reg_n_0_[5]\ : STD_LOGIC;
  signal \orx_srx_vld_reg_n_0_[6]\ : STD_LOGIC;
  signal \orx_srx_vld_reg_n_0_[7]\ : STD_LOGIC;
  signal \orx_srx_vld_reg_n_0_[8]\ : STD_LOGIC;
  signal \orx_srx_vld_reg_n_0_[9]\ : STD_LOGIC;
  signal p_0_in2_in : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 11 downto 2 );
  signal p_1_in_0 : STD_LOGIC;
  signal rst_post_reg : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal rst_reg : STD_LOGIC_VECTOR ( 3 to 3 );
  signal rst_reg_2 : STD_LOGIC;
  signal \rst_reg_reg_n_0_[0]\ : STD_LOGIC;
  signal \^s_axi_ctrl_bvalid\ : STD_LOGIC;
  signal s_axi_ctrl_bvalid_i_1_n_0 : STD_LOGIC;
  signal s_axi_ctrl_rdata0 : STD_LOGIC;
  signal s_axi_ctrl_rvalid_i_1_n_0 : STD_LOGIC;
  signal \^s_axi_ctrl_rvalid_reg_0\ : STD_LOGIC;
  signal s_axi_ctrl_wready0 : STD_LOGIC;
  signal s_axi_ctrl_wready_i_2_n_0 : STD_LOGIC;
  signal \^s_axi_ctrl_wready_reg_0\ : STD_LOGIC;
  signal \^src_in\ : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal test_chan_en : STD_LOGIC;
  signal \test_chan_en_reg_n_0_[0]\ : STD_LOGIC;
  signal \test_chan_en_reg_n_0_[1]\ : STD_LOGIC;
  signal \test_chan_en_reg_n_0_[2]\ : STD_LOGIC;
  signal \test_chan_en_reg_n_0_[3]\ : STD_LOGIC;
  signal \test_chan_en_reg_n_0_[4]\ : STD_LOGIC;
  signal \test_chan_en_reg_n_0_[5]\ : STD_LOGIC;
  signal \test_chan_en_reg_n_0_[6]\ : STD_LOGIC;
  signal \test_chan_en_reg_n_0_[7]\ : STD_LOGIC;
  signal test_mode_en : STD_LOGIC;
  signal \test_mode_en_reg_n_0_[0]\ : STD_LOGIC;
  signal \test_mode_en_reg_n_0_[1]\ : STD_LOGIC;
  signal \test_mode_en_reg_n_0_[2]\ : STD_LOGIC;
  signal \test_mode_en_reg_n_0_[3]\ : STD_LOGIC;
  signal tmp_data_sel : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \tmp_data_sel[0]_i_2_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[0]_i_3_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[10]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[11]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[12]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[13]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[14]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[15]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[16]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[17]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[18]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[19]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[1]_i_2_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[1]_i_3_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[20]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[21]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[22]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[23]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[24]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[25]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[26]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[27]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[28]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[29]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[2]_i_2_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[2]_i_3_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[30]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[31]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[31]_i_2_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[31]_i_3_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[3]_i_2_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[3]_i_3_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[4]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[4]_i_2_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[5]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[5]_i_2_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[6]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[6]_i_2_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[7]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[7]_i_2_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[8]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel[9]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel_reg[1]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel_reg[2]_i_1_n_0\ : STD_LOGIC;
  signal \tmp_data_sel_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal wr_rd_bit : STD_LOGIC;
  signal wr_rd_bit_i_1_n_0 : STD_LOGIC;
  signal wr_rd_vld_i_1_n_0 : STD_LOGIC;
  attribute DEF_VAL : string;
  attribute DEF_VAL of async_rx_jesd : label is "1'b1";
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of async_rx_jesd : label is 8;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of async_rx_jesd : label is 0;
  attribute INV_DEF_VAL : string;
  attribute INV_DEF_VAL of async_rx_jesd : label is "1'b0";
  attribute RST_ACTIVE_HIGH : integer;
  attribute RST_ACTIVE_HIGH of async_rx_jesd : label is 0;
  attribute VERSION : integer;
  attribute VERSION of async_rx_jesd : label is 0;
  attribute XPM_CDC : string;
  attribute XPM_CDC of async_rx_jesd : label is "ASYNC_RST";
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of async_rx_jesd : label is "TRUE";
  attribute DEF_VAL of async_tx_jesd : label is "1'b1";
  attribute DEST_SYNC_FF of async_tx_jesd : label is 8;
  attribute INIT_SYNC_FF of async_tx_jesd : label is 0;
  attribute INV_DEF_VAL of async_tx_jesd : label is "1'b0";
  attribute RST_ACTIVE_HIGH of async_tx_jesd : label is 0;
  attribute VERSION of async_tx_jesd : label is 0;
  attribute XPM_CDC of async_tx_jesd : label is "ASYNC_RST";
  attribute XPM_MODULE of async_tx_jesd : label is "TRUE";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \cur_state[2]_i_2\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \led_reg[1]_i_2\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \mm_addr[10]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \mm_addr[11]_i_2\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \mm_addr[2]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \mm_addr[3]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \mm_addr[4]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \mm_addr[5]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \mm_addr[6]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \mm_addr[7]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \mm_addr[8]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \mm_addr[9]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \mm_rd_data[0]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \mm_rd_data[10]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \mm_rd_data[11]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \mm_rd_data[12]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \mm_rd_data[13]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \mm_rd_data[14]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \mm_rd_data[15]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \mm_rd_data[16]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \mm_rd_data[17]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \mm_rd_data[18]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \mm_rd_data[19]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \mm_rd_data[1]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \mm_rd_data[20]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \mm_rd_data[21]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \mm_rd_data[22]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \mm_rd_data[23]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \mm_rd_data[24]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \mm_rd_data[25]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \mm_rd_data[26]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \mm_rd_data[27]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \mm_rd_data[28]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \mm_rd_data[29]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \mm_rd_data[2]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \mm_rd_data[30]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \mm_rd_data[31]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \mm_rd_data[3]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \mm_rd_data[4]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \mm_rd_data[5]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \mm_rd_data[6]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \mm_rd_data[7]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \mm_rd_data[8]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \mm_rd_data[9]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of s_axi_ctrl_rvalid_i_1 : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \tmp_data_sel[16]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \tmp_data_sel[17]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \tmp_data_sel[18]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \tmp_data_sel[20]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \tmp_data_sel[21]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \tmp_data_sel[22]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \tmp_data_sel[23]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \tmp_data_sel[24]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \tmp_data_sel[25]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \tmp_data_sel[26]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \tmp_data_sel[27]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \tmp_data_sel[29]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \tmp_data_sel[30]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \tmp_data_sel[31]_i_3\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of wr_rd_vld_i_1 : label is "soft_lutpair11";
  attribute DEST_SYNC_FF of xpm_array_chan_sel : label is 4;
  attribute INIT_SYNC_FF of xpm_array_chan_sel : label is 0;
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of xpm_array_chan_sel : label is 0;
  attribute SRC_INPUT_REG : integer;
  attribute SRC_INPUT_REG of xpm_array_chan_sel : label is 0;
  attribute VERSION of xpm_array_chan_sel : label is 0;
  attribute WIDTH : integer;
  attribute WIDTH of xpm_array_chan_sel : label is 8;
  attribute XPM_CDC of xpm_array_chan_sel : label is "ARRAY_SINGLE";
  attribute XPM_MODULE of xpm_array_chan_sel : label is "TRUE";
  attribute DEST_SYNC_FF of xpm_array_rst_post : label is 4;
  attribute INIT_SYNC_FF of xpm_array_rst_post : label is 0;
  attribute SIM_ASSERT_CHK of xpm_array_rst_post : label is 0;
  attribute SRC_INPUT_REG of xpm_array_rst_post : label is 0;
  attribute VERSION of xpm_array_rst_post : label is 0;
  attribute WIDTH of xpm_array_rst_post : label is 7;
  attribute XPM_CDC of xpm_array_rst_post : label is "ARRAY_SINGLE";
  attribute XPM_MODULE of xpm_array_rst_post : label is "TRUE";
  attribute DEST_SYNC_FF of xpm_array_srx_cfg : label is 4;
  attribute INIT_SYNC_FF of xpm_array_srx_cfg : label is 0;
  attribute SIM_ASSERT_CHK of xpm_array_srx_cfg : label is 0;
  attribute SRC_INPUT_REG of xpm_array_srx_cfg : label is 0;
  attribute VERSION of xpm_array_srx_cfg : label is 0;
  attribute WIDTH of xpm_array_srx_cfg : label is 8;
  attribute XPM_CDC of xpm_array_srx_cfg : label is "ARRAY_SINGLE";
  attribute XPM_MODULE of xpm_array_srx_cfg : label is "TRUE";
  attribute DEST_SYNC_FF of xpm_array_test_mode : label is 4;
  attribute INIT_SYNC_FF of xpm_array_test_mode : label is 0;
  attribute SIM_ASSERT_CHK of xpm_array_test_mode : label is 0;
  attribute SRC_INPUT_REG of xpm_array_test_mode : label is 0;
  attribute VERSION of xpm_array_test_mode : label is 0;
  attribute WIDTH of xpm_array_test_mode : label is 4;
  attribute XPM_CDC of xpm_array_test_mode : label is "ARRAY_SINGLE";
  attribute XPM_MODULE of xpm_array_test_mode : label is "TRUE";
  attribute DEF_VAL of xpm_async_rst_cfr : label is "1'b1";
  attribute DEST_SYNC_FF of xpm_async_rst_cfr : label is 8;
  attribute INIT_SYNC_FF of xpm_async_rst_cfr : label is 0;
  attribute INV_DEF_VAL of xpm_async_rst_cfr : label is "1'b0";
  attribute RST_ACTIVE_HIGH of xpm_async_rst_cfr : label is 0;
  attribute VERSION of xpm_async_rst_cfr : label is 0;
  attribute XPM_CDC of xpm_async_rst_cfr : label is "ASYNC_RST";
  attribute XPM_MODULE of xpm_async_rst_cfr : label is "TRUE";
  attribute DEF_VAL of xpm_async_rst_cpg : label is "1'b1";
  attribute DEST_SYNC_FF of xpm_async_rst_cpg : label is 8;
  attribute INIT_SYNC_FF of xpm_async_rst_cpg : label is 0;
  attribute INV_DEF_VAL of xpm_async_rst_cpg : label is "1'b0";
  attribute RST_ACTIVE_HIGH of xpm_async_rst_cpg : label is 0;
  attribute VERSION of xpm_async_rst_cpg : label is 0;
  attribute XPM_CDC of xpm_async_rst_cpg : label is "ASYNC_RST";
  attribute XPM_MODULE of xpm_async_rst_cpg : label is "TRUE";
  attribute DEF_VAL of xpm_async_rst_dpd : label is "1'b1";
  attribute DEST_SYNC_FF of xpm_async_rst_dpd : label is 8;
  attribute INIT_SYNC_FF of xpm_async_rst_dpd : label is 0;
  attribute INV_DEF_VAL of xpm_async_rst_dpd : label is "1'b0";
  attribute RST_ACTIVE_HIGH of xpm_async_rst_dpd : label is 0;
  attribute VERSION of xpm_async_rst_dpd : label is 0;
  attribute XPM_CDC of xpm_async_rst_dpd : label is "ASYNC_RST";
  attribute XPM_MODULE of xpm_async_rst_dpd : label is "TRUE";
  attribute DEST_SYNC_FF of xpm_recv_en : label is 4;
  attribute INIT_SYNC_FF of xpm_recv_en : label is 0;
  attribute SIM_ASSERT_CHK of xpm_recv_en : label is 0;
  attribute SRC_INPUT_REG of xpm_recv_en : label is 0;
  attribute VERSION of xpm_recv_en : label is 0;
  attribute XPM_CDC of xpm_recv_en : label is "SINGLE";
  attribute XPM_MODULE of xpm_recv_en : label is "TRUE";
  attribute DEST_SYNC_FF of xpm_srx_vld : label is 4;
  attribute INIT_SYNC_FF of xpm_srx_vld : label is 0;
  attribute SIM_ASSERT_CHK of xpm_srx_vld : label is 0;
  attribute SRC_INPUT_REG of xpm_srx_vld : label is 0;
  attribute VERSION of xpm_srx_vld : label is 0;
  attribute WIDTH of xpm_srx_vld : label is 16;
  attribute XPM_CDC of xpm_srx_vld : label is "ARRAY_SINGLE";
  attribute XPM_MODULE of xpm_srx_vld : label is "TRUE";
begin
  Q(0) <= \^q\(0);
  led_test(1 downto 0) <= \^led_test\(1 downto 0);
  s_axi_ctrl_bvalid <= \^s_axi_ctrl_bvalid\;
  s_axi_ctrl_rvalid_reg_0 <= \^s_axi_ctrl_rvalid_reg_0\;
  s_axi_ctrl_wready_reg_0 <= \^s_axi_ctrl_wready_reg_0\;
  src_in(4 downto 0) <= \^src_in\(4 downto 0);
async_rx_jesd: entity work.dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst
     port map (
      dest_arst => \^src_in\(4),
      dest_clk => pre_clk,
      src_arst => jesd_tx_rstn
    );
async_tx_jesd: entity work.\dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__4\
     port map (
      dest_arst => \^src_in\(3),
      dest_clk => pre_clk,
      src_arst => jesd_tx_rstn
    );
async_tx_jesd_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst_reg(3),
      O => jesd_tx_rstn
    );
\cur_state[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s_axi_ctrl_aresetn,
      O => \cur_state[0]_i_1_n_0\
    );
\cur_state[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4744444447474747"
    )
        port map (
      I0 => s_axi_ctrl_arvalid,
      I1 => \^q\(0),
      I2 => \cur_state_reg_n_0_[1]\,
      I3 => \^s_axi_ctrl_rvalid_reg_0\,
      I4 => s_axi_ctrl_rready,
      I5 => p_1_in_0,
      O => next_state(0)
    );
\cur_state[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"88888888B8B8B888"
    )
        port map (
      I0 => s_axi_ctrl_arvalid,
      I1 => \^q\(0),
      I2 => \cur_state_reg_n_0_[1]\,
      I3 => \mm_addr_reg_n_0_[10]\,
      I4 => \mm_addr_reg_n_0_[11]\,
      I5 => rd_vld,
      O => next_state(1)
    );
\cur_state[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000EEEE222E"
    )
        port map (
      I0 => \cur_state[2]_i_2_n_0\,
      I1 => \cur_state_reg_n_0_[1]\,
      I2 => \mm_addr_reg_n_0_[10]\,
      I3 => \mm_addr_reg_n_0_[11]\,
      I4 => rd_vld,
      I5 => \^q\(0),
      O => next_state(2)
    );
\cur_state[2]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"2A"
    )
        port map (
      I0 => p_1_in_0,
      I1 => s_axi_ctrl_rready,
      I2 => \^s_axi_ctrl_rvalid_reg_0\,
      O => \cur_state[2]_i_2_n_0\
    );
\cur_state_reg[0]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => next_state(0),
      Q => \^q\(0),
      S => \cur_state[0]_i_1_n_0\
    );
\cur_state_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => next_state(1),
      Q => \cur_state_reg_n_0_[1]\,
      R => \cur_state[0]_i_1_n_0\
    );
\cur_state_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => next_state(2),
      Q => p_1_in_0,
      R => \cur_state[0]_i_1_n_0\
    );
\last_state_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \cur_state_reg_n_0_[1]\,
      Q => p_0_in2_in,
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000020"
    )
        port map (
      I0 => \led_reg[1]_i_2_n_0\,
      I1 => mm_addr(5),
      I2 => mm_addr(2),
      I3 => mm_addr(4),
      I4 => mm_addr(3),
      O => led_reg_1
    );
\led_reg[1]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => mm_wr_en,
      I1 => \mm_addr_reg_n_0_[11]\,
      I2 => \mm_addr_reg_n_0_[10]\,
      O => \led_reg[1]_i_2_n_0\
    );
\led_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(0),
      Q => \^led_test\(0),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(10),
      Q => led_reg(10),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(11),
      Q => led_reg(11),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(12),
      Q => led_reg(12),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(13),
      Q => led_reg(13),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(14),
      Q => led_reg(14),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(15),
      Q => led_reg(15),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(16),
      Q => led_reg(16),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(17),
      Q => led_reg(17),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(18),
      Q => led_reg(18),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(19),
      Q => led_reg(19),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[1]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(1),
      Q => \^led_test\(1),
      S => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(20),
      Q => led_reg(20),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(21),
      Q => led_reg(21),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(22),
      Q => led_reg(22),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(23),
      Q => led_reg(23),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(24),
      Q => led_reg(24),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(25),
      Q => led_reg(25),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(26),
      Q => led_reg(26),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(27),
      Q => led_reg(27),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(28),
      Q => led_reg(28),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(29),
      Q => led_reg(29),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(2),
      Q => led_reg(2),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(30),
      Q => led_reg(30),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(31),
      Q => led_reg(31),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(3),
      Q => led_reg(3),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(4),
      Q => led_reg(4),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(5),
      Q => led_reg(5),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(6),
      Q => led_reg(6),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(7),
      Q => led_reg(7),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(8),
      Q => led_reg(8),
      R => \cur_state[0]_i_1_n_0\
    );
\led_reg_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => led_reg_1,
      D => mm_wr_data(9),
      Q => led_reg(9),
      R => \cur_state[0]_i_1_n_0\
    );
\mm_addr[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => s_axi_ctrl_awaddr(8),
      I1 => s_axi_ctrl_araddr(8),
      I2 => s_axi_ctrl_awvalid,
      O => p_1_in(10)
    );
\mm_addr[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EA"
    )
        port map (
      I0 => s_axi_ctrl_awvalid,
      I1 => \^q\(0),
      I2 => s_axi_ctrl_arvalid,
      O => \mm_addr[11]_i_1_n_0\
    );
\mm_addr[11]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => s_axi_ctrl_awaddr(9),
      I1 => s_axi_ctrl_araddr(9),
      I2 => s_axi_ctrl_awvalid,
      O => p_1_in(11)
    );
\mm_addr[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => s_axi_ctrl_awaddr(0),
      I1 => s_axi_ctrl_araddr(0),
      I2 => s_axi_ctrl_awvalid,
      O => p_1_in(2)
    );
\mm_addr[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => s_axi_ctrl_awaddr(1),
      I1 => s_axi_ctrl_araddr(1),
      I2 => s_axi_ctrl_awvalid,
      O => p_1_in(3)
    );
\mm_addr[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => s_axi_ctrl_awaddr(2),
      I1 => s_axi_ctrl_araddr(2),
      I2 => s_axi_ctrl_awvalid,
      O => p_1_in(4)
    );
\mm_addr[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => s_axi_ctrl_awaddr(3),
      I1 => s_axi_ctrl_araddr(3),
      I2 => s_axi_ctrl_awvalid,
      O => p_1_in(5)
    );
\mm_addr[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => s_axi_ctrl_awaddr(4),
      I1 => s_axi_ctrl_araddr(4),
      I2 => s_axi_ctrl_awvalid,
      O => p_1_in(6)
    );
\mm_addr[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => s_axi_ctrl_awaddr(5),
      I1 => s_axi_ctrl_araddr(5),
      I2 => s_axi_ctrl_awvalid,
      O => p_1_in(7)
    );
\mm_addr[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => s_axi_ctrl_awaddr(6),
      I1 => s_axi_ctrl_araddr(6),
      I2 => s_axi_ctrl_awvalid,
      O => p_1_in(8)
    );
\mm_addr[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => s_axi_ctrl_awaddr(7),
      I1 => s_axi_ctrl_araddr(7),
      I2 => s_axi_ctrl_awvalid,
      O => p_1_in(9)
    );
\mm_addr_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \mm_addr[11]_i_1_n_0\,
      D => p_1_in(10),
      Q => \mm_addr_reg_n_0_[10]\,
      R => '0'
    );
\mm_addr_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \mm_addr[11]_i_1_n_0\,
      D => p_1_in(11),
      Q => \mm_addr_reg_n_0_[11]\,
      R => '0'
    );
\mm_addr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \mm_addr[11]_i_1_n_0\,
      D => p_1_in(2),
      Q => mm_addr(2),
      R => '0'
    );
\mm_addr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \mm_addr[11]_i_1_n_0\,
      D => p_1_in(3),
      Q => mm_addr(3),
      R => '0'
    );
\mm_addr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \mm_addr[11]_i_1_n_0\,
      D => p_1_in(4),
      Q => mm_addr(4),
      R => '0'
    );
\mm_addr_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \mm_addr[11]_i_1_n_0\,
      D => p_1_in(5),
      Q => mm_addr(5),
      R => '0'
    );
\mm_addr_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \mm_addr[11]_i_1_n_0\,
      D => p_1_in(6),
      Q => \mm_addr_reg_n_0_[6]\,
      R => '0'
    );
\mm_addr_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \mm_addr[11]_i_1_n_0\,
      D => p_1_in(7),
      Q => \mm_addr_reg_n_0_[7]\,
      R => '0'
    );
\mm_addr_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \mm_addr[11]_i_1_n_0\,
      D => p_1_in(8),
      Q => \mm_addr_reg_n_0_[8]\,
      R => '0'
    );
\mm_addr_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \mm_addr[11]_i_1_n_0\,
      D => p_1_in(9),
      Q => \mm_addr_reg_n_0_[9]\,
      R => '0'
    );
\mm_rd_data[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(0),
      I1 => tmp_data_sel(0),
      I2 => rd_vld,
      O => \mm_rd_data[0]_i_1_n_0\
    );
\mm_rd_data[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(10),
      I1 => tmp_data_sel(10),
      I2 => rd_vld,
      O => \mm_rd_data[10]_i_1_n_0\
    );
\mm_rd_data[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(11),
      I1 => tmp_data_sel(11),
      I2 => rd_vld,
      O => \mm_rd_data[11]_i_1_n_0\
    );
\mm_rd_data[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(12),
      I1 => tmp_data_sel(12),
      I2 => rd_vld,
      O => \mm_rd_data[12]_i_1_n_0\
    );
\mm_rd_data[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(13),
      I1 => tmp_data_sel(13),
      I2 => rd_vld,
      O => \mm_rd_data[13]_i_1_n_0\
    );
\mm_rd_data[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(14),
      I1 => tmp_data_sel(14),
      I2 => rd_vld,
      O => \mm_rd_data[14]_i_1_n_0\
    );
\mm_rd_data[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(15),
      I1 => tmp_data_sel(15),
      I2 => rd_vld,
      O => \mm_rd_data[15]_i_1_n_0\
    );
\mm_rd_data[16]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(16),
      I1 => tmp_data_sel(16),
      I2 => rd_vld,
      O => \mm_rd_data[16]_i_1_n_0\
    );
\mm_rd_data[17]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(17),
      I1 => tmp_data_sel(17),
      I2 => rd_vld,
      O => \mm_rd_data[17]_i_1_n_0\
    );
\mm_rd_data[18]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(18),
      I1 => tmp_data_sel(18),
      I2 => rd_vld,
      O => \mm_rd_data[18]_i_1_n_0\
    );
\mm_rd_data[19]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(19),
      I1 => tmp_data_sel(19),
      I2 => rd_vld,
      O => \mm_rd_data[19]_i_1_n_0\
    );
\mm_rd_data[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(1),
      I1 => tmp_data_sel(1),
      I2 => rd_vld,
      O => \mm_rd_data[1]_i_1_n_0\
    );
\mm_rd_data[20]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(20),
      I1 => tmp_data_sel(20),
      I2 => rd_vld,
      O => \mm_rd_data[20]_i_1_n_0\
    );
\mm_rd_data[21]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(21),
      I1 => tmp_data_sel(21),
      I2 => rd_vld,
      O => \mm_rd_data[21]_i_1_n_0\
    );
\mm_rd_data[22]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(22),
      I1 => tmp_data_sel(22),
      I2 => rd_vld,
      O => \mm_rd_data[22]_i_1_n_0\
    );
\mm_rd_data[23]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(23),
      I1 => tmp_data_sel(23),
      I2 => rd_vld,
      O => \mm_rd_data[23]_i_1_n_0\
    );
\mm_rd_data[24]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(24),
      I1 => tmp_data_sel(24),
      I2 => rd_vld,
      O => \mm_rd_data[24]_i_1_n_0\
    );
\mm_rd_data[25]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(25),
      I1 => tmp_data_sel(25),
      I2 => rd_vld,
      O => \mm_rd_data[25]_i_1_n_0\
    );
\mm_rd_data[26]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(26),
      I1 => tmp_data_sel(26),
      I2 => rd_vld,
      O => \mm_rd_data[26]_i_1_n_0\
    );
\mm_rd_data[27]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(27),
      I1 => tmp_data_sel(27),
      I2 => rd_vld,
      O => \mm_rd_data[27]_i_1_n_0\
    );
\mm_rd_data[28]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(28),
      I1 => tmp_data_sel(28),
      I2 => rd_vld,
      O => \mm_rd_data[28]_i_1_n_0\
    );
\mm_rd_data[29]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(29),
      I1 => tmp_data_sel(29),
      I2 => rd_vld,
      O => \mm_rd_data[29]_i_1_n_0\
    );
\mm_rd_data[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(2),
      I1 => tmp_data_sel(2),
      I2 => rd_vld,
      O => \mm_rd_data[2]_i_1_n_0\
    );
\mm_rd_data[30]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(30),
      I1 => tmp_data_sel(30),
      I2 => rd_vld,
      O => \mm_rd_data[30]_i_1_n_0\
    );
\mm_rd_data[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(31),
      I1 => tmp_data_sel(31),
      I2 => rd_vld,
      O => \mm_rd_data[31]_i_1_n_0\
    );
\mm_rd_data[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(3),
      I1 => tmp_data_sel(3),
      I2 => rd_vld,
      O => \mm_rd_data[3]_i_1_n_0\
    );
\mm_rd_data[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(4),
      I1 => tmp_data_sel(4),
      I2 => rd_vld,
      O => \mm_rd_data[4]_i_1_n_0\
    );
\mm_rd_data[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(5),
      I1 => tmp_data_sel(5),
      I2 => rd_vld,
      O => \mm_rd_data[5]_i_1_n_0\
    );
\mm_rd_data[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(6),
      I1 => tmp_data_sel(6),
      I2 => rd_vld,
      O => \mm_rd_data[6]_i_1_n_0\
    );
\mm_rd_data[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(7),
      I1 => tmp_data_sel(7),
      I2 => rd_vld,
      O => \mm_rd_data[7]_i_1_n_0\
    );
\mm_rd_data[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(8),
      I1 => tmp_data_sel(8),
      I2 => rd_vld,
      O => \mm_rd_data[8]_i_1_n_0\
    );
\mm_rd_data[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => rd_data(9),
      I1 => tmp_data_sel(9),
      I2 => rd_vld,
      O => \mm_rd_data[9]_i_1_n_0\
    );
\mm_rd_data_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[0]_i_1_n_0\,
      Q => mm_rd_data(0),
      R => '0'
    );
\mm_rd_data_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[10]_i_1_n_0\,
      Q => mm_rd_data(10),
      R => '0'
    );
\mm_rd_data_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[11]_i_1_n_0\,
      Q => mm_rd_data(11),
      R => '0'
    );
\mm_rd_data_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[12]_i_1_n_0\,
      Q => mm_rd_data(12),
      R => '0'
    );
\mm_rd_data_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[13]_i_1_n_0\,
      Q => mm_rd_data(13),
      R => '0'
    );
\mm_rd_data_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[14]_i_1_n_0\,
      Q => mm_rd_data(14),
      R => '0'
    );
\mm_rd_data_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[15]_i_1_n_0\,
      Q => mm_rd_data(15),
      R => '0'
    );
\mm_rd_data_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[16]_i_1_n_0\,
      Q => mm_rd_data(16),
      R => '0'
    );
\mm_rd_data_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[17]_i_1_n_0\,
      Q => mm_rd_data(17),
      R => '0'
    );
\mm_rd_data_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[18]_i_1_n_0\,
      Q => mm_rd_data(18),
      R => '0'
    );
\mm_rd_data_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[19]_i_1_n_0\,
      Q => mm_rd_data(19),
      R => '0'
    );
\mm_rd_data_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[1]_i_1_n_0\,
      Q => mm_rd_data(1),
      R => '0'
    );
\mm_rd_data_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[20]_i_1_n_0\,
      Q => mm_rd_data(20),
      R => '0'
    );
\mm_rd_data_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[21]_i_1_n_0\,
      Q => mm_rd_data(21),
      R => '0'
    );
\mm_rd_data_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[22]_i_1_n_0\,
      Q => mm_rd_data(22),
      R => '0'
    );
\mm_rd_data_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[23]_i_1_n_0\,
      Q => mm_rd_data(23),
      R => '0'
    );
\mm_rd_data_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[24]_i_1_n_0\,
      Q => mm_rd_data(24),
      R => '0'
    );
\mm_rd_data_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[25]_i_1_n_0\,
      Q => mm_rd_data(25),
      R => '0'
    );
\mm_rd_data_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[26]_i_1_n_0\,
      Q => mm_rd_data(26),
      R => '0'
    );
\mm_rd_data_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[27]_i_1_n_0\,
      Q => mm_rd_data(27),
      R => '0'
    );
\mm_rd_data_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[28]_i_1_n_0\,
      Q => mm_rd_data(28),
      R => '0'
    );
\mm_rd_data_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[29]_i_1_n_0\,
      Q => mm_rd_data(29),
      R => '0'
    );
\mm_rd_data_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[2]_i_1_n_0\,
      Q => mm_rd_data(2),
      R => '0'
    );
\mm_rd_data_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[30]_i_1_n_0\,
      Q => mm_rd_data(30),
      R => '0'
    );
\mm_rd_data_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[31]_i_1_n_0\,
      Q => mm_rd_data(31),
      R => '0'
    );
\mm_rd_data_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[3]_i_1_n_0\,
      Q => mm_rd_data(3),
      R => '0'
    );
\mm_rd_data_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[4]_i_1_n_0\,
      Q => mm_rd_data(4),
      R => '0'
    );
\mm_rd_data_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[5]_i_1_n_0\,
      Q => mm_rd_data(5),
      R => '0'
    );
\mm_rd_data_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[6]_i_1_n_0\,
      Q => mm_rd_data(6),
      R => '0'
    );
\mm_rd_data_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[7]_i_1_n_0\,
      Q => mm_rd_data(7),
      R => '0'
    );
\mm_rd_data_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[8]_i_1_n_0\,
      Q => mm_rd_data(8),
      R => '0'
    );
\mm_rd_data_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_rd_data[9]_i_1_n_0\,
      Q => mm_rd_data(9),
      R => '0'
    );
\mm_wr_data_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(0),
      Q => mm_wr_data(0),
      R => '0'
    );
\mm_wr_data_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(10),
      Q => mm_wr_data(10),
      R => '0'
    );
\mm_wr_data_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(11),
      Q => mm_wr_data(11),
      R => '0'
    );
\mm_wr_data_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(12),
      Q => mm_wr_data(12),
      R => '0'
    );
\mm_wr_data_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(13),
      Q => mm_wr_data(13),
      R => '0'
    );
\mm_wr_data_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(14),
      Q => mm_wr_data(14),
      R => '0'
    );
\mm_wr_data_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(15),
      Q => mm_wr_data(15),
      R => '0'
    );
\mm_wr_data_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(16),
      Q => mm_wr_data(16),
      R => '0'
    );
\mm_wr_data_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(17),
      Q => mm_wr_data(17),
      R => '0'
    );
\mm_wr_data_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(18),
      Q => mm_wr_data(18),
      R => '0'
    );
\mm_wr_data_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(19),
      Q => mm_wr_data(19),
      R => '0'
    );
\mm_wr_data_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(1),
      Q => mm_wr_data(1),
      R => '0'
    );
\mm_wr_data_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(20),
      Q => mm_wr_data(20),
      R => '0'
    );
\mm_wr_data_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(21),
      Q => mm_wr_data(21),
      R => '0'
    );
\mm_wr_data_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(22),
      Q => mm_wr_data(22),
      R => '0'
    );
\mm_wr_data_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(23),
      Q => mm_wr_data(23),
      R => '0'
    );
\mm_wr_data_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(24),
      Q => mm_wr_data(24),
      R => '0'
    );
\mm_wr_data_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(25),
      Q => mm_wr_data(25),
      R => '0'
    );
\mm_wr_data_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(26),
      Q => mm_wr_data(26),
      R => '0'
    );
\mm_wr_data_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(27),
      Q => mm_wr_data(27),
      R => '0'
    );
\mm_wr_data_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(28),
      Q => mm_wr_data(28),
      R => '0'
    );
\mm_wr_data_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(29),
      Q => mm_wr_data(29),
      R => '0'
    );
\mm_wr_data_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(2),
      Q => mm_wr_data(2),
      R => '0'
    );
\mm_wr_data_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(30),
      Q => mm_wr_data(30),
      R => '0'
    );
\mm_wr_data_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(31),
      Q => mm_wr_data(31),
      R => '0'
    );
\mm_wr_data_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(3),
      Q => mm_wr_data(3),
      R => '0'
    );
\mm_wr_data_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(4),
      Q => mm_wr_data(4),
      R => '0'
    );
\mm_wr_data_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(5),
      Q => mm_wr_data(5),
      R => '0'
    );
\mm_wr_data_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(6),
      Q => mm_wr_data(6),
      R => '0'
    );
\mm_wr_data_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(7),
      Q => mm_wr_data(7),
      R => '0'
    );
\mm_wr_data_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(8),
      Q => mm_wr_data(8),
      R => '0'
    );
\mm_wr_data_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_wready0,
      D => s_axi_ctrl_wdata(9),
      Q => mm_wr_data(9),
      R => '0'
    );
mm_wr_en_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => s_axi_ctrl_wready0,
      Q => mm_wr_en,
      R => '0'
    );
mm_wr_rd_en_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \^s_axi_ctrl_wready_reg_0\,
      I1 => s_axi_ctrl_wvalid,
      I2 => \^q\(0),
      I3 => s_axi_ctrl_arvalid,
      O => mm_wr_rd_en0
    );
mm_wr_rd_en_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_rd_en0,
      Q => mm_wr_rd_en,
      R => '0'
    );
\orx_recv_en[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => mm_wr_data(0),
      I1 => s_axi_ctrl_aresetn,
      I2 => \orx_recv_en[0]_i_2_n_0\,
      I3 => \led_reg[1]_i_2_n_0\,
      I4 => orx_recv_en,
      O => \orx_recv_en[0]_i_1_n_0\
    );
\orx_recv_en[0]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0010"
    )
        port map (
      I0 => mm_addr(4),
      I1 => mm_addr(2),
      I2 => mm_addr(3),
      I3 => mm_addr(5),
      O => \orx_recv_en[0]_i_2_n_0\
    );
\orx_recv_en_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \orx_recv_en[0]_i_1_n_0\,
      Q => orx_recv_en,
      R => '0'
    );
\orx_srx_user[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000020000000000"
    )
        port map (
      I0 => s_axi_ctrl_aresetn,
      I1 => mm_addr(3),
      I2 => mm_addr(2),
      I3 => mm_addr(4),
      I4 => mm_addr(5),
      I5 => \led_reg[1]_i_2_n_0\,
      O => orx_srx_user
    );
\orx_srx_user_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_user,
      D => mm_wr_data(0),
      Q => \orx_srx_user_reg_n_0_[0]\,
      R => '0'
    );
\orx_srx_user_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_user,
      D => mm_wr_data(1),
      Q => \orx_srx_user_reg_n_0_[1]\,
      R => '0'
    );
\orx_srx_user_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_user,
      D => mm_wr_data(2),
      Q => \orx_srx_user_reg_n_0_[2]\,
      R => '0'
    );
\orx_srx_user_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_user,
      D => mm_wr_data(3),
      Q => \orx_srx_user_reg_n_0_[3]\,
      R => '0'
    );
\orx_srx_user_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_user,
      D => mm_wr_data(4),
      Q => \orx_srx_user_reg_n_0_[4]\,
      R => '0'
    );
\orx_srx_user_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_user,
      D => mm_wr_data(5),
      Q => \orx_srx_user_reg_n_0_[5]\,
      R => '0'
    );
\orx_srx_user_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_user,
      D => mm_wr_data(6),
      Q => \orx_srx_user_reg_n_0_[6]\,
      R => '0'
    );
\orx_srx_user_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_user,
      D => mm_wr_data(7),
      Q => \orx_srx_user_reg_n_0_[7]\,
      R => '0'
    );
\orx_srx_vld[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => \led_reg[1]_i_2_n_0\,
      I1 => mm_addr(5),
      I2 => mm_addr(4),
      I3 => mm_addr(2),
      I4 => mm_addr(3),
      O => orx_srx_vld
    );
\orx_srx_vld_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_vld,
      D => mm_wr_data(0),
      Q => \orx_srx_vld_reg_n_0_[0]\,
      R => \cur_state[0]_i_1_n_0\
    );
\orx_srx_vld_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_vld,
      D => mm_wr_data(10),
      Q => \orx_srx_vld_reg_n_0_[10]\,
      R => \cur_state[0]_i_1_n_0\
    );
\orx_srx_vld_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_vld,
      D => mm_wr_data(11),
      Q => \orx_srx_vld_reg_n_0_[11]\,
      R => \cur_state[0]_i_1_n_0\
    );
\orx_srx_vld_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_vld,
      D => mm_wr_data(12),
      Q => \orx_srx_vld_reg_n_0_[12]\,
      R => \cur_state[0]_i_1_n_0\
    );
\orx_srx_vld_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_vld,
      D => mm_wr_data(13),
      Q => \orx_srx_vld_reg_n_0_[13]\,
      R => \cur_state[0]_i_1_n_0\
    );
\orx_srx_vld_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_vld,
      D => mm_wr_data(14),
      Q => \orx_srx_vld_reg_n_0_[14]\,
      R => \cur_state[0]_i_1_n_0\
    );
\orx_srx_vld_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_vld,
      D => mm_wr_data(15),
      Q => \orx_srx_vld_reg_n_0_[15]\,
      R => \cur_state[0]_i_1_n_0\
    );
\orx_srx_vld_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_vld,
      D => mm_wr_data(1),
      Q => \orx_srx_vld_reg_n_0_[1]\,
      R => \cur_state[0]_i_1_n_0\
    );
\orx_srx_vld_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_vld,
      D => mm_wr_data(2),
      Q => \orx_srx_vld_reg_n_0_[2]\,
      R => \cur_state[0]_i_1_n_0\
    );
\orx_srx_vld_reg[3]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_vld,
      D => mm_wr_data(3),
      Q => \orx_srx_vld_reg_n_0_[3]\,
      S => \cur_state[0]_i_1_n_0\
    );
\orx_srx_vld_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_vld,
      D => mm_wr_data(4),
      Q => \orx_srx_vld_reg_n_0_[4]\,
      R => \cur_state[0]_i_1_n_0\
    );
\orx_srx_vld_reg[5]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_vld,
      D => mm_wr_data(5),
      Q => \orx_srx_vld_reg_n_0_[5]\,
      S => \cur_state[0]_i_1_n_0\
    );
\orx_srx_vld_reg[6]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_vld,
      D => mm_wr_data(6),
      Q => \orx_srx_vld_reg_n_0_[6]\,
      S => \cur_state[0]_i_1_n_0\
    );
\orx_srx_vld_reg[7]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_vld,
      D => mm_wr_data(7),
      Q => \orx_srx_vld_reg_n_0_[7]\,
      S => \cur_state[0]_i_1_n_0\
    );
\orx_srx_vld_reg[8]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_vld,
      D => mm_wr_data(8),
      Q => \orx_srx_vld_reg_n_0_[8]\,
      S => \cur_state[0]_i_1_n_0\
    );
\orx_srx_vld_reg[9]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => orx_srx_vld,
      D => mm_wr_data(9),
      Q => \orx_srx_vld_reg_n_0_[9]\,
      S => \cur_state[0]_i_1_n_0\
    );
\rst_reg[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000002"
    )
        port map (
      I0 => \led_reg[1]_i_2_n_0\,
      I1 => mm_addr(5),
      I2 => mm_addr(3),
      I3 => mm_addr(2),
      I4 => mm_addr(4),
      O => rst_reg_2
    );
\rst_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => rst_reg_2,
      D => mm_wr_data(0),
      Q => \rst_reg_reg_n_0_[0]\,
      R => \cur_state[0]_i_1_n_0\
    );
\rst_reg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => rst_reg_2,
      D => mm_wr_data(1),
      Q => cpg_rstn,
      R => \cur_state[0]_i_1_n_0\
    );
\rst_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => rst_reg_2,
      D => mm_wr_data(2),
      Q => dpd_rstn,
      R => \cur_state[0]_i_1_n_0\
    );
\rst_reg_reg[3]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => rst_reg_2,
      D => mm_wr_data(3),
      Q => rst_reg(3),
      S => \cur_state[0]_i_1_n_0\
    );
s_axi_ctrl_awready_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => s_axi_ctrl_aresetn,
      Q => s_axi_ctrl_awready,
      R => '0'
    );
s_axi_ctrl_bvalid_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0F88"
    )
        port map (
      I0 => s_axi_ctrl_wvalid,
      I1 => \^s_axi_ctrl_wready_reg_0\,
      I2 => s_axi_ctrl_bready,
      I3 => \^s_axi_ctrl_bvalid\,
      O => s_axi_ctrl_bvalid_i_1_n_0
    );
s_axi_ctrl_bvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => s_axi_ctrl_bvalid_i_1_n_0,
      Q => \^s_axi_ctrl_bvalid\,
      R => '0'
    );
\s_axi_ctrl_rdata[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0,
      I1 => p_0_in2_in,
      O => s_axi_ctrl_rdata0
    );
\s_axi_ctrl_rdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(0),
      Q => s_axi_ctrl_rdata(0),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(10),
      Q => s_axi_ctrl_rdata(10),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(11),
      Q => s_axi_ctrl_rdata(11),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(12),
      Q => s_axi_ctrl_rdata(12),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(13),
      Q => s_axi_ctrl_rdata(13),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(14),
      Q => s_axi_ctrl_rdata(14),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(15),
      Q => s_axi_ctrl_rdata(15),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(16),
      Q => s_axi_ctrl_rdata(16),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(17),
      Q => s_axi_ctrl_rdata(17),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(18),
      Q => s_axi_ctrl_rdata(18),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(19),
      Q => s_axi_ctrl_rdata(19),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(1),
      Q => s_axi_ctrl_rdata(1),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(20),
      Q => s_axi_ctrl_rdata(20),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(21),
      Q => s_axi_ctrl_rdata(21),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(22),
      Q => s_axi_ctrl_rdata(22),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(23),
      Q => s_axi_ctrl_rdata(23),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(24),
      Q => s_axi_ctrl_rdata(24),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(25),
      Q => s_axi_ctrl_rdata(25),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(26),
      Q => s_axi_ctrl_rdata(26),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(27),
      Q => s_axi_ctrl_rdata(27),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(28),
      Q => s_axi_ctrl_rdata(28),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(29),
      Q => s_axi_ctrl_rdata(29),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(2),
      Q => s_axi_ctrl_rdata(2),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(30),
      Q => s_axi_ctrl_rdata(30),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(31),
      Q => s_axi_ctrl_rdata(31),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(3),
      Q => s_axi_ctrl_rdata(3),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(4),
      Q => s_axi_ctrl_rdata(4),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(5),
      Q => s_axi_ctrl_rdata(5),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(6),
      Q => s_axi_ctrl_rdata(6),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(7),
      Q => s_axi_ctrl_rdata(7),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(8),
      Q => s_axi_ctrl_rdata(8),
      R => '0'
    );
\s_axi_ctrl_rdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => s_axi_ctrl_rdata0,
      D => mm_rd_data(9),
      Q => s_axi_ctrl_rdata(9),
      R => '0'
    );
s_axi_ctrl_rvalid_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3A"
    )
        port map (
      I0 => p_1_in_0,
      I1 => s_axi_ctrl_rready,
      I2 => \^s_axi_ctrl_rvalid_reg_0\,
      O => s_axi_ctrl_rvalid_i_1_n_0
    );
s_axi_ctrl_rvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => s_axi_ctrl_rvalid_i_1_n_0,
      Q => \^s_axi_ctrl_rvalid_reg_0\,
      R => '0'
    );
s_axi_ctrl_wready_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => s_axi_ctrl_wvalid,
      I1 => \^s_axi_ctrl_wready_reg_0\,
      O => s_axi_ctrl_wready0
    );
s_axi_ctrl_wready_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => s_axi_ctrl_awvalid,
      I1 => \^s_axi_ctrl_wready_reg_0\,
      O => s_axi_ctrl_wready_i_2_n_0
    );
s_axi_ctrl_wready_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => s_axi_ctrl_wready_i_2_n_0,
      Q => \^s_axi_ctrl_wready_reg_0\,
      R => s_axi_ctrl_wready0
    );
\test_chan_en[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000008000000000"
    )
        port map (
      I0 => s_axi_ctrl_aresetn,
      I1 => mm_addr(3),
      I2 => mm_addr(4),
      I3 => mm_addr(2),
      I4 => mm_addr(5),
      I5 => \led_reg[1]_i_2_n_0\,
      O => test_chan_en
    );
\test_chan_en_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => test_chan_en,
      D => mm_wr_data(0),
      Q => \test_chan_en_reg_n_0_[0]\,
      R => '0'
    );
\test_chan_en_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => test_chan_en,
      D => mm_wr_data(1),
      Q => \test_chan_en_reg_n_0_[1]\,
      R => '0'
    );
\test_chan_en_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => test_chan_en,
      D => mm_wr_data(2),
      Q => \test_chan_en_reg_n_0_[2]\,
      R => '0'
    );
\test_chan_en_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => test_chan_en,
      D => mm_wr_data(3),
      Q => \test_chan_en_reg_n_0_[3]\,
      R => '0'
    );
\test_chan_en_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => test_chan_en,
      D => mm_wr_data(4),
      Q => \test_chan_en_reg_n_0_[4]\,
      R => '0'
    );
\test_chan_en_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => test_chan_en,
      D => mm_wr_data(5),
      Q => \test_chan_en_reg_n_0_[5]\,
      R => '0'
    );
\test_chan_en_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => test_chan_en,
      D => mm_wr_data(6),
      Q => \test_chan_en_reg_n_0_[6]\,
      R => '0'
    );
\test_chan_en_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => test_chan_en,
      D => mm_wr_data(7),
      Q => \test_chan_en_reg_n_0_[7]\,
      R => '0'
    );
\test_mode_en[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000008000000000"
    )
        port map (
      I0 => s_axi_ctrl_aresetn,
      I1 => mm_addr(4),
      I2 => mm_addr(2),
      I3 => mm_addr(3),
      I4 => mm_addr(5),
      I5 => \led_reg[1]_i_2_n_0\,
      O => test_mode_en
    );
\test_mode_en_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => test_mode_en,
      D => mm_wr_data(0),
      Q => \test_mode_en_reg_n_0_[0]\,
      R => '0'
    );
\test_mode_en_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => test_mode_en,
      D => mm_wr_data(1),
      Q => \test_mode_en_reg_n_0_[1]\,
      R => '0'
    );
\test_mode_en_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => test_mode_en,
      D => mm_wr_data(2),
      Q => \test_mode_en_reg_n_0_[2]\,
      R => '0'
    );
\test_mode_en_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => test_mode_en,
      D => mm_wr_data(3),
      Q => \test_mode_en_reg_n_0_[3]\,
      R => '0'
    );
\tmp_data_sel[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \orx_srx_vld_reg_n_0_[0]\,
      I1 => orx_recv_en,
      I2 => s_axi_ctrl_araddr(1),
      I3 => \^led_test\(0),
      I4 => s_axi_ctrl_araddr(0),
      I5 => rst_post_reg(0),
      O => \tmp_data_sel[0]_i_2_n_0\
    );
\tmp_data_sel[0]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \test_chan_en_reg_n_0_[0]\,
      I1 => s_axi_ctrl_araddr(1),
      I2 => \test_mode_en_reg_n_0_[0]\,
      I3 => s_axi_ctrl_araddr(0),
      I4 => \orx_srx_user_reg_n_0_[0]\,
      O => \tmp_data_sel[0]_i_3_n_0\
    );
\tmp_data_sel[10]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"E500E000"
    )
        port map (
      I0 => s_axi_ctrl_araddr(2),
      I1 => \orx_srx_vld_reg_n_0_[10]\,
      I2 => s_axi_ctrl_araddr(1),
      I3 => s_axi_ctrl_araddr(0),
      I4 => led_reg(10),
      O => \tmp_data_sel[10]_i_1_n_0\
    );
\tmp_data_sel[11]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000C808"
    )
        port map (
      I0 => led_reg(11),
      I1 => s_axi_ctrl_araddr(0),
      I2 => s_axi_ctrl_araddr(1),
      I3 => \orx_srx_vld_reg_n_0_[11]\,
      I4 => s_axi_ctrl_araddr(2),
      O => \tmp_data_sel[11]_i_1_n_0\
    );
\tmp_data_sel[12]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"E500E000"
    )
        port map (
      I0 => s_axi_ctrl_araddr(2),
      I1 => \orx_srx_vld_reg_n_0_[12]\,
      I2 => s_axi_ctrl_araddr(1),
      I3 => s_axi_ctrl_araddr(0),
      I4 => led_reg(12),
      O => \tmp_data_sel[12]_i_1_n_0\
    );
\tmp_data_sel[13]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000C808"
    )
        port map (
      I0 => led_reg(13),
      I1 => s_axi_ctrl_araddr(0),
      I2 => s_axi_ctrl_araddr(1),
      I3 => \orx_srx_vld_reg_n_0_[13]\,
      I4 => s_axi_ctrl_araddr(2),
      O => \tmp_data_sel[13]_i_1_n_0\
    );
\tmp_data_sel[14]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"E500E000"
    )
        port map (
      I0 => s_axi_ctrl_araddr(2),
      I1 => \orx_srx_vld_reg_n_0_[14]\,
      I2 => s_axi_ctrl_araddr(1),
      I3 => s_axi_ctrl_araddr(0),
      I4 => led_reg(14),
      O => \tmp_data_sel[14]_i_1_n_0\
    );
\tmp_data_sel[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000C808"
    )
        port map (
      I0 => led_reg(15),
      I1 => s_axi_ctrl_araddr(0),
      I2 => s_axi_ctrl_araddr(1),
      I3 => \orx_srx_vld_reg_n_0_[15]\,
      I4 => s_axi_ctrl_araddr(2),
      O => \tmp_data_sel[15]_i_1_n_0\
    );
\tmp_data_sel[16]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0040"
    )
        port map (
      I0 => s_axi_ctrl_araddr(1),
      I1 => s_axi_ctrl_araddr(0),
      I2 => led_reg(16),
      I3 => s_axi_ctrl_araddr(2),
      O => \tmp_data_sel[16]_i_1_n_0\
    );
\tmp_data_sel[17]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0040"
    )
        port map (
      I0 => s_axi_ctrl_araddr(1),
      I1 => s_axi_ctrl_araddr(0),
      I2 => led_reg(17),
      I3 => s_axi_ctrl_araddr(2),
      O => \tmp_data_sel[17]_i_1_n_0\
    );
\tmp_data_sel[18]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A040"
    )
        port map (
      I0 => s_axi_ctrl_araddr(2),
      I1 => led_reg(18),
      I2 => s_axi_ctrl_araddr(0),
      I3 => s_axi_ctrl_araddr(1),
      O => \tmp_data_sel[18]_i_1_n_0\
    );
\tmp_data_sel[19]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0040"
    )
        port map (
      I0 => s_axi_ctrl_araddr(1),
      I1 => s_axi_ctrl_araddr(0),
      I2 => led_reg(19),
      I3 => s_axi_ctrl_araddr(2),
      O => \tmp_data_sel[19]_i_1_n_0\
    );
\tmp_data_sel[1]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B833B800"
    )
        port map (
      I0 => \orx_srx_vld_reg_n_0_[1]\,
      I1 => s_axi_ctrl_araddr(1),
      I2 => \^led_test\(1),
      I3 => s_axi_ctrl_araddr(0),
      I4 => rst_post_reg(1),
      O => \tmp_data_sel[1]_i_2_n_0\
    );
\tmp_data_sel[1]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \test_chan_en_reg_n_0_[1]\,
      I1 => s_axi_ctrl_araddr(1),
      I2 => \test_mode_en_reg_n_0_[1]\,
      I3 => s_axi_ctrl_araddr(0),
      I4 => \orx_srx_user_reg_n_0_[1]\,
      O => \tmp_data_sel[1]_i_3_n_0\
    );
\tmp_data_sel[20]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A040"
    )
        port map (
      I0 => s_axi_ctrl_araddr(2),
      I1 => led_reg(20),
      I2 => s_axi_ctrl_araddr(0),
      I3 => s_axi_ctrl_araddr(1),
      O => \tmp_data_sel[20]_i_1_n_0\
    );
\tmp_data_sel[21]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A040"
    )
        port map (
      I0 => s_axi_ctrl_araddr(2),
      I1 => led_reg(21),
      I2 => s_axi_ctrl_araddr(0),
      I3 => s_axi_ctrl_araddr(1),
      O => \tmp_data_sel[21]_i_1_n_0\
    );
\tmp_data_sel[22]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0040"
    )
        port map (
      I0 => s_axi_ctrl_araddr(1),
      I1 => s_axi_ctrl_araddr(0),
      I2 => led_reg(22),
      I3 => s_axi_ctrl_araddr(2),
      O => \tmp_data_sel[22]_i_1_n_0\
    );
\tmp_data_sel[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0040"
    )
        port map (
      I0 => s_axi_ctrl_araddr(1),
      I1 => s_axi_ctrl_araddr(0),
      I2 => led_reg(23),
      I3 => s_axi_ctrl_araddr(2),
      O => \tmp_data_sel[23]_i_1_n_0\
    );
\tmp_data_sel[24]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0040"
    )
        port map (
      I0 => s_axi_ctrl_araddr(1),
      I1 => s_axi_ctrl_araddr(0),
      I2 => led_reg(24),
      I3 => s_axi_ctrl_araddr(2),
      O => \tmp_data_sel[24]_i_1_n_0\
    );
\tmp_data_sel[25]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A040"
    )
        port map (
      I0 => s_axi_ctrl_araddr(2),
      I1 => led_reg(25),
      I2 => s_axi_ctrl_araddr(0),
      I3 => s_axi_ctrl_araddr(1),
      O => \tmp_data_sel[25]_i_1_n_0\
    );
\tmp_data_sel[26]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0040"
    )
        port map (
      I0 => s_axi_ctrl_araddr(1),
      I1 => s_axi_ctrl_araddr(0),
      I2 => led_reg(26),
      I3 => s_axi_ctrl_araddr(2),
      O => \tmp_data_sel[26]_i_1_n_0\
    );
\tmp_data_sel[27]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0040"
    )
        port map (
      I0 => s_axi_ctrl_araddr(1),
      I1 => s_axi_ctrl_araddr(0),
      I2 => led_reg(27),
      I3 => s_axi_ctrl_araddr(2),
      O => \tmp_data_sel[27]_i_1_n_0\
    );
\tmp_data_sel[28]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A040"
    )
        port map (
      I0 => s_axi_ctrl_araddr(2),
      I1 => led_reg(28),
      I2 => s_axi_ctrl_araddr(0),
      I3 => s_axi_ctrl_araddr(1),
      O => \tmp_data_sel[28]_i_1_n_0\
    );
\tmp_data_sel[29]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0040"
    )
        port map (
      I0 => s_axi_ctrl_araddr(1),
      I1 => s_axi_ctrl_araddr(0),
      I2 => led_reg(29),
      I3 => s_axi_ctrl_araddr(2),
      O => \tmp_data_sel[29]_i_1_n_0\
    );
\tmp_data_sel[2]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B833B800"
    )
        port map (
      I0 => \orx_srx_vld_reg_n_0_[2]\,
      I1 => s_axi_ctrl_araddr(1),
      I2 => led_reg(2),
      I3 => s_axi_ctrl_araddr(0),
      I4 => rst_post_reg(2),
      O => \tmp_data_sel[2]_i_2_n_0\
    );
\tmp_data_sel[2]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \test_chan_en_reg_n_0_[2]\,
      I1 => s_axi_ctrl_araddr(1),
      I2 => \test_mode_en_reg_n_0_[2]\,
      I3 => s_axi_ctrl_araddr(0),
      I4 => \orx_srx_user_reg_n_0_[2]\,
      O => \tmp_data_sel[2]_i_3_n_0\
    );
\tmp_data_sel[30]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0040"
    )
        port map (
      I0 => s_axi_ctrl_araddr(1),
      I1 => s_axi_ctrl_araddr(0),
      I2 => led_reg(30),
      I3 => s_axi_ctrl_araddr(2),
      O => \tmp_data_sel[30]_i_1_n_0\
    );
\tmp_data_sel[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => s_axi_ctrl_araddr(3),
      I1 => s_axi_ctrl_araddr(9),
      I2 => s_axi_ctrl_araddr(8),
      O => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel[31]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s_axi_ctrl_araddr(9),
      I1 => s_axi_ctrl_araddr(8),
      O => \tmp_data_sel[31]_i_2_n_0\
    );
\tmp_data_sel[31]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0040"
    )
        port map (
      I0 => s_axi_ctrl_araddr(1),
      I1 => s_axi_ctrl_araddr(0),
      I2 => led_reg(31),
      I3 => s_axi_ctrl_araddr(2),
      O => \tmp_data_sel[31]_i_3_n_0\
    );
\tmp_data_sel[3]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B833B800"
    )
        port map (
      I0 => \orx_srx_vld_reg_n_0_[3]\,
      I1 => s_axi_ctrl_araddr(1),
      I2 => led_reg(3),
      I3 => s_axi_ctrl_araddr(0),
      I4 => rst_post_reg(3),
      O => \tmp_data_sel[3]_i_2_n_0\
    );
\tmp_data_sel[3]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FCBBFC88"
    )
        port map (
      I0 => \test_chan_en_reg_n_0_[3]\,
      I1 => s_axi_ctrl_araddr(1),
      I2 => \test_mode_en_reg_n_0_[3]\,
      I3 => s_axi_ctrl_araddr(0),
      I4 => \orx_srx_user_reg_n_0_[3]\,
      O => \tmp_data_sel[3]_i_3_n_0\
    );
\tmp_data_sel[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCB8FFFFCCB80000"
    )
        port map (
      I0 => \test_chan_en_reg_n_0_[4]\,
      I1 => s_axi_ctrl_araddr(1),
      I2 => \orx_srx_user_reg_n_0_[4]\,
      I3 => s_axi_ctrl_araddr(0),
      I4 => s_axi_ctrl_araddr(2),
      I5 => \tmp_data_sel[4]_i_2_n_0\,
      O => \tmp_data_sel[4]_i_1_n_0\
    );
\tmp_data_sel[4]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B833B800"
    )
        port map (
      I0 => \orx_srx_vld_reg_n_0_[4]\,
      I1 => s_axi_ctrl_araddr(1),
      I2 => led_reg(4),
      I3 => s_axi_ctrl_araddr(0),
      I4 => rst_post_reg(4),
      O => \tmp_data_sel[4]_i_2_n_0\
    );
\tmp_data_sel[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCB8FFFFCCB80000"
    )
        port map (
      I0 => \test_chan_en_reg_n_0_[5]\,
      I1 => s_axi_ctrl_araddr(1),
      I2 => \orx_srx_user_reg_n_0_[5]\,
      I3 => s_axi_ctrl_araddr(0),
      I4 => s_axi_ctrl_araddr(2),
      I5 => \tmp_data_sel[5]_i_2_n_0\,
      O => \tmp_data_sel[5]_i_1_n_0\
    );
\tmp_data_sel[5]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B833B800"
    )
        port map (
      I0 => \orx_srx_vld_reg_n_0_[5]\,
      I1 => s_axi_ctrl_araddr(1),
      I2 => led_reg(5),
      I3 => s_axi_ctrl_araddr(0),
      I4 => rst_post_reg(5),
      O => \tmp_data_sel[5]_i_2_n_0\
    );
\tmp_data_sel[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCB8FFFFCCB80000"
    )
        port map (
      I0 => \test_chan_en_reg_n_0_[6]\,
      I1 => s_axi_ctrl_araddr(1),
      I2 => \orx_srx_user_reg_n_0_[6]\,
      I3 => s_axi_ctrl_araddr(0),
      I4 => s_axi_ctrl_araddr(2),
      I5 => \tmp_data_sel[6]_i_2_n_0\,
      O => \tmp_data_sel[6]_i_1_n_0\
    );
\tmp_data_sel[6]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B833B800"
    )
        port map (
      I0 => \orx_srx_vld_reg_n_0_[6]\,
      I1 => s_axi_ctrl_araddr(1),
      I2 => led_reg(6),
      I3 => s_axi_ctrl_araddr(0),
      I4 => rst_post_reg(6),
      O => \tmp_data_sel[6]_i_2_n_0\
    );
\tmp_data_sel[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00B8FFFF00B80000"
    )
        port map (
      I0 => \test_chan_en_reg_n_0_[7]\,
      I1 => s_axi_ctrl_araddr(1),
      I2 => \orx_srx_user_reg_n_0_[7]\,
      I3 => s_axi_ctrl_araddr(0),
      I4 => s_axi_ctrl_araddr(2),
      I5 => \tmp_data_sel[7]_i_2_n_0\,
      O => \tmp_data_sel[7]_i_1_n_0\
    );
\tmp_data_sel[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B080"
    )
        port map (
      I0 => \orx_srx_vld_reg_n_0_[7]\,
      I1 => s_axi_ctrl_araddr(1),
      I2 => s_axi_ctrl_araddr(0),
      I3 => led_reg(7),
      O => \tmp_data_sel[7]_i_2_n_0\
    );
\tmp_data_sel[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000C808"
    )
        port map (
      I0 => led_reg(8),
      I1 => s_axi_ctrl_araddr(0),
      I2 => s_axi_ctrl_araddr(1),
      I3 => \orx_srx_vld_reg_n_0_[8]\,
      I4 => s_axi_ctrl_araddr(2),
      O => \tmp_data_sel[8]_i_1_n_0\
    );
\tmp_data_sel[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"E500E000"
    )
        port map (
      I0 => s_axi_ctrl_araddr(2),
      I1 => \orx_srx_vld_reg_n_0_[9]\,
      I2 => s_axi_ctrl_araddr(1),
      I3 => s_axi_ctrl_araddr(0),
      I4 => led_reg(9),
      O => \tmp_data_sel[9]_i_1_n_0\
    );
\tmp_data_sel_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel_reg[0]_i_1_n_0\,
      Q => tmp_data_sel(0),
      R => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[0]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \tmp_data_sel[0]_i_2_n_0\,
      I1 => \tmp_data_sel[0]_i_3_n_0\,
      O => \tmp_data_sel_reg[0]_i_1_n_0\,
      S => s_axi_ctrl_araddr(2)
    );
\tmp_data_sel_reg[10]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[10]_i_1_n_0\,
      Q => tmp_data_sel(10),
      S => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[11]_i_1_n_0\,
      Q => tmp_data_sel(11),
      R => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[12]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[12]_i_1_n_0\,
      Q => tmp_data_sel(12),
      S => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[13]_i_1_n_0\,
      Q => tmp_data_sel(13),
      R => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[14]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[14]_i_1_n_0\,
      Q => tmp_data_sel(14),
      S => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[15]_i_1_n_0\,
      Q => tmp_data_sel(15),
      R => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[16]_i_1_n_0\,
      Q => tmp_data_sel(16),
      R => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[17]_i_1_n_0\,
      Q => tmp_data_sel(17),
      R => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[18]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[18]_i_1_n_0\,
      Q => tmp_data_sel(18),
      S => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[19]_i_1_n_0\,
      Q => tmp_data_sel(19),
      R => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel_reg[1]_i_1_n_0\,
      Q => tmp_data_sel(1),
      R => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[1]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \tmp_data_sel[1]_i_2_n_0\,
      I1 => \tmp_data_sel[1]_i_3_n_0\,
      O => \tmp_data_sel_reg[1]_i_1_n_0\,
      S => s_axi_ctrl_araddr(2)
    );
\tmp_data_sel_reg[20]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[20]_i_1_n_0\,
      Q => tmp_data_sel(20),
      S => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[21]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[21]_i_1_n_0\,
      Q => tmp_data_sel(21),
      S => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[22]_i_1_n_0\,
      Q => tmp_data_sel(22),
      R => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[23]_i_1_n_0\,
      Q => tmp_data_sel(23),
      R => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[24]_i_1_n_0\,
      Q => tmp_data_sel(24),
      R => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[25]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[25]_i_1_n_0\,
      Q => tmp_data_sel(25),
      S => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[26]_i_1_n_0\,
      Q => tmp_data_sel(26),
      R => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[27]_i_1_n_0\,
      Q => tmp_data_sel(27),
      R => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[28]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[28]_i_1_n_0\,
      Q => tmp_data_sel(28),
      S => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[29]_i_1_n_0\,
      Q => tmp_data_sel(29),
      R => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel_reg[2]_i_1_n_0\,
      Q => tmp_data_sel(2),
      R => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[2]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \tmp_data_sel[2]_i_2_n_0\,
      I1 => \tmp_data_sel[2]_i_3_n_0\,
      O => \tmp_data_sel_reg[2]_i_1_n_0\,
      S => s_axi_ctrl_araddr(2)
    );
\tmp_data_sel_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[30]_i_1_n_0\,
      Q => tmp_data_sel(30),
      R => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[31]_i_3_n_0\,
      Q => tmp_data_sel(31),
      R => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[3]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel_reg[3]_i_1_n_0\,
      Q => tmp_data_sel(3),
      S => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[3]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \tmp_data_sel[3]_i_2_n_0\,
      I1 => \tmp_data_sel[3]_i_3_n_0\,
      O => \tmp_data_sel_reg[3]_i_1_n_0\,
      S => s_axi_ctrl_araddr(2)
    );
\tmp_data_sel_reg[4]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[4]_i_1_n_0\,
      Q => tmp_data_sel(4),
      S => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[5]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[5]_i_1_n_0\,
      Q => tmp_data_sel(5),
      S => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[6]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[6]_i_1_n_0\,
      Q => tmp_data_sel(6),
      S => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[7]_i_1_n_0\,
      Q => tmp_data_sel(7),
      R => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[8]_i_1_n_0\,
      Q => tmp_data_sel(8),
      R => \tmp_data_sel[31]_i_1_n_0\
    );
\tmp_data_sel_reg[9]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => \tmp_data_sel[31]_i_2_n_0\,
      D => \tmp_data_sel[9]_i_1_n_0\,
      Q => tmp_data_sel(9),
      S => \tmp_data_sel[31]_i_1_n_0\
    );
wr_rd_bit_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"2A"
    )
        port map (
      I0 => wr_rd_bit,
      I1 => \^q\(0),
      I2 => s_axi_ctrl_arvalid,
      O => wr_rd_bit_i_1_n_0
    );
wr_rd_bit_reg: unisim.vcomponents.FDSE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => wr_rd_bit_i_1_n_0,
      Q => wr_rd_bit,
      S => s_axi_ctrl_wready0
    );
\wr_rd_data_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(0),
      Q => wr_rd_data(0),
      R => '0'
    );
\wr_rd_data_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(10),
      Q => wr_rd_data(10),
      R => '0'
    );
\wr_rd_data_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(11),
      Q => wr_rd_data(11),
      R => '0'
    );
\wr_rd_data_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(12),
      Q => wr_rd_data(12),
      R => '0'
    );
\wr_rd_data_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(13),
      Q => wr_rd_data(13),
      R => '0'
    );
\wr_rd_data_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(14),
      Q => wr_rd_data(14),
      R => '0'
    );
\wr_rd_data_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(15),
      Q => wr_rd_data(15),
      R => '0'
    );
\wr_rd_data_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(16),
      Q => wr_rd_data(16),
      R => '0'
    );
\wr_rd_data_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(17),
      Q => wr_rd_data(17),
      R => '0'
    );
\wr_rd_data_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(18),
      Q => wr_rd_data(18),
      R => '0'
    );
\wr_rd_data_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(19),
      Q => wr_rd_data(19),
      R => '0'
    );
\wr_rd_data_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(1),
      Q => wr_rd_data(1),
      R => '0'
    );
\wr_rd_data_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(20),
      Q => wr_rd_data(20),
      R => '0'
    );
\wr_rd_data_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(21),
      Q => wr_rd_data(21),
      R => '0'
    );
\wr_rd_data_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(22),
      Q => wr_rd_data(22),
      R => '0'
    );
\wr_rd_data_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(23),
      Q => wr_rd_data(23),
      R => '0'
    );
\wr_rd_data_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(24),
      Q => wr_rd_data(24),
      R => '0'
    );
\wr_rd_data_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(25),
      Q => wr_rd_data(25),
      R => '0'
    );
\wr_rd_data_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(26),
      Q => wr_rd_data(26),
      R => '0'
    );
\wr_rd_data_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(27),
      Q => wr_rd_data(27),
      R => '0'
    );
\wr_rd_data_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(28),
      Q => wr_rd_data(28),
      R => '0'
    );
\wr_rd_data_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(29),
      Q => wr_rd_data(29),
      R => '0'
    );
\wr_rd_data_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(2),
      Q => wr_rd_data(2),
      R => '0'
    );
\wr_rd_data_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(30),
      Q => wr_rd_data(30),
      R => '0'
    );
\wr_rd_data_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(31),
      Q => wr_rd_data(31),
      R => '0'
    );
\wr_rd_data_reg[32]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_addr(2),
      Q => wr_rd_data(32),
      R => '0'
    );
\wr_rd_data_reg[33]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_addr(3),
      Q => wr_rd_data(33),
      R => '0'
    );
\wr_rd_data_reg[34]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_addr(4),
      Q => wr_rd_data(34),
      R => '0'
    );
\wr_rd_data_reg[35]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_addr(5),
      Q => wr_rd_data(35),
      R => '0'
    );
\wr_rd_data_reg[36]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_addr_reg_n_0_[6]\,
      Q => wr_rd_data(36),
      R => '0'
    );
\wr_rd_data_reg[37]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_addr_reg_n_0_[7]\,
      Q => wr_rd_data(37),
      R => '0'
    );
\wr_rd_data_reg[38]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_addr_reg_n_0_[8]\,
      Q => wr_rd_data(38),
      R => '0'
    );
\wr_rd_data_reg[39]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_addr_reg_n_0_[9]\,
      Q => wr_rd_data(39),
      R => '0'
    );
\wr_rd_data_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(3),
      Q => wr_rd_data(3),
      R => '0'
    );
\wr_rd_data_reg[40]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_addr_reg_n_0_[10]\,
      Q => wr_rd_data(40),
      R => '0'
    );
\wr_rd_data_reg[41]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \mm_addr_reg_n_0_[11]\,
      Q => wr_rd_data(41),
      R => '0'
    );
\wr_rd_data_reg[42]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => wr_rd_bit,
      Q => wr_rd_data(42),
      R => '0'
    );
\wr_rd_data_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(4),
      Q => wr_rd_data(4),
      R => '0'
    );
\wr_rd_data_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(5),
      Q => wr_rd_data(5),
      R => '0'
    );
\wr_rd_data_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(6),
      Q => wr_rd_data(6),
      R => '0'
    );
\wr_rd_data_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(7),
      Q => wr_rd_data(7),
      R => '0'
    );
\wr_rd_data_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(8),
      Q => wr_rd_data(8),
      R => '0'
    );
\wr_rd_data_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => mm_wr_data(9),
      Q => wr_rd_data(9),
      R => '0'
    );
wr_rd_vld_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E0"
    )
        port map (
      I0 => \mm_addr_reg_n_0_[11]\,
      I1 => \mm_addr_reg_n_0_[10]\,
      I2 => mm_wr_rd_en,
      O => wr_rd_vld_i_1_n_0
    );
wr_rd_vld_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => wr_rd_vld_i_1_n_0,
      Q => wr_rd_vld,
      R => '0'
    );
xpm_array_chan_sel: entity work.\dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1\
     port map (
      dest_clk => pre_clk,
      dest_out(7 downto 0) => chan_num(7 downto 0),
      src_clk => '0',
      src_in(7) => \test_chan_en_reg_n_0_[7]\,
      src_in(6) => \test_chan_en_reg_n_0_[6]\,
      src_in(5) => \test_chan_en_reg_n_0_[5]\,
      src_in(4) => \test_chan_en_reg_n_0_[4]\,
      src_in(3) => \test_chan_en_reg_n_0_[3]\,
      src_in(2) => \test_chan_en_reg_n_0_[2]\,
      src_in(1) => \test_chan_en_reg_n_0_[1]\,
      src_in(0) => \test_chan_en_reg_n_0_[0]\
    );
xpm_array_rst_post: entity work.dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single
     port map (
      dest_clk => s_axi_ctrl_aclk,
      dest_out(6 downto 0) => rst_post_reg(6 downto 0),
      src_clk => '0',
      src_in(6 downto 5) => \^src_in\(4 downto 3),
      src_in(4 downto 0) => \^src_in\(4 downto 0)
    );
xpm_array_srx_cfg: entity work.\dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1__2\
     port map (
      dest_clk => pre_clk,
      dest_out(7 downto 0) => srx_cfg_user(7 downto 0),
      src_clk => '0',
      src_in(7) => \orx_srx_user_reg_n_0_[7]\,
      src_in(6) => \orx_srx_user_reg_n_0_[6]\,
      src_in(5) => \orx_srx_user_reg_n_0_[5]\,
      src_in(4) => \orx_srx_user_reg_n_0_[4]\,
      src_in(3) => \orx_srx_user_reg_n_0_[3]\,
      src_in(2) => \orx_srx_user_reg_n_0_[2]\,
      src_in(1) => \orx_srx_user_reg_n_0_[1]\,
      src_in(0) => \orx_srx_user_reg_n_0_[0]\
    );
xpm_array_test_mode: entity work.\dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized2\
     port map (
      dest_clk => pre_clk,
      dest_out(3 downto 0) => test_valid(3 downto 0),
      src_clk => '0',
      src_in(3) => \test_mode_en_reg_n_0_[3]\,
      src_in(2) => \test_mode_en_reg_n_0_[2]\,
      src_in(1) => \test_mode_en_reg_n_0_[1]\,
      src_in(0) => \test_mode_en_reg_n_0_[0]\
    );
xpm_async_rst_cfr: entity work.\dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__1\
     port map (
      dest_arst => \^src_in\(0),
      dest_clk => pre_clk,
      src_arst => \rst_reg_reg_n_0_[0]\
    );
xpm_async_rst_cpg: entity work.\dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__2\
     port map (
      dest_arst => \^src_in\(1),
      dest_clk => pre_clk,
      src_arst => cpg_rstn
    );
xpm_async_rst_dpd: entity work.\dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__3\
     port map (
      dest_arst => \^src_in\(2),
      dest_clk => pre_clk,
      src_arst => dpd_rstn
    );
xpm_recv_en: entity work.dpd_jesd_s_axi_lite_0_0_xpm_cdc_single
     port map (
      dest_clk => pre_clk,
      dest_out => recv_en,
      src_clk => '0',
      src_in => orx_recv_en
    );
xpm_srx_vld: entity work.\dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized0\
     port map (
      dest_clk => pre_clk,
      dest_out(15 downto 0) => srx_cfg_vld(15 downto 0),
      src_clk => '0',
      src_in(15) => \orx_srx_vld_reg_n_0_[15]\,
      src_in(14) => \orx_srx_vld_reg_n_0_[14]\,
      src_in(13) => \orx_srx_vld_reg_n_0_[13]\,
      src_in(12) => \orx_srx_vld_reg_n_0_[12]\,
      src_in(11) => \orx_srx_vld_reg_n_0_[11]\,
      src_in(10) => \orx_srx_vld_reg_n_0_[10]\,
      src_in(9) => \orx_srx_vld_reg_n_0_[9]\,
      src_in(8) => \orx_srx_vld_reg_n_0_[8]\,
      src_in(7) => \orx_srx_vld_reg_n_0_[7]\,
      src_in(6) => \orx_srx_vld_reg_n_0_[6]\,
      src_in(5) => \orx_srx_vld_reg_n_0_[5]\,
      src_in(4) => \orx_srx_vld_reg_n_0_[4]\,
      src_in(3) => \orx_srx_vld_reg_n_0_[3]\,
      src_in(2) => \orx_srx_vld_reg_n_0_[2]\,
      src_in(1) => \orx_srx_vld_reg_n_0_[1]\,
      src_in(0) => \orx_srx_vld_reg_n_0_[0]\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_s_axi_lite_0_0 is
  port (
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
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of dpd_jesd_s_axi_lite_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of dpd_jesd_s_axi_lite_0_0 : entity is "dpd_jesd_s_axi_lite_0_0,s_axi_lite,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of dpd_jesd_s_axi_lite_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of dpd_jesd_s_axi_lite_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of dpd_jesd_s_axi_lite_0_0 : entity is "s_axi_lite,Vivado 2019.2";
end dpd_jesd_s_axi_lite_0_0;

architecture STRUCTURE of dpd_jesd_s_axi_lite_0_0 is
  signal \<const0>\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of cfr_resetn : signal is "xilinx.com:signal:reset:1.0 cfr_resetn RST";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of cfr_resetn : signal is "XIL_INTERFACENAME cfr_resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of cpg_resetn : signal is "xilinx.com:signal:reset:1.0 cpg_resetn RST";
  attribute X_INTERFACE_PARAMETER of cpg_resetn : signal is "XIL_INTERFACENAME cpg_resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of dpd_resetn : signal is "xilinx.com:signal:reset:1.0 dpd_resetn RST";
  attribute X_INTERFACE_PARAMETER of dpd_resetn : signal is "XIL_INTERFACENAME dpd_resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of jesd_rx_resetn : signal is "xilinx.com:signal:reset:1.0 jesd_rx_resetn RST";
  attribute X_INTERFACE_PARAMETER of jesd_rx_resetn : signal is "XIL_INTERFACENAME jesd_rx_resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of jesd_tx_resetn : signal is "xilinx.com:signal:reset:1.0 jesd_tx_resetn RST";
  attribute X_INTERFACE_PARAMETER of jesd_tx_resetn : signal is "XIL_INTERFACENAME jesd_tx_resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of pre_clk : signal is "xilinx.com:signal:clock:1.0 pre_clk CLK";
  attribute X_INTERFACE_PARAMETER of pre_clk : signal is "XIL_INTERFACENAME pre_clk, FREQ_HZ 491520000, PHASE 0.0, CLK_DOMAIN dpd_jesd_clk_wiz_1_0_clk_122M, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_ctrl_aclk : signal is "xilinx.com:signal:clock:1.0 s_axi_ctrl_aclk CLK";
  attribute X_INTERFACE_PARAMETER of s_axi_ctrl_aclk : signal is "XIL_INTERFACENAME s_axi_ctrl_aclk, ASSOCIATED_BUSIF s_axi_ctrl, ASSOCIATED_RESET s_axi_ctrl_aresetn, FREQ_HZ 200000000, PHASE 0.0, CLK_DOMAIN dpd_jesd_clk_wiz_0_0_clk_srst_out, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_ctrl_aresetn : signal is "xilinx.com:signal:reset:1.0 s_axi_ctrl_aresetn RST";
  attribute X_INTERFACE_PARAMETER of s_axi_ctrl_aresetn : signal is "XIL_INTERFACENAME s_axi_ctrl_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_ctrl_arready : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl ARREADY";
  attribute X_INTERFACE_INFO of s_axi_ctrl_arvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl ARVALID";
  attribute X_INTERFACE_INFO of s_axi_ctrl_awready : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl AWREADY";
  attribute X_INTERFACE_INFO of s_axi_ctrl_awvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl AWVALID";
  attribute X_INTERFACE_INFO of s_axi_ctrl_bready : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl BREADY";
  attribute X_INTERFACE_INFO of s_axi_ctrl_bvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl BVALID";
  attribute X_INTERFACE_INFO of s_axi_ctrl_rready : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl RREADY";
  attribute X_INTERFACE_INFO of s_axi_ctrl_rvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl RVALID";
  attribute X_INTERFACE_INFO of s_axi_ctrl_wready : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl WREADY";
  attribute X_INTERFACE_INFO of s_axi_ctrl_wvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl WVALID";
  attribute X_INTERFACE_INFO of s_axi_ctrl_araddr : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl ARADDR";
  attribute X_INTERFACE_INFO of s_axi_ctrl_awaddr : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl AWADDR";
  attribute X_INTERFACE_INFO of s_axi_ctrl_bresp : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl BRESP";
  attribute X_INTERFACE_INFO of s_axi_ctrl_rdata : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl RDATA";
  attribute X_INTERFACE_INFO of s_axi_ctrl_rresp : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl RRESP";
  attribute X_INTERFACE_PARAMETER of s_axi_ctrl_rresp : signal is "XIL_INTERFACENAME s_axi_ctrl, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 200000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 0, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN dpd_jesd_clk_wiz_0_0_clk_srst_out, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_ctrl_wdata : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl WDATA";
begin
  s_axi_ctrl_bresp(1) <= \<const0>\;
  s_axi_ctrl_bresp(0) <= \<const0>\;
  s_axi_ctrl_rresp(1) <= \<const0>\;
  s_axi_ctrl_rresp(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.dpd_jesd_s_axi_lite_0_0_s_axi_lite
     port map (
      Q(0) => s_axi_ctrl_arready,
      chan_num(7 downto 0) => chan_num(7 downto 0),
      led_test(1 downto 0) => led_test(1 downto 0),
      pre_clk => pre_clk,
      rd_data(31 downto 0) => rd_data(31 downto 0),
      rd_vld => rd_vld,
      recv_en => recv_en,
      s_axi_ctrl_aclk => s_axi_ctrl_aclk,
      s_axi_ctrl_araddr(9 downto 0) => s_axi_ctrl_araddr(11 downto 2),
      s_axi_ctrl_aresetn => s_axi_ctrl_aresetn,
      s_axi_ctrl_arvalid => s_axi_ctrl_arvalid,
      s_axi_ctrl_awaddr(9 downto 0) => s_axi_ctrl_awaddr(11 downto 2),
      s_axi_ctrl_awready => s_axi_ctrl_awready,
      s_axi_ctrl_awvalid => s_axi_ctrl_awvalid,
      s_axi_ctrl_bready => s_axi_ctrl_bready,
      s_axi_ctrl_bvalid => s_axi_ctrl_bvalid,
      s_axi_ctrl_rdata(31 downto 0) => s_axi_ctrl_rdata(31 downto 0),
      s_axi_ctrl_rready => s_axi_ctrl_rready,
      s_axi_ctrl_rvalid_reg_0 => s_axi_ctrl_rvalid,
      s_axi_ctrl_wdata(31 downto 0) => s_axi_ctrl_wdata(31 downto 0),
      s_axi_ctrl_wready_reg_0 => s_axi_ctrl_wready,
      s_axi_ctrl_wvalid => s_axi_ctrl_wvalid,
      src_in(4) => jesd_rx_resetn,
      src_in(3) => jesd_tx_resetn,
      src_in(2) => dpd_resetn,
      src_in(1) => cpg_resetn,
      src_in(0) => cfr_resetn,
      srx_cfg_user(7 downto 0) => srx_cfg_user(7 downto 0),
      srx_cfg_vld(15 downto 0) => srx_cfg_vld(15 downto 0),
      test_valid(3 downto 0) => test_valid(3 downto 0),
      wr_rd_data(42 downto 0) => wr_rd_data(42 downto 0),
      wr_rd_vld => wr_rd_vld
    );
end STRUCTURE;
