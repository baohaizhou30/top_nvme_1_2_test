-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
-- Date        : Fri Mar 27 10:36:49 2026
-- Host        : DESKTOP-I7GOOLL running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               E:/9026fpga/top_nvme/top/ordu_top.srcs/sources_1/bd/dpd_jesd/ip/dpd_jesd_dfe_gain_ctrl_0_0/dpd_jesd_dfe_gain_ctrl_0_0_sim_netlist.vhdl
-- Design      : dpd_jesd_dfe_gain_ctrl_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xczu9cg-ffvc900-2-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_mm2s is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    m_axis_tdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    m_axis_tvalid : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axis_tready : in STD_LOGIC_VECTOR ( 3 downto 0 );
    stream_mode : in STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_mm2s : entity is "dfe_reg_mm2s";
  attribute c_addr_width : integer;
  attribute c_addr_width of dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_mm2s : entity is 32;
  attribute c_data_width : integer;
  attribute c_data_width of dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_mm2s : entity is 32;
  attribute c_n_regs : integer;
  attribute c_n_regs of dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_mm2s : entity is 4;
end dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_mm2s;

architecture STRUCTURE of dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_mm2s is
  signal \<const0>\ : STD_LOGIC;
  signal \FSM_sequential_wstate[1]_i_1_n_0\ : STD_LOGIC;
  signal addr : STD_LOGIC;
  signal aresetn_d : STD_LOGIC;
  signal \m_axis_tdata[127]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tdata[31]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tdata[63]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tdata[95]_i_1_n_0\ : STD_LOGIC;
  signal \^m_axis_tvalid\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \m_axis_tvalid_i[0]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tvalid_i[1]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tvalid_i[2]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tvalid_i[3]_i_1_n_0\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal p_2_in : STD_LOGIC;
  signal p_3_out : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal p_4_in : STD_LOGIC;
  signal p_6_in : STD_LOGIC;
  signal reg_enable : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \reg_enable_reg_n_0_[0]\ : STD_LOGIC;
  signal \^s_axi_awready\ : STD_LOGIC;
  signal s_axi_awready_i_i_1_n_0 : STD_LOGIC;
  signal s_axi_awready_i_i_2_n_0 : STD_LOGIC;
  signal \^s_axi_bvalid\ : STD_LOGIC;
  signal s_axi_bvalid_i_i_1_n_0 : STD_LOGIC;
  signal \^s_axi_wready\ : STD_LOGIC;
  signal s_axi_wready_i_i_1_n_0 : STD_LOGIC;
  signal wstate : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \wstate__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_wstate[0]_i_1\ : label is "soft_lutpair64";
  attribute SOFT_HLUTNM of \FSM_sequential_wstate[1]_i_2\ : label is "soft_lutpair64";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_wstate_reg[0]\ : label is "decode_state:01,data_state:10,resp_state:11,addr_state:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_wstate_reg[1]\ : label is "decode_state:01,data_state:10,resp_state:11,addr_state:00";
begin
  m_axis_tvalid(3 downto 0) <= \^m_axis_tvalid\(3 downto 0);
  s_axi_awready <= \^s_axi_awready\;
  s_axi_bresp(1) <= \<const0>\;
  s_axi_bresp(0) <= \<const0>\;
  s_axi_bvalid <= \^s_axi_bvalid\;
  s_axi_wready <= \^s_axi_wready\;
\FSM_sequential_wstate[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"07"
    )
        port map (
      I0 => s_axi_bready,
      I1 => wstate(1),
      I2 => wstate(0),
      O => \wstate__0\(0)
    );
\FSM_sequential_wstate[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAFFF0CC"
    )
        port map (
      I0 => s_axi_bready,
      I1 => s_axi_awvalid,
      I2 => s_axi_wvalid,
      I3 => wstate(1),
      I4 => wstate(0),
      O => \FSM_sequential_wstate[1]_i_1_n_0\
    );
\FSM_sequential_wstate[1]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"34"
    )
        port map (
      I0 => s_axi_bready,
      I1 => wstate(1),
      I2 => wstate(0),
      O => \wstate__0\(1)
    );
\FSM_sequential_wstate_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \FSM_sequential_wstate[1]_i_1_n_0\,
      D => \wstate__0\(0),
      Q => wstate(0),
      R => s_axi_awready_i_i_1_n_0
    );
\FSM_sequential_wstate_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \FSM_sequential_wstate[1]_i_1_n_0\,
      D => \wstate__0\(1),
      Q => wstate(1),
      R => s_axi_awready_i_i_1_n_0
    );
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
\addr[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => wstate(1),
      I1 => s_axi_awvalid,
      I2 => wstate(0),
      O => addr
    );
\addr_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => addr,
      D => s_axi_awaddr(2),
      Q => p_0_in(0),
      R => '0'
    );
\addr_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => addr,
      D => s_axi_awaddr(3),
      Q => p_0_in(1),
      R => '0'
    );
aresetn_d_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => aresetn,
      Q => aresetn_d,
      R => '0'
    );
\m_axis_tdata[127]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => wstate(0),
      I1 => wstate(1),
      I2 => s_axi_wvalid,
      I3 => p_6_in,
      O => \m_axis_tdata[127]_i_1_n_0\
    );
\m_axis_tdata[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => wstate(0),
      I1 => wstate(1),
      I2 => s_axi_wvalid,
      I3 => \reg_enable_reg_n_0_[0]\,
      O => \m_axis_tdata[31]_i_1_n_0\
    );
\m_axis_tdata[63]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => wstate(0),
      I1 => wstate(1),
      I2 => s_axi_wvalid,
      I3 => p_2_in,
      O => \m_axis_tdata[63]_i_1_n_0\
    );
\m_axis_tdata[95]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => wstate(0),
      I1 => wstate(1),
      I2 => s_axi_wvalid,
      I3 => p_4_in,
      O => \m_axis_tdata[95]_i_1_n_0\
    );
\m_axis_tdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(0),
      Q => m_axis_tdata(0),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[100]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(4),
      Q => m_axis_tdata(100),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[101]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(5),
      Q => m_axis_tdata(101),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[102]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(6),
      Q => m_axis_tdata(102),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[103]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(7),
      Q => m_axis_tdata(103),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[104]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(8),
      Q => m_axis_tdata(104),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[105]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(9),
      Q => m_axis_tdata(105),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[106]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(10),
      Q => m_axis_tdata(106),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[107]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(11),
      Q => m_axis_tdata(107),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[108]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(12),
      Q => m_axis_tdata(108),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[109]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(13),
      Q => m_axis_tdata(109),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(10),
      Q => m_axis_tdata(10),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[110]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(14),
      Q => m_axis_tdata(110),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[111]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(15),
      Q => m_axis_tdata(111),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[112]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(16),
      Q => m_axis_tdata(112),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[113]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(17),
      Q => m_axis_tdata(113),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[114]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(18),
      Q => m_axis_tdata(114),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[115]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(19),
      Q => m_axis_tdata(115),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[116]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(20),
      Q => m_axis_tdata(116),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[117]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(21),
      Q => m_axis_tdata(117),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[118]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(22),
      Q => m_axis_tdata(118),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[119]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(23),
      Q => m_axis_tdata(119),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(11),
      Q => m_axis_tdata(11),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[120]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(24),
      Q => m_axis_tdata(120),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[121]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(25),
      Q => m_axis_tdata(121),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[122]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(26),
      Q => m_axis_tdata(122),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[123]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(27),
      Q => m_axis_tdata(123),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[124]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(28),
      Q => m_axis_tdata(124),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[125]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(29),
      Q => m_axis_tdata(125),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[126]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(30),
      Q => m_axis_tdata(126),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[127]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(31),
      Q => m_axis_tdata(127),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(12),
      Q => m_axis_tdata(12),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(13),
      Q => m_axis_tdata(13),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(14),
      Q => m_axis_tdata(14),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(15),
      Q => m_axis_tdata(15),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(16),
      Q => m_axis_tdata(16),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(17),
      Q => m_axis_tdata(17),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(18),
      Q => m_axis_tdata(18),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(19),
      Q => m_axis_tdata(19),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(1),
      Q => m_axis_tdata(1),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(20),
      Q => m_axis_tdata(20),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(21),
      Q => m_axis_tdata(21),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(22),
      Q => m_axis_tdata(22),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(23),
      Q => m_axis_tdata(23),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(24),
      Q => m_axis_tdata(24),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(25),
      Q => m_axis_tdata(25),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(26),
      Q => m_axis_tdata(26),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(27),
      Q => m_axis_tdata(27),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(28),
      Q => m_axis_tdata(28),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(29),
      Q => m_axis_tdata(29),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(2),
      Q => m_axis_tdata(2),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(30),
      Q => m_axis_tdata(30),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(31),
      Q => m_axis_tdata(31),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[32]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(0),
      Q => m_axis_tdata(32),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[33]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(1),
      Q => m_axis_tdata(33),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[34]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(2),
      Q => m_axis_tdata(34),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[35]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(3),
      Q => m_axis_tdata(35),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[36]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(4),
      Q => m_axis_tdata(36),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[37]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(5),
      Q => m_axis_tdata(37),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[38]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(6),
      Q => m_axis_tdata(38),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[39]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(7),
      Q => m_axis_tdata(39),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(3),
      Q => m_axis_tdata(3),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[40]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(8),
      Q => m_axis_tdata(40),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[41]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(9),
      Q => m_axis_tdata(41),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[42]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(10),
      Q => m_axis_tdata(42),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[43]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(11),
      Q => m_axis_tdata(43),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[44]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(12),
      Q => m_axis_tdata(44),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[45]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(13),
      Q => m_axis_tdata(45),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[46]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(14),
      Q => m_axis_tdata(46),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[47]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(15),
      Q => m_axis_tdata(47),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[48]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(16),
      Q => m_axis_tdata(48),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[49]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(17),
      Q => m_axis_tdata(49),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(4),
      Q => m_axis_tdata(4),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[50]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(18),
      Q => m_axis_tdata(50),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[51]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(19),
      Q => m_axis_tdata(51),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[52]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(20),
      Q => m_axis_tdata(52),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[53]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(21),
      Q => m_axis_tdata(53),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[54]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(22),
      Q => m_axis_tdata(54),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[55]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(23),
      Q => m_axis_tdata(55),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[56]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(24),
      Q => m_axis_tdata(56),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[57]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(25),
      Q => m_axis_tdata(57),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[58]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(26),
      Q => m_axis_tdata(58),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[59]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(27),
      Q => m_axis_tdata(59),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(5),
      Q => m_axis_tdata(5),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[60]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(28),
      Q => m_axis_tdata(60),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[61]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(29),
      Q => m_axis_tdata(61),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[62]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(30),
      Q => m_axis_tdata(62),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[63]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[63]_i_1_n_0\,
      D => s_axi_wdata(31),
      Q => m_axis_tdata(63),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[64]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(0),
      Q => m_axis_tdata(64),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[65]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(1),
      Q => m_axis_tdata(65),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[66]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(2),
      Q => m_axis_tdata(66),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[67]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(3),
      Q => m_axis_tdata(67),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[68]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(4),
      Q => m_axis_tdata(68),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[69]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(5),
      Q => m_axis_tdata(69),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(6),
      Q => m_axis_tdata(6),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[70]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(6),
      Q => m_axis_tdata(70),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[71]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(7),
      Q => m_axis_tdata(71),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[72]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(8),
      Q => m_axis_tdata(72),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[73]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(9),
      Q => m_axis_tdata(73),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[74]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(10),
      Q => m_axis_tdata(74),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[75]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(11),
      Q => m_axis_tdata(75),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[76]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(12),
      Q => m_axis_tdata(76),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[77]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(13),
      Q => m_axis_tdata(77),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[78]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(14),
      Q => m_axis_tdata(78),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[79]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(15),
      Q => m_axis_tdata(79),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(7),
      Q => m_axis_tdata(7),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[80]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(16),
      Q => m_axis_tdata(80),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[81]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(17),
      Q => m_axis_tdata(81),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[82]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(18),
      Q => m_axis_tdata(82),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[83]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(19),
      Q => m_axis_tdata(83),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[84]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(20),
      Q => m_axis_tdata(84),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[85]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(21),
      Q => m_axis_tdata(85),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[86]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(22),
      Q => m_axis_tdata(86),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[87]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(23),
      Q => m_axis_tdata(87),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[88]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(24),
      Q => m_axis_tdata(88),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[89]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(25),
      Q => m_axis_tdata(89),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(8),
      Q => m_axis_tdata(8),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[90]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(26),
      Q => m_axis_tdata(90),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[91]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(27),
      Q => m_axis_tdata(91),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[92]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(28),
      Q => m_axis_tdata(92),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[93]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(29),
      Q => m_axis_tdata(93),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[94]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(30),
      Q => m_axis_tdata(94),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[95]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[95]_i_1_n_0\,
      D => s_axi_wdata(31),
      Q => m_axis_tdata(95),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[96]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(0),
      Q => m_axis_tdata(96),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[97]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(1),
      Q => m_axis_tdata(97),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[98]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(2),
      Q => m_axis_tdata(98),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[99]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[127]_i_1_n_0\,
      D => s_axi_wdata(3),
      Q => m_axis_tdata(99),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => s_axi_wdata(9),
      Q => m_axis_tdata(9),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tvalid_i[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF4F"
    )
        port map (
      I0 => m_axis_tready(0),
      I1 => \^m_axis_tvalid\(0),
      I2 => stream_mode(0),
      I3 => \m_axis_tdata[31]_i_1_n_0\,
      O => \m_axis_tvalid_i[0]_i_1_n_0\
    );
\m_axis_tvalid_i[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF4F"
    )
        port map (
      I0 => m_axis_tready(1),
      I1 => \^m_axis_tvalid\(1),
      I2 => stream_mode(1),
      I3 => \m_axis_tdata[63]_i_1_n_0\,
      O => \m_axis_tvalid_i[1]_i_1_n_0\
    );
\m_axis_tvalid_i[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF4F"
    )
        port map (
      I0 => m_axis_tready(2),
      I1 => \^m_axis_tvalid\(2),
      I2 => stream_mode(2),
      I3 => \m_axis_tdata[95]_i_1_n_0\,
      O => \m_axis_tvalid_i[2]_i_1_n_0\
    );
\m_axis_tvalid_i[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF4F"
    )
        port map (
      I0 => m_axis_tready(3),
      I1 => \^m_axis_tvalid\(3),
      I2 => stream_mode(3),
      I3 => \m_axis_tdata[127]_i_1_n_0\,
      O => \m_axis_tvalid_i[3]_i_1_n_0\
    );
\m_axis_tvalid_i_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \m_axis_tvalid_i[0]_i_1_n_0\,
      Q => \^m_axis_tvalid\(0),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tvalid_i_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \m_axis_tvalid_i[1]_i_1_n_0\,
      Q => \^m_axis_tvalid\(1),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tvalid_i_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \m_axis_tvalid_i[2]_i_1_n_0\,
      Q => \^m_axis_tvalid\(2),
      R => s_axi_awready_i_i_1_n_0
    );
\m_axis_tvalid_i_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \m_axis_tvalid_i[3]_i_1_n_0\,
      Q => \^m_axis_tvalid\(3),
      R => s_axi_awready_i_i_1_n_0
    );
\reg_enable[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"11011111"
    )
        port map (
      I0 => p_0_in(1),
      I1 => p_0_in(0),
      I2 => stream_mode(0),
      I3 => m_axis_tready(0),
      I4 => \^m_axis_tvalid\(0),
      O => reg_enable(0)
    );
\reg_enable[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"44044444"
    )
        port map (
      I0 => p_0_in(1),
      I1 => p_0_in(0),
      I2 => stream_mode(1),
      I3 => m_axis_tready(1),
      I4 => \^m_axis_tvalid\(1),
      O => reg_enable(1)
    );
\reg_enable[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"44044444"
    )
        port map (
      I0 => p_0_in(0),
      I1 => p_0_in(1),
      I2 => stream_mode(2),
      I3 => m_axis_tready(2),
      I4 => \^m_axis_tvalid\(2),
      O => p_3_out(2)
    );
\reg_enable[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88088888"
    )
        port map (
      I0 => p_0_in(1),
      I1 => p_0_in(0),
      I2 => stream_mode(3),
      I3 => m_axis_tready(3),
      I4 => \^m_axis_tvalid\(3),
      O => p_3_out(3)
    );
\reg_enable_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => reg_enable(0),
      Q => \reg_enable_reg_n_0_[0]\,
      R => s_axi_awready_i_i_1_n_0
    );
\reg_enable_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => reg_enable(1),
      Q => p_2_in,
      R => s_axi_awready_i_i_1_n_0
    );
\reg_enable_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => p_3_out(2),
      Q => p_4_in,
      R => s_axi_awready_i_i_1_n_0
    );
\reg_enable_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => p_3_out(3),
      Q => p_6_in,
      R => s_axi_awready_i_i_1_n_0
    );
s_axi_awready_i_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn_d,
      O => s_axi_awready_i_i_1_n_0
    );
s_axi_awready_i_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF222222F2222222"
    )
        port map (
      I0 => \^s_axi_awready\,
      I1 => s_axi_awvalid,
      I2 => s_axi_wvalid,
      I3 => wstate(1),
      I4 => s_axi_bready,
      I5 => wstate(0),
      O => s_axi_awready_i_i_2_n_0
    );
s_axi_awready_i_reg: unisim.vcomponents.FDSE
     port map (
      C => aclk,
      CE => '1',
      D => s_axi_awready_i_i_2_n_0,
      Q => \^s_axi_awready\,
      S => s_axi_awready_i_i_1_n_0
    );
s_axi_bvalid_i_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"4F444444"
    )
        port map (
      I0 => s_axi_bready,
      I1 => \^s_axi_bvalid\,
      I2 => wstate(0),
      I3 => wstate(1),
      I4 => s_axi_wvalid,
      O => s_axi_bvalid_i_i_1_n_0
    );
s_axi_bvalid_i_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => s_axi_bvalid_i_i_1_n_0,
      Q => \^s_axi_bvalid\,
      R => s_axi_awready_i_i_1_n_0
    );
s_axi_wready_i_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4F44"
    )
        port map (
      I0 => s_axi_wvalid,
      I1 => \^s_axi_wready\,
      I2 => wstate(1),
      I3 => wstate(0),
      O => s_axi_wready_i_i_1_n_0
    );
s_axi_wready_i_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => s_axi_wready_i_i_1_n_0,
      Q => \^s_axi_wready\,
      R => s_axi_awready_i_i_1_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_s2mm is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axis_tdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    s_axis_tvalid : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axis_tready : out STD_LOGIC_VECTOR ( 3 downto 0 );
    stream_mode : in STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_s2mm : entity is "dfe_reg_s2mm";
  attribute c_addr_width : integer;
  attribute c_addr_width of dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_s2mm : entity is 32;
  attribute c_data_width : integer;
  attribute c_data_width of dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_s2mm : entity is 32;
  attribute c_n_regs : integer;
  attribute c_n_regs of dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_s2mm : entity is 4;
end dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_s2mm;

architecture STRUCTURE of dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_s2mm is
  signal \<const0>\ : STD_LOGIC;
  signal \FSM_sequential_rstate[1]_i_1_n_0\ : STD_LOGIC;
  signal addr : STD_LOGIC;
  signal aresetn_d : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \p_0_in__0\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal p_2_in : STD_LOGIC;
  signal p_3_out : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal p_4_in : STD_LOGIC;
  signal reg_enable : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \reg_enable_reg_n_0_[0]\ : STD_LOGIC;
  signal \reg_enable_reg_n_0_[3]\ : STD_LOGIC;
  signal rstate : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \rstate__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \^s_axi_arready\ : STD_LOGIC;
  signal s_axi_arready_i_i_1_n_0 : STD_LOGIC;
  signal s_axi_arready_i_i_2_n_0 : STD_LOGIC;
  signal \s_axi_rdata[31]_i_1_n_0\ : STD_LOGIC;
  signal \^s_axi_rvalid\ : STD_LOGIC;
  signal s_axi_rvalid_i_i_1_n_0 : STD_LOGIC;
  signal \^s_axis_tready\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \s_axis_tready_i[0]_i_1_n_0\ : STD_LOGIC;
  signal \s_axis_tready_i[1]_i_1_n_0\ : STD_LOGIC;
  signal \s_axis_tready_i[2]_i_1_n_0\ : STD_LOGIC;
  signal \s_axis_tready_i[3]_i_1_n_0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_rstate[0]_i_1\ : label is "soft_lutpair65";
  attribute SOFT_HLUTNM of \FSM_sequential_rstate[1]_i_2\ : label is "soft_lutpair65";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_rstate_reg[0]\ : label is "decode_state:01,data_state:10,resp_state:11,addr_state:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_rstate_reg[1]\ : label is "decode_state:01,data_state:10,resp_state:11,addr_state:00";
begin
  s_axi_arready <= \^s_axi_arready\;
  s_axi_rresp(1) <= \<const0>\;
  s_axi_rresp(0) <= \<const0>\;
  s_axi_rvalid <= \^s_axi_rvalid\;
  s_axis_tready(3 downto 0) <= \^s_axis_tready\(3 downto 0);
\FSM_sequential_rstate[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"15"
    )
        port map (
      I0 => rstate(0),
      I1 => s_axi_rready,
      I2 => rstate(1),
      O => \rstate__0\(0)
    );
\FSM_sequential_rstate[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE5E"
    )
        port map (
      I0 => rstate(0),
      I1 => s_axi_arvalid,
      I2 => rstate(1),
      I3 => s_axi_rready,
      O => \FSM_sequential_rstate[1]_i_1_n_0\
    );
\FSM_sequential_rstate[1]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"26"
    )
        port map (
      I0 => rstate(0),
      I1 => rstate(1),
      I2 => s_axi_rready,
      O => \rstate__0\(1)
    );
\FSM_sequential_rstate_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \FSM_sequential_rstate[1]_i_1_n_0\,
      D => \rstate__0\(0),
      Q => rstate(0),
      R => s_axi_arready_i_i_1_n_0
    );
\FSM_sequential_rstate_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \FSM_sequential_rstate[1]_i_1_n_0\,
      D => \rstate__0\(1),
      Q => rstate(1),
      R => s_axi_arready_i_i_1_n_0
    );
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
\addr[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => s_axi_arvalid,
      I1 => rstate(0),
      I2 => rstate(1),
      O => addr
    );
\addr_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => addr,
      D => s_axi_araddr(2),
      Q => p_0_in(0),
      R => '0'
    );
\addr_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => addr,
      D => s_axi_araddr(3),
      Q => p_0_in(1),
      R => '0'
    );
aresetn_d_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => aresetn,
      Q => aresetn_d,
      R => '0'
    );
\reg_enable[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"000B"
    )
        port map (
      I0 => s_axis_tvalid(0),
      I1 => stream_mode(0),
      I2 => p_0_in(0),
      I3 => p_0_in(1),
      O => reg_enable(0)
    );
\reg_enable[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4500"
    )
        port map (
      I0 => p_0_in(1),
      I1 => s_axis_tvalid(1),
      I2 => stream_mode(1),
      I3 => p_0_in(0),
      O => reg_enable(1)
    );
\reg_enable[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4500"
    )
        port map (
      I0 => p_0_in(0),
      I1 => s_axis_tvalid(2),
      I2 => stream_mode(2),
      I3 => p_0_in(1),
      O => p_3_out(2)
    );
\reg_enable[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8088"
    )
        port map (
      I0 => p_0_in(1),
      I1 => p_0_in(0),
      I2 => s_axis_tvalid(3),
      I3 => stream_mode(3),
      O => p_3_out(3)
    );
\reg_enable_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => reg_enable(0),
      Q => \reg_enable_reg_n_0_[0]\,
      R => s_axi_arready_i_i_1_n_0
    );
\reg_enable_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => reg_enable(1),
      Q => p_2_in,
      R => s_axi_arready_i_i_1_n_0
    );
\reg_enable_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => p_3_out(2),
      Q => p_4_in,
      R => s_axi_arready_i_i_1_n_0
    );
\reg_enable_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => p_3_out(3),
      Q => \reg_enable_reg_n_0_[3]\,
      R => s_axi_arready_i_i_1_n_0
    );
s_axi_arready_i_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn_d,
      O => s_axi_arready_i_i_1_n_0
    );
s_axi_arready_i_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F444"
    )
        port map (
      I0 => s_axi_arvalid,
      I1 => \^s_axi_arready\,
      I2 => s_axi_rready,
      I3 => rstate(1),
      O => s_axi_arready_i_i_2_n_0
    );
s_axi_arready_i_reg: unisim.vcomponents.FDSE
     port map (
      C => aclk,
      CE => '1',
      D => s_axi_arready_i_i_2_n_0,
      Q => \^s_axi_arready\,
      S => s_axi_arready_i_i_1_n_0
    );
\s_axi_rdata[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(96),
      I1 => s_axis_tdata(32),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(64),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(0),
      O => \p_0_in__0\(0)
    );
\s_axi_rdata[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(106),
      I1 => s_axis_tdata(42),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(74),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(10),
      O => \p_0_in__0\(10)
    );
\s_axi_rdata[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(107),
      I1 => s_axis_tdata(43),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(75),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(11),
      O => \p_0_in__0\(11)
    );
\s_axi_rdata[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(108),
      I1 => s_axis_tdata(44),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(76),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(12),
      O => \p_0_in__0\(12)
    );
\s_axi_rdata[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(109),
      I1 => s_axis_tdata(45),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(77),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(13),
      O => \p_0_in__0\(13)
    );
\s_axi_rdata[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(110),
      I1 => s_axis_tdata(46),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(78),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(14),
      O => \p_0_in__0\(14)
    );
\s_axi_rdata[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(111),
      I1 => s_axis_tdata(47),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(79),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(15),
      O => \p_0_in__0\(15)
    );
\s_axi_rdata[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(112),
      I1 => s_axis_tdata(48),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(80),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(16),
      O => \p_0_in__0\(16)
    );
\s_axi_rdata[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(113),
      I1 => s_axis_tdata(49),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(81),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(17),
      O => \p_0_in__0\(17)
    );
\s_axi_rdata[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(114),
      I1 => s_axis_tdata(50),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(82),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(18),
      O => \p_0_in__0\(18)
    );
\s_axi_rdata[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(115),
      I1 => s_axis_tdata(51),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(83),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(19),
      O => \p_0_in__0\(19)
    );
\s_axi_rdata[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(97),
      I1 => s_axis_tdata(33),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(65),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(1),
      O => \p_0_in__0\(1)
    );
\s_axi_rdata[20]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(116),
      I1 => s_axis_tdata(52),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(84),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(20),
      O => \p_0_in__0\(20)
    );
\s_axi_rdata[21]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(117),
      I1 => s_axis_tdata(53),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(85),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(21),
      O => \p_0_in__0\(21)
    );
\s_axi_rdata[22]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(118),
      I1 => s_axis_tdata(54),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(86),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(22),
      O => \p_0_in__0\(22)
    );
\s_axi_rdata[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(119),
      I1 => s_axis_tdata(55),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(87),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(23),
      O => \p_0_in__0\(23)
    );
\s_axi_rdata[24]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(120),
      I1 => s_axis_tdata(56),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(88),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(24),
      O => \p_0_in__0\(24)
    );
\s_axi_rdata[25]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(121),
      I1 => s_axis_tdata(57),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(89),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(25),
      O => \p_0_in__0\(25)
    );
\s_axi_rdata[26]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(122),
      I1 => s_axis_tdata(58),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(90),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(26),
      O => \p_0_in__0\(26)
    );
\s_axi_rdata[27]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(123),
      I1 => s_axis_tdata(59),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(91),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(27),
      O => \p_0_in__0\(27)
    );
\s_axi_rdata[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(124),
      I1 => s_axis_tdata(60),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(92),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(28),
      O => \p_0_in__0\(28)
    );
\s_axi_rdata[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(125),
      I1 => s_axis_tdata(61),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(93),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(29),
      O => \p_0_in__0\(29)
    );
\s_axi_rdata[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(98),
      I1 => s_axis_tdata(34),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(66),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(2),
      O => \p_0_in__0\(2)
    );
\s_axi_rdata[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(126),
      I1 => s_axis_tdata(62),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(94),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(30),
      O => \p_0_in__0\(30)
    );
\s_axi_rdata[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => rstate(1),
      I1 => rstate(0),
      O => \s_axi_rdata[31]_i_1_n_0\
    );
\s_axi_rdata[31]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(127),
      I1 => s_axis_tdata(63),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(95),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(31),
      O => \p_0_in__0\(31)
    );
\s_axi_rdata[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(99),
      I1 => s_axis_tdata(35),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(67),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(3),
      O => \p_0_in__0\(3)
    );
\s_axi_rdata[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(100),
      I1 => s_axis_tdata(36),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(68),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(4),
      O => \p_0_in__0\(4)
    );
\s_axi_rdata[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(101),
      I1 => s_axis_tdata(37),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(69),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(5),
      O => \p_0_in__0\(5)
    );
\s_axi_rdata[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(102),
      I1 => s_axis_tdata(38),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(70),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(6),
      O => \p_0_in__0\(6)
    );
\s_axi_rdata[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(103),
      I1 => s_axis_tdata(39),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(71),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(7),
      O => \p_0_in__0\(7)
    );
\s_axi_rdata[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(104),
      I1 => s_axis_tdata(40),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(72),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(8),
      O => \p_0_in__0\(8)
    );
\s_axi_rdata[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => s_axis_tdata(105),
      I1 => s_axis_tdata(41),
      I2 => p_0_in(0),
      I3 => s_axis_tdata(73),
      I4 => p_0_in(1),
      I5 => s_axis_tdata(9),
      O => \p_0_in__0\(9)
    );
\s_axi_rdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(0),
      Q => s_axi_rdata(0),
      R => '0'
    );
\s_axi_rdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(10),
      Q => s_axi_rdata(10),
      R => '0'
    );
\s_axi_rdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(11),
      Q => s_axi_rdata(11),
      R => '0'
    );
\s_axi_rdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(12),
      Q => s_axi_rdata(12),
      R => '0'
    );
\s_axi_rdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(13),
      Q => s_axi_rdata(13),
      R => '0'
    );
\s_axi_rdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(14),
      Q => s_axi_rdata(14),
      R => '0'
    );
\s_axi_rdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(15),
      Q => s_axi_rdata(15),
      R => '0'
    );
\s_axi_rdata_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(16),
      Q => s_axi_rdata(16),
      R => '0'
    );
\s_axi_rdata_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(17),
      Q => s_axi_rdata(17),
      R => '0'
    );
\s_axi_rdata_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(18),
      Q => s_axi_rdata(18),
      R => '0'
    );
\s_axi_rdata_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(19),
      Q => s_axi_rdata(19),
      R => '0'
    );
\s_axi_rdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(1),
      Q => s_axi_rdata(1),
      R => '0'
    );
\s_axi_rdata_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(20),
      Q => s_axi_rdata(20),
      R => '0'
    );
\s_axi_rdata_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(21),
      Q => s_axi_rdata(21),
      R => '0'
    );
\s_axi_rdata_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(22),
      Q => s_axi_rdata(22),
      R => '0'
    );
\s_axi_rdata_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(23),
      Q => s_axi_rdata(23),
      R => '0'
    );
\s_axi_rdata_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(24),
      Q => s_axi_rdata(24),
      R => '0'
    );
\s_axi_rdata_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(25),
      Q => s_axi_rdata(25),
      R => '0'
    );
\s_axi_rdata_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(26),
      Q => s_axi_rdata(26),
      R => '0'
    );
\s_axi_rdata_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(27),
      Q => s_axi_rdata(27),
      R => '0'
    );
\s_axi_rdata_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(28),
      Q => s_axi_rdata(28),
      R => '0'
    );
\s_axi_rdata_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(29),
      Q => s_axi_rdata(29),
      R => '0'
    );
\s_axi_rdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(2),
      Q => s_axi_rdata(2),
      R => '0'
    );
\s_axi_rdata_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(30),
      Q => s_axi_rdata(30),
      R => '0'
    );
\s_axi_rdata_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(31),
      Q => s_axi_rdata(31),
      R => '0'
    );
\s_axi_rdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(3),
      Q => s_axi_rdata(3),
      R => '0'
    );
\s_axi_rdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(4),
      Q => s_axi_rdata(4),
      R => '0'
    );
\s_axi_rdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(5),
      Q => s_axi_rdata(5),
      R => '0'
    );
\s_axi_rdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(6),
      Q => s_axi_rdata(6),
      R => '0'
    );
\s_axi_rdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(7),
      Q => s_axi_rdata(7),
      R => '0'
    );
\s_axi_rdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(8),
      Q => s_axi_rdata(8),
      R => '0'
    );
\s_axi_rdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \p_0_in__0\(9),
      Q => s_axi_rdata(9),
      R => '0'
    );
s_axi_rvalid_i_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4F44"
    )
        port map (
      I0 => s_axi_rready,
      I1 => \^s_axi_rvalid\,
      I2 => rstate(0),
      I3 => rstate(1),
      O => s_axi_rvalid_i_i_1_n_0
    );
s_axi_rvalid_i_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => s_axi_rvalid_i_i_1_n_0,
      Q => \^s_axi_rvalid\,
      R => s_axi_arready_i_i_1_n_0
    );
\s_axis_tready_i[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5D5DFF5D5D5D5D5D"
    )
        port map (
      I0 => stream_mode(0),
      I1 => \^s_axis_tready\(0),
      I2 => s_axis_tvalid(0),
      I3 => rstate(1),
      I4 => rstate(0),
      I5 => \reg_enable_reg_n_0_[0]\,
      O => \s_axis_tready_i[0]_i_1_n_0\
    );
\s_axis_tready_i[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5D5DFF5D5D5D5D5D"
    )
        port map (
      I0 => stream_mode(1),
      I1 => \^s_axis_tready\(1),
      I2 => s_axis_tvalid(1),
      I3 => rstate(1),
      I4 => rstate(0),
      I5 => p_2_in,
      O => \s_axis_tready_i[1]_i_1_n_0\
    );
\s_axis_tready_i[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5D5DFF5D5D5D5D5D"
    )
        port map (
      I0 => stream_mode(2),
      I1 => \^s_axis_tready\(2),
      I2 => s_axis_tvalid(2),
      I3 => rstate(1),
      I4 => rstate(0),
      I5 => p_4_in,
      O => \s_axis_tready_i[2]_i_1_n_0\
    );
\s_axis_tready_i[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5D5DFF5D5D5D5D5D"
    )
        port map (
      I0 => stream_mode(3),
      I1 => \^s_axis_tready\(3),
      I2 => s_axis_tvalid(3),
      I3 => rstate(1),
      I4 => rstate(0),
      I5 => \reg_enable_reg_n_0_[3]\,
      O => \s_axis_tready_i[3]_i_1_n_0\
    );
\s_axis_tready_i_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \s_axis_tready_i[0]_i_1_n_0\,
      Q => \^s_axis_tready\(0),
      R => s_axi_arready_i_i_1_n_0
    );
\s_axis_tready_i_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \s_axis_tready_i[1]_i_1_n_0\,
      Q => \^s_axis_tready\(1),
      R => s_axi_arready_i_i_1_n_0
    );
\s_axis_tready_i_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \s_axis_tready_i[2]_i_1_n_0\,
      Q => \^s_axis_tready\(2),
      R => s_axi_arready_i_i_1_n_0
    );
\s_axis_tready_i_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \s_axis_tready_i[3]_i_1_n_0\,
      Q => \^s_axis_tready\(3),
      R => s_axi_arready_i_i_1_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add is
  port (
    aclk : in STD_LOGIC;
    i_gain : in STD_LOGIC_VECTOR ( 15 downto 0 );
    q_gain : in STD_LOGIC_VECTOR ( 15 downto 0 );
    xin_iq : in STD_LOGIC_VECTOR ( 31 downto 0 );
    yin_iq : in STD_LOGIC_VECTOR ( 31 downto 0 );
    zout_iq : out STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add : entity is "iq_scale_add";
end dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add;

architecture STRUCTURE of dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add is
  signal ain_i_d0 : STD_LOGIC_VECTOR ( 17 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of ain_i_d0 : signal is "yes";
  signal ain_q_d0 : STD_LOGIC_VECTOR ( 17 downto 0 );
  attribute RTL_KEEP of ain_q_d0 : signal is "yes";
  signal sum_i_d3_reg_n_100 : STD_LOGIC;
  signal sum_i_d3_reg_n_101 : STD_LOGIC;
  signal sum_i_d3_reg_n_102 : STD_LOGIC;
  signal sum_i_d3_reg_n_103 : STD_LOGIC;
  signal sum_i_d3_reg_n_104 : STD_LOGIC;
  signal sum_i_d3_reg_n_105 : STD_LOGIC;
  signal sum_i_d3_reg_n_77 : STD_LOGIC;
  signal sum_i_d3_reg_n_78 : STD_LOGIC;
  signal sum_i_d3_reg_n_79 : STD_LOGIC;
  signal sum_i_d3_reg_n_80 : STD_LOGIC;
  signal sum_i_d3_reg_n_81 : STD_LOGIC;
  signal sum_i_d3_reg_n_82 : STD_LOGIC;
  signal sum_i_d3_reg_n_83 : STD_LOGIC;
  signal sum_i_d3_reg_n_84 : STD_LOGIC;
  signal sum_i_d3_reg_n_85 : STD_LOGIC;
  signal sum_i_d3_reg_n_86 : STD_LOGIC;
  signal sum_i_d3_reg_n_87 : STD_LOGIC;
  signal sum_i_d3_reg_n_88 : STD_LOGIC;
  signal sum_i_d3_reg_n_89 : STD_LOGIC;
  signal sum_i_d3_reg_n_90 : STD_LOGIC;
  signal sum_i_d3_reg_n_91 : STD_LOGIC;
  signal sum_i_d3_reg_n_92 : STD_LOGIC;
  signal sum_i_d3_reg_n_93 : STD_LOGIC;
  signal sum_i_d3_reg_n_94 : STD_LOGIC;
  signal sum_i_d3_reg_n_95 : STD_LOGIC;
  signal sum_i_d3_reg_n_96 : STD_LOGIC;
  signal sum_i_d3_reg_n_97 : STD_LOGIC;
  signal sum_i_d3_reg_n_98 : STD_LOGIC;
  signal sum_i_d3_reg_n_99 : STD_LOGIC;
  signal sum_q_d3_reg_n_100 : STD_LOGIC;
  signal sum_q_d3_reg_n_101 : STD_LOGIC;
  signal sum_q_d3_reg_n_102 : STD_LOGIC;
  signal sum_q_d3_reg_n_103 : STD_LOGIC;
  signal sum_q_d3_reg_n_104 : STD_LOGIC;
  signal sum_q_d3_reg_n_105 : STD_LOGIC;
  signal sum_q_d3_reg_n_77 : STD_LOGIC;
  signal sum_q_d3_reg_n_78 : STD_LOGIC;
  signal sum_q_d3_reg_n_79 : STD_LOGIC;
  signal sum_q_d3_reg_n_80 : STD_LOGIC;
  signal sum_q_d3_reg_n_81 : STD_LOGIC;
  signal sum_q_d3_reg_n_82 : STD_LOGIC;
  signal sum_q_d3_reg_n_83 : STD_LOGIC;
  signal sum_q_d3_reg_n_84 : STD_LOGIC;
  signal sum_q_d3_reg_n_85 : STD_LOGIC;
  signal sum_q_d3_reg_n_86 : STD_LOGIC;
  signal sum_q_d3_reg_n_87 : STD_LOGIC;
  signal sum_q_d3_reg_n_88 : STD_LOGIC;
  signal sum_q_d3_reg_n_89 : STD_LOGIC;
  signal sum_q_d3_reg_n_90 : STD_LOGIC;
  signal sum_q_d3_reg_n_91 : STD_LOGIC;
  signal sum_q_d3_reg_n_92 : STD_LOGIC;
  signal sum_q_d3_reg_n_93 : STD_LOGIC;
  signal sum_q_d3_reg_n_94 : STD_LOGIC;
  signal sum_q_d3_reg_n_95 : STD_LOGIC;
  signal sum_q_d3_reg_n_96 : STD_LOGIC;
  signal sum_q_d3_reg_n_97 : STD_LOGIC;
  signal sum_q_d3_reg_n_98 : STD_LOGIC;
  signal sum_q_d3_reg_n_99 : STD_LOGIC;
  signal yin_i_d1 : STD_LOGIC_VECTOR ( 28 downto 13 );
  signal yin_q_d1 : STD_LOGIC_VECTOR ( 28 downto 12 );
  signal NLW_sum_i_d3_reg_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_sum_i_d3_reg_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_sum_i_d3_reg_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_sum_i_d3_reg_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 29 );
  signal NLW_sum_i_d3_reg_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal NLW_sum_i_d3_reg_XOROUT_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_sum_q_d3_reg_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_sum_q_d3_reg_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_sum_q_d3_reg_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_sum_q_d3_reg_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 29 );
  signal NLW_sum_q_d3_reg_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal NLW_sum_q_d3_reg_XOROUT_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
begin
  ain_i_d0(15 downto 0) <= i_gain(15 downto 0);
  ain_q_d0(15 downto 0) <= q_gain(15 downto 0);
ain_i_d0_inst: unisim.vcomponents.LUT1
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ain_i_d0(15),
      O => ain_i_d0(17)
    );
\ain_i_d0_inst__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ain_i_d0(15),
      O => ain_i_d0(16)
    );
ain_q_d0_inst: unisim.vcomponents.LUT1
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ain_q_d0(15),
      O => ain_q_d0(17)
    );
\ain_q_d0_inst__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ain_q_d0(15),
      O => ain_q_d0(16)
    );
sum_i_d3_reg: unisim.vcomponents.DSP48E2
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AMULTSEL => "A",
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      AUTORESET_PRIORITY => "RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BMULTSEL => "B",
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREADDINSEL => "A",
      PREG => 1,
      RND => X"000000000000",
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48",
      USE_WIDEXOR => "FALSE",
      XORSIMD => "XOR24_48_96"
    )
        port map (
      A(29) => ain_i_d0(17),
      A(28) => ain_i_d0(17),
      A(27) => ain_i_d0(17),
      A(26) => ain_i_d0(17),
      A(25) => ain_i_d0(17),
      A(24) => ain_i_d0(17),
      A(23) => ain_i_d0(17),
      A(22) => ain_i_d0(17),
      A(21) => ain_i_d0(17),
      A(20) => ain_i_d0(17),
      A(19) => ain_i_d0(17),
      A(18) => ain_i_d0(17),
      A(17 downto 0) => ain_i_d0(17 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_sum_i_d3_reg_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => xin_iq(15),
      B(16) => xin_iq(15),
      B(15 downto 0) => xin_iq(15 downto 0),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_sum_i_d3_reg_BCOUT_UNCONNECTED(17 downto 0),
      C(47) => yin_i_d1(28),
      C(46) => yin_i_d1(28),
      C(45) => yin_i_d1(28),
      C(44) => yin_i_d1(28),
      C(43) => yin_i_d1(28),
      C(42) => yin_i_d1(28),
      C(41) => yin_i_d1(28),
      C(40) => yin_i_d1(28),
      C(39) => yin_i_d1(28),
      C(38) => yin_i_d1(28),
      C(37) => yin_i_d1(28),
      C(36) => yin_i_d1(28),
      C(35) => yin_i_d1(28),
      C(34) => yin_i_d1(28),
      C(33) => yin_i_d1(28),
      C(32) => yin_i_d1(28),
      C(31) => yin_i_d1(28),
      C(30) => yin_i_d1(28),
      C(29) => yin_i_d1(28),
      C(28 downto 13) => yin_i_d1(28 downto 13),
      C(12) => yin_q_d1(12),
      C(11 downto 0) => B"000000000000",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_sum_i_d3_reg_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_sum_i_d3_reg_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '1',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '1',
      CEC => '1',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '1',
      CEP => '1',
      CLK => aclk,
      D(26 downto 0) => B"000000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_sum_i_d3_reg_MULTSIGNOUT_UNCONNECTED,
      OPMODE(8 downto 0) => B"000110101",
      OVERFLOW => NLW_sum_i_d3_reg_OVERFLOW_UNCONNECTED,
      P(47 downto 29) => NLW_sum_i_d3_reg_P_UNCONNECTED(47 downto 29),
      P(28) => sum_i_d3_reg_n_77,
      P(27) => sum_i_d3_reg_n_78,
      P(26) => sum_i_d3_reg_n_79,
      P(25) => sum_i_d3_reg_n_80,
      P(24) => sum_i_d3_reg_n_81,
      P(23) => sum_i_d3_reg_n_82,
      P(22) => sum_i_d3_reg_n_83,
      P(21) => sum_i_d3_reg_n_84,
      P(20) => sum_i_d3_reg_n_85,
      P(19) => sum_i_d3_reg_n_86,
      P(18) => sum_i_d3_reg_n_87,
      P(17) => sum_i_d3_reg_n_88,
      P(16) => sum_i_d3_reg_n_89,
      P(15) => sum_i_d3_reg_n_90,
      P(14) => sum_i_d3_reg_n_91,
      P(13) => sum_i_d3_reg_n_92,
      P(12) => sum_i_d3_reg_n_93,
      P(11) => sum_i_d3_reg_n_94,
      P(10) => sum_i_d3_reg_n_95,
      P(9) => sum_i_d3_reg_n_96,
      P(8) => sum_i_d3_reg_n_97,
      P(7) => sum_i_d3_reg_n_98,
      P(6) => sum_i_d3_reg_n_99,
      P(5) => sum_i_d3_reg_n_100,
      P(4) => sum_i_d3_reg_n_101,
      P(3) => sum_i_d3_reg_n_102,
      P(2) => sum_i_d3_reg_n_103,
      P(1) => sum_i_d3_reg_n_104,
      P(0) => sum_i_d3_reg_n_105,
      PATTERNBDETECT => NLW_sum_i_d3_reg_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_sum_i_d3_reg_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => NLW_sum_i_d3_reg_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_sum_i_d3_reg_UNDERFLOW_UNCONNECTED,
      XOROUT(7 downto 0) => NLW_sum_i_d3_reg_XOROUT_UNCONNECTED(7 downto 0)
    );
\sum_i_d4_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_92,
      Q => zout_iq(0),
      R => '0'
    );
\sum_i_d4_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_91,
      Q => zout_iq(1),
      R => '0'
    );
\sum_i_d4_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_90,
      Q => zout_iq(2),
      R => '0'
    );
\sum_i_d4_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_89,
      Q => zout_iq(3),
      R => '0'
    );
\sum_i_d4_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_88,
      Q => zout_iq(4),
      R => '0'
    );
\sum_i_d4_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_87,
      Q => zout_iq(5),
      R => '0'
    );
\sum_i_d4_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_86,
      Q => zout_iq(6),
      R => '0'
    );
\sum_i_d4_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_85,
      Q => zout_iq(7),
      R => '0'
    );
\sum_i_d4_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_84,
      Q => zout_iq(8),
      R => '0'
    );
\sum_i_d4_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_83,
      Q => zout_iq(9),
      R => '0'
    );
\sum_i_d4_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_82,
      Q => zout_iq(10),
      R => '0'
    );
\sum_i_d4_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_81,
      Q => zout_iq(11),
      R => '0'
    );
\sum_i_d4_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_80,
      Q => zout_iq(12),
      R => '0'
    );
\sum_i_d4_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_79,
      Q => zout_iq(13),
      R => '0'
    );
\sum_i_d4_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_78,
      Q => zout_iq(14),
      R => '0'
    );
\sum_i_d4_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_77,
      Q => zout_iq(15),
      R => '0'
    );
sum_q_d3_reg: unisim.vcomponents.DSP48E2
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AMULTSEL => "A",
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      AUTORESET_PRIORITY => "RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BMULTSEL => "B",
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREADDINSEL => "A",
      PREG => 1,
      RND => X"000000000000",
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48",
      USE_WIDEXOR => "FALSE",
      XORSIMD => "XOR24_48_96"
    )
        port map (
      A(29) => ain_q_d0(17),
      A(28) => ain_q_d0(17),
      A(27) => ain_q_d0(17),
      A(26) => ain_q_d0(17),
      A(25) => ain_q_d0(17),
      A(24) => ain_q_d0(17),
      A(23) => ain_q_d0(17),
      A(22) => ain_q_d0(17),
      A(21) => ain_q_d0(17),
      A(20) => ain_q_d0(17),
      A(19) => ain_q_d0(17),
      A(18) => ain_q_d0(17),
      A(17 downto 0) => ain_q_d0(17 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_sum_q_d3_reg_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => xin_iq(31),
      B(16) => xin_iq(31),
      B(15 downto 0) => xin_iq(31 downto 16),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_sum_q_d3_reg_BCOUT_UNCONNECTED(17 downto 0),
      C(47) => yin_q_d1(28),
      C(46) => yin_q_d1(28),
      C(45) => yin_q_d1(28),
      C(44) => yin_q_d1(28),
      C(43) => yin_q_d1(28),
      C(42) => yin_q_d1(28),
      C(41) => yin_q_d1(28),
      C(40) => yin_q_d1(28),
      C(39) => yin_q_d1(28),
      C(38) => yin_q_d1(28),
      C(37) => yin_q_d1(28),
      C(36) => yin_q_d1(28),
      C(35) => yin_q_d1(28),
      C(34) => yin_q_d1(28),
      C(33) => yin_q_d1(28),
      C(32) => yin_q_d1(28),
      C(31) => yin_q_d1(28),
      C(30) => yin_q_d1(28),
      C(29) => yin_q_d1(28),
      C(28 downto 12) => yin_q_d1(28 downto 12),
      C(11 downto 0) => B"000000000000",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_sum_q_d3_reg_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_sum_q_d3_reg_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '1',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '1',
      CEC => '1',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '1',
      CEP => '1',
      CLK => aclk,
      D(26 downto 0) => B"000000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_sum_q_d3_reg_MULTSIGNOUT_UNCONNECTED,
      OPMODE(8 downto 0) => B"000110101",
      OVERFLOW => NLW_sum_q_d3_reg_OVERFLOW_UNCONNECTED,
      P(47 downto 29) => NLW_sum_q_d3_reg_P_UNCONNECTED(47 downto 29),
      P(28) => sum_q_d3_reg_n_77,
      P(27) => sum_q_d3_reg_n_78,
      P(26) => sum_q_d3_reg_n_79,
      P(25) => sum_q_d3_reg_n_80,
      P(24) => sum_q_d3_reg_n_81,
      P(23) => sum_q_d3_reg_n_82,
      P(22) => sum_q_d3_reg_n_83,
      P(21) => sum_q_d3_reg_n_84,
      P(20) => sum_q_d3_reg_n_85,
      P(19) => sum_q_d3_reg_n_86,
      P(18) => sum_q_d3_reg_n_87,
      P(17) => sum_q_d3_reg_n_88,
      P(16) => sum_q_d3_reg_n_89,
      P(15) => sum_q_d3_reg_n_90,
      P(14) => sum_q_d3_reg_n_91,
      P(13) => sum_q_d3_reg_n_92,
      P(12) => sum_q_d3_reg_n_93,
      P(11) => sum_q_d3_reg_n_94,
      P(10) => sum_q_d3_reg_n_95,
      P(9) => sum_q_d3_reg_n_96,
      P(8) => sum_q_d3_reg_n_97,
      P(7) => sum_q_d3_reg_n_98,
      P(6) => sum_q_d3_reg_n_99,
      P(5) => sum_q_d3_reg_n_100,
      P(4) => sum_q_d3_reg_n_101,
      P(3) => sum_q_d3_reg_n_102,
      P(2) => sum_q_d3_reg_n_103,
      P(1) => sum_q_d3_reg_n_104,
      P(0) => sum_q_d3_reg_n_105,
      PATTERNBDETECT => NLW_sum_q_d3_reg_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_sum_q_d3_reg_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => NLW_sum_q_d3_reg_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_sum_q_d3_reg_UNDERFLOW_UNCONNECTED,
      XOROUT(7 downto 0) => NLW_sum_q_d3_reg_XOROUT_UNCONNECTED(7 downto 0)
    );
\sum_q_d4_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_92,
      Q => zout_iq(16),
      R => '0'
    );
\sum_q_d4_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_91,
      Q => zout_iq(17),
      R => '0'
    );
\sum_q_d4_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_90,
      Q => zout_iq(18),
      R => '0'
    );
\sum_q_d4_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_89,
      Q => zout_iq(19),
      R => '0'
    );
\sum_q_d4_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_88,
      Q => zout_iq(20),
      R => '0'
    );
\sum_q_d4_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_87,
      Q => zout_iq(21),
      R => '0'
    );
\sum_q_d4_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_86,
      Q => zout_iq(22),
      R => '0'
    );
\sum_q_d4_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_85,
      Q => zout_iq(23),
      R => '0'
    );
\sum_q_d4_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_84,
      Q => zout_iq(24),
      R => '0'
    );
\sum_q_d4_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_83,
      Q => zout_iq(25),
      R => '0'
    );
\sum_q_d4_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_82,
      Q => zout_iq(26),
      R => '0'
    );
\sum_q_d4_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_81,
      Q => zout_iq(27),
      R => '0'
    );
\sum_q_d4_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_80,
      Q => zout_iq(28),
      R => '0'
    );
\sum_q_d4_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_79,
      Q => zout_iq(29),
      R => '0'
    );
\sum_q_d4_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_78,
      Q => zout_iq(30),
      R => '0'
    );
\sum_q_d4_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_77,
      Q => zout_iq(31),
      R => '0'
    );
\yin_i_d1_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(0),
      Q => yin_i_d1(13),
      R => '0'
    );
\yin_i_d1_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(1),
      Q => yin_i_d1(14),
      R => '0'
    );
\yin_i_d1_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(2),
      Q => yin_i_d1(15),
      R => '0'
    );
\yin_i_d1_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(3),
      Q => yin_i_d1(16),
      R => '0'
    );
\yin_i_d1_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(4),
      Q => yin_i_d1(17),
      R => '0'
    );
\yin_i_d1_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(5),
      Q => yin_i_d1(18),
      R => '0'
    );
\yin_i_d1_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(6),
      Q => yin_i_d1(19),
      R => '0'
    );
\yin_i_d1_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(7),
      Q => yin_i_d1(20),
      R => '0'
    );
\yin_i_d1_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(8),
      Q => yin_i_d1(21),
      R => '0'
    );
\yin_i_d1_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(9),
      Q => yin_i_d1(22),
      R => '0'
    );
\yin_i_d1_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(10),
      Q => yin_i_d1(23),
      R => '0'
    );
\yin_i_d1_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(11),
      Q => yin_i_d1(24),
      R => '0'
    );
\yin_i_d1_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(12),
      Q => yin_i_d1(25),
      R => '0'
    );
\yin_i_d1_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(13),
      Q => yin_i_d1(26),
      R => '0'
    );
\yin_i_d1_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(14),
      Q => yin_i_d1(27),
      R => '0'
    );
\yin_i_d1_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(15),
      Q => yin_i_d1(28),
      R => '0'
    );
\yin_q_d1_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => '1',
      Q => yin_q_d1(12),
      R => '0'
    );
\yin_q_d1_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(16),
      Q => yin_q_d1(13),
      R => '0'
    );
\yin_q_d1_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(17),
      Q => yin_q_d1(14),
      R => '0'
    );
\yin_q_d1_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(18),
      Q => yin_q_d1(15),
      R => '0'
    );
\yin_q_d1_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(19),
      Q => yin_q_d1(16),
      R => '0'
    );
\yin_q_d1_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(20),
      Q => yin_q_d1(17),
      R => '0'
    );
\yin_q_d1_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(21),
      Q => yin_q_d1(18),
      R => '0'
    );
\yin_q_d1_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(22),
      Q => yin_q_d1(19),
      R => '0'
    );
\yin_q_d1_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(23),
      Q => yin_q_d1(20),
      R => '0'
    );
\yin_q_d1_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(24),
      Q => yin_q_d1(21),
      R => '0'
    );
\yin_q_d1_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(25),
      Q => yin_q_d1(22),
      R => '0'
    );
\yin_q_d1_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(26),
      Q => yin_q_d1(23),
      R => '0'
    );
\yin_q_d1_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(27),
      Q => yin_q_d1(24),
      R => '0'
    );
\yin_q_d1_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(28),
      Q => yin_q_d1(25),
      R => '0'
    );
\yin_q_d1_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(29),
      Q => yin_q_d1(26),
      R => '0'
    );
\yin_q_d1_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(30),
      Q => yin_q_d1(27),
      R => '0'
    );
\yin_q_d1_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(31),
      Q => yin_q_d1(28),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__4\ is
  port (
    aclk : in STD_LOGIC;
    i_gain : in STD_LOGIC_VECTOR ( 15 downto 0 );
    q_gain : in STD_LOGIC_VECTOR ( 15 downto 0 );
    xin_iq : in STD_LOGIC_VECTOR ( 31 downto 0 );
    yin_iq : in STD_LOGIC_VECTOR ( 31 downto 0 );
    zout_iq : out STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__4\ : entity is "iq_scale_add";
end \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__4\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__4\ is
  signal ain_i_d0 : STD_LOGIC_VECTOR ( 17 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of ain_i_d0 : signal is "yes";
  signal ain_q_d0 : STD_LOGIC_VECTOR ( 17 downto 0 );
  attribute RTL_KEEP of ain_q_d0 : signal is "yes";
  signal sum_i_d3_reg_n_100 : STD_LOGIC;
  signal sum_i_d3_reg_n_101 : STD_LOGIC;
  signal sum_i_d3_reg_n_102 : STD_LOGIC;
  signal sum_i_d3_reg_n_103 : STD_LOGIC;
  signal sum_i_d3_reg_n_104 : STD_LOGIC;
  signal sum_i_d3_reg_n_105 : STD_LOGIC;
  signal sum_i_d3_reg_n_77 : STD_LOGIC;
  signal sum_i_d3_reg_n_78 : STD_LOGIC;
  signal sum_i_d3_reg_n_79 : STD_LOGIC;
  signal sum_i_d3_reg_n_80 : STD_LOGIC;
  signal sum_i_d3_reg_n_81 : STD_LOGIC;
  signal sum_i_d3_reg_n_82 : STD_LOGIC;
  signal sum_i_d3_reg_n_83 : STD_LOGIC;
  signal sum_i_d3_reg_n_84 : STD_LOGIC;
  signal sum_i_d3_reg_n_85 : STD_LOGIC;
  signal sum_i_d3_reg_n_86 : STD_LOGIC;
  signal sum_i_d3_reg_n_87 : STD_LOGIC;
  signal sum_i_d3_reg_n_88 : STD_LOGIC;
  signal sum_i_d3_reg_n_89 : STD_LOGIC;
  signal sum_i_d3_reg_n_90 : STD_LOGIC;
  signal sum_i_d3_reg_n_91 : STD_LOGIC;
  signal sum_i_d3_reg_n_92 : STD_LOGIC;
  signal sum_i_d3_reg_n_93 : STD_LOGIC;
  signal sum_i_d3_reg_n_94 : STD_LOGIC;
  signal sum_i_d3_reg_n_95 : STD_LOGIC;
  signal sum_i_d3_reg_n_96 : STD_LOGIC;
  signal sum_i_d3_reg_n_97 : STD_LOGIC;
  signal sum_i_d3_reg_n_98 : STD_LOGIC;
  signal sum_i_d3_reg_n_99 : STD_LOGIC;
  signal sum_q_d3_reg_n_100 : STD_LOGIC;
  signal sum_q_d3_reg_n_101 : STD_LOGIC;
  signal sum_q_d3_reg_n_102 : STD_LOGIC;
  signal sum_q_d3_reg_n_103 : STD_LOGIC;
  signal sum_q_d3_reg_n_104 : STD_LOGIC;
  signal sum_q_d3_reg_n_105 : STD_LOGIC;
  signal sum_q_d3_reg_n_77 : STD_LOGIC;
  signal sum_q_d3_reg_n_78 : STD_LOGIC;
  signal sum_q_d3_reg_n_79 : STD_LOGIC;
  signal sum_q_d3_reg_n_80 : STD_LOGIC;
  signal sum_q_d3_reg_n_81 : STD_LOGIC;
  signal sum_q_d3_reg_n_82 : STD_LOGIC;
  signal sum_q_d3_reg_n_83 : STD_LOGIC;
  signal sum_q_d3_reg_n_84 : STD_LOGIC;
  signal sum_q_d3_reg_n_85 : STD_LOGIC;
  signal sum_q_d3_reg_n_86 : STD_LOGIC;
  signal sum_q_d3_reg_n_87 : STD_LOGIC;
  signal sum_q_d3_reg_n_88 : STD_LOGIC;
  signal sum_q_d3_reg_n_89 : STD_LOGIC;
  signal sum_q_d3_reg_n_90 : STD_LOGIC;
  signal sum_q_d3_reg_n_91 : STD_LOGIC;
  signal sum_q_d3_reg_n_92 : STD_LOGIC;
  signal sum_q_d3_reg_n_93 : STD_LOGIC;
  signal sum_q_d3_reg_n_94 : STD_LOGIC;
  signal sum_q_d3_reg_n_95 : STD_LOGIC;
  signal sum_q_d3_reg_n_96 : STD_LOGIC;
  signal sum_q_d3_reg_n_97 : STD_LOGIC;
  signal sum_q_d3_reg_n_98 : STD_LOGIC;
  signal sum_q_d3_reg_n_99 : STD_LOGIC;
  signal yin_i_d1 : STD_LOGIC_VECTOR ( 28 downto 13 );
  signal yin_q_d1 : STD_LOGIC_VECTOR ( 28 downto 12 );
  signal NLW_sum_i_d3_reg_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_sum_i_d3_reg_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_sum_i_d3_reg_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_sum_i_d3_reg_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 29 );
  signal NLW_sum_i_d3_reg_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal NLW_sum_i_d3_reg_XOROUT_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_sum_q_d3_reg_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_sum_q_d3_reg_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_sum_q_d3_reg_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_sum_q_d3_reg_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 29 );
  signal NLW_sum_q_d3_reg_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal NLW_sum_q_d3_reg_XOROUT_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
begin
  ain_i_d0(15 downto 0) <= i_gain(15 downto 0);
  ain_q_d0(15 downto 0) <= q_gain(15 downto 0);
ain_i_d0_inst: unisim.vcomponents.LUT1
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ain_i_d0(15),
      O => ain_i_d0(17)
    );
\ain_i_d0_inst__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ain_i_d0(15),
      O => ain_i_d0(16)
    );
ain_q_d0_inst: unisim.vcomponents.LUT1
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ain_q_d0(15),
      O => ain_q_d0(17)
    );
\ain_q_d0_inst__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ain_q_d0(15),
      O => ain_q_d0(16)
    );
sum_i_d3_reg: unisim.vcomponents.DSP48E2
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AMULTSEL => "A",
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      AUTORESET_PRIORITY => "RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BMULTSEL => "B",
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREADDINSEL => "A",
      PREG => 1,
      RND => X"000000000000",
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48",
      USE_WIDEXOR => "FALSE",
      XORSIMD => "XOR24_48_96"
    )
        port map (
      A(29) => ain_i_d0(17),
      A(28) => ain_i_d0(17),
      A(27) => ain_i_d0(17),
      A(26) => ain_i_d0(17),
      A(25) => ain_i_d0(17),
      A(24) => ain_i_d0(17),
      A(23) => ain_i_d0(17),
      A(22) => ain_i_d0(17),
      A(21) => ain_i_d0(17),
      A(20) => ain_i_d0(17),
      A(19) => ain_i_d0(17),
      A(18) => ain_i_d0(17),
      A(17 downto 0) => ain_i_d0(17 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_sum_i_d3_reg_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => xin_iq(15),
      B(16) => xin_iq(15),
      B(15 downto 0) => xin_iq(15 downto 0),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_sum_i_d3_reg_BCOUT_UNCONNECTED(17 downto 0),
      C(47) => yin_i_d1(28),
      C(46) => yin_i_d1(28),
      C(45) => yin_i_d1(28),
      C(44) => yin_i_d1(28),
      C(43) => yin_i_d1(28),
      C(42) => yin_i_d1(28),
      C(41) => yin_i_d1(28),
      C(40) => yin_i_d1(28),
      C(39) => yin_i_d1(28),
      C(38) => yin_i_d1(28),
      C(37) => yin_i_d1(28),
      C(36) => yin_i_d1(28),
      C(35) => yin_i_d1(28),
      C(34) => yin_i_d1(28),
      C(33) => yin_i_d1(28),
      C(32) => yin_i_d1(28),
      C(31) => yin_i_d1(28),
      C(30) => yin_i_d1(28),
      C(29) => yin_i_d1(28),
      C(28 downto 13) => yin_i_d1(28 downto 13),
      C(12) => yin_q_d1(12),
      C(11 downto 0) => B"000000000000",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_sum_i_d3_reg_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_sum_i_d3_reg_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '1',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '1',
      CEC => '1',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '1',
      CEP => '1',
      CLK => aclk,
      D(26 downto 0) => B"000000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_sum_i_d3_reg_MULTSIGNOUT_UNCONNECTED,
      OPMODE(8 downto 0) => B"000110101",
      OVERFLOW => NLW_sum_i_d3_reg_OVERFLOW_UNCONNECTED,
      P(47 downto 29) => NLW_sum_i_d3_reg_P_UNCONNECTED(47 downto 29),
      P(28) => sum_i_d3_reg_n_77,
      P(27) => sum_i_d3_reg_n_78,
      P(26) => sum_i_d3_reg_n_79,
      P(25) => sum_i_d3_reg_n_80,
      P(24) => sum_i_d3_reg_n_81,
      P(23) => sum_i_d3_reg_n_82,
      P(22) => sum_i_d3_reg_n_83,
      P(21) => sum_i_d3_reg_n_84,
      P(20) => sum_i_d3_reg_n_85,
      P(19) => sum_i_d3_reg_n_86,
      P(18) => sum_i_d3_reg_n_87,
      P(17) => sum_i_d3_reg_n_88,
      P(16) => sum_i_d3_reg_n_89,
      P(15) => sum_i_d3_reg_n_90,
      P(14) => sum_i_d3_reg_n_91,
      P(13) => sum_i_d3_reg_n_92,
      P(12) => sum_i_d3_reg_n_93,
      P(11) => sum_i_d3_reg_n_94,
      P(10) => sum_i_d3_reg_n_95,
      P(9) => sum_i_d3_reg_n_96,
      P(8) => sum_i_d3_reg_n_97,
      P(7) => sum_i_d3_reg_n_98,
      P(6) => sum_i_d3_reg_n_99,
      P(5) => sum_i_d3_reg_n_100,
      P(4) => sum_i_d3_reg_n_101,
      P(3) => sum_i_d3_reg_n_102,
      P(2) => sum_i_d3_reg_n_103,
      P(1) => sum_i_d3_reg_n_104,
      P(0) => sum_i_d3_reg_n_105,
      PATTERNBDETECT => NLW_sum_i_d3_reg_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_sum_i_d3_reg_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => NLW_sum_i_d3_reg_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_sum_i_d3_reg_UNDERFLOW_UNCONNECTED,
      XOROUT(7 downto 0) => NLW_sum_i_d3_reg_XOROUT_UNCONNECTED(7 downto 0)
    );
\sum_i_d4_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_92,
      Q => zout_iq(0),
      R => '0'
    );
\sum_i_d4_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_91,
      Q => zout_iq(1),
      R => '0'
    );
\sum_i_d4_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_90,
      Q => zout_iq(2),
      R => '0'
    );
\sum_i_d4_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_89,
      Q => zout_iq(3),
      R => '0'
    );
\sum_i_d4_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_88,
      Q => zout_iq(4),
      R => '0'
    );
\sum_i_d4_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_87,
      Q => zout_iq(5),
      R => '0'
    );
\sum_i_d4_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_86,
      Q => zout_iq(6),
      R => '0'
    );
\sum_i_d4_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_85,
      Q => zout_iq(7),
      R => '0'
    );
\sum_i_d4_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_84,
      Q => zout_iq(8),
      R => '0'
    );
\sum_i_d4_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_83,
      Q => zout_iq(9),
      R => '0'
    );
\sum_i_d4_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_82,
      Q => zout_iq(10),
      R => '0'
    );
\sum_i_d4_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_81,
      Q => zout_iq(11),
      R => '0'
    );
\sum_i_d4_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_80,
      Q => zout_iq(12),
      R => '0'
    );
\sum_i_d4_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_79,
      Q => zout_iq(13),
      R => '0'
    );
\sum_i_d4_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_78,
      Q => zout_iq(14),
      R => '0'
    );
\sum_i_d4_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_77,
      Q => zout_iq(15),
      R => '0'
    );
sum_q_d3_reg: unisim.vcomponents.DSP48E2
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AMULTSEL => "A",
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      AUTORESET_PRIORITY => "RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BMULTSEL => "B",
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREADDINSEL => "A",
      PREG => 1,
      RND => X"000000000000",
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48",
      USE_WIDEXOR => "FALSE",
      XORSIMD => "XOR24_48_96"
    )
        port map (
      A(29) => ain_q_d0(17),
      A(28) => ain_q_d0(17),
      A(27) => ain_q_d0(17),
      A(26) => ain_q_d0(17),
      A(25) => ain_q_d0(17),
      A(24) => ain_q_d0(17),
      A(23) => ain_q_d0(17),
      A(22) => ain_q_d0(17),
      A(21) => ain_q_d0(17),
      A(20) => ain_q_d0(17),
      A(19) => ain_q_d0(17),
      A(18) => ain_q_d0(17),
      A(17 downto 0) => ain_q_d0(17 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_sum_q_d3_reg_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => xin_iq(31),
      B(16) => xin_iq(31),
      B(15 downto 0) => xin_iq(31 downto 16),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_sum_q_d3_reg_BCOUT_UNCONNECTED(17 downto 0),
      C(47) => yin_q_d1(28),
      C(46) => yin_q_d1(28),
      C(45) => yin_q_d1(28),
      C(44) => yin_q_d1(28),
      C(43) => yin_q_d1(28),
      C(42) => yin_q_d1(28),
      C(41) => yin_q_d1(28),
      C(40) => yin_q_d1(28),
      C(39) => yin_q_d1(28),
      C(38) => yin_q_d1(28),
      C(37) => yin_q_d1(28),
      C(36) => yin_q_d1(28),
      C(35) => yin_q_d1(28),
      C(34) => yin_q_d1(28),
      C(33) => yin_q_d1(28),
      C(32) => yin_q_d1(28),
      C(31) => yin_q_d1(28),
      C(30) => yin_q_d1(28),
      C(29) => yin_q_d1(28),
      C(28 downto 12) => yin_q_d1(28 downto 12),
      C(11 downto 0) => B"000000000000",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_sum_q_d3_reg_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_sum_q_d3_reg_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '1',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '1',
      CEC => '1',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '1',
      CEP => '1',
      CLK => aclk,
      D(26 downto 0) => B"000000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_sum_q_d3_reg_MULTSIGNOUT_UNCONNECTED,
      OPMODE(8 downto 0) => B"000110101",
      OVERFLOW => NLW_sum_q_d3_reg_OVERFLOW_UNCONNECTED,
      P(47 downto 29) => NLW_sum_q_d3_reg_P_UNCONNECTED(47 downto 29),
      P(28) => sum_q_d3_reg_n_77,
      P(27) => sum_q_d3_reg_n_78,
      P(26) => sum_q_d3_reg_n_79,
      P(25) => sum_q_d3_reg_n_80,
      P(24) => sum_q_d3_reg_n_81,
      P(23) => sum_q_d3_reg_n_82,
      P(22) => sum_q_d3_reg_n_83,
      P(21) => sum_q_d3_reg_n_84,
      P(20) => sum_q_d3_reg_n_85,
      P(19) => sum_q_d3_reg_n_86,
      P(18) => sum_q_d3_reg_n_87,
      P(17) => sum_q_d3_reg_n_88,
      P(16) => sum_q_d3_reg_n_89,
      P(15) => sum_q_d3_reg_n_90,
      P(14) => sum_q_d3_reg_n_91,
      P(13) => sum_q_d3_reg_n_92,
      P(12) => sum_q_d3_reg_n_93,
      P(11) => sum_q_d3_reg_n_94,
      P(10) => sum_q_d3_reg_n_95,
      P(9) => sum_q_d3_reg_n_96,
      P(8) => sum_q_d3_reg_n_97,
      P(7) => sum_q_d3_reg_n_98,
      P(6) => sum_q_d3_reg_n_99,
      P(5) => sum_q_d3_reg_n_100,
      P(4) => sum_q_d3_reg_n_101,
      P(3) => sum_q_d3_reg_n_102,
      P(2) => sum_q_d3_reg_n_103,
      P(1) => sum_q_d3_reg_n_104,
      P(0) => sum_q_d3_reg_n_105,
      PATTERNBDETECT => NLW_sum_q_d3_reg_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_sum_q_d3_reg_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => NLW_sum_q_d3_reg_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_sum_q_d3_reg_UNDERFLOW_UNCONNECTED,
      XOROUT(7 downto 0) => NLW_sum_q_d3_reg_XOROUT_UNCONNECTED(7 downto 0)
    );
\sum_q_d4_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_92,
      Q => zout_iq(16),
      R => '0'
    );
\sum_q_d4_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_91,
      Q => zout_iq(17),
      R => '0'
    );
\sum_q_d4_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_90,
      Q => zout_iq(18),
      R => '0'
    );
\sum_q_d4_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_89,
      Q => zout_iq(19),
      R => '0'
    );
\sum_q_d4_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_88,
      Q => zout_iq(20),
      R => '0'
    );
\sum_q_d4_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_87,
      Q => zout_iq(21),
      R => '0'
    );
\sum_q_d4_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_86,
      Q => zout_iq(22),
      R => '0'
    );
\sum_q_d4_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_85,
      Q => zout_iq(23),
      R => '0'
    );
\sum_q_d4_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_84,
      Q => zout_iq(24),
      R => '0'
    );
\sum_q_d4_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_83,
      Q => zout_iq(25),
      R => '0'
    );
\sum_q_d4_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_82,
      Q => zout_iq(26),
      R => '0'
    );
\sum_q_d4_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_81,
      Q => zout_iq(27),
      R => '0'
    );
\sum_q_d4_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_80,
      Q => zout_iq(28),
      R => '0'
    );
\sum_q_d4_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_79,
      Q => zout_iq(29),
      R => '0'
    );
\sum_q_d4_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_78,
      Q => zout_iq(30),
      R => '0'
    );
\sum_q_d4_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_77,
      Q => zout_iq(31),
      R => '0'
    );
\yin_i_d1_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(0),
      Q => yin_i_d1(13),
      R => '0'
    );
\yin_i_d1_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(1),
      Q => yin_i_d1(14),
      R => '0'
    );
\yin_i_d1_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(2),
      Q => yin_i_d1(15),
      R => '0'
    );
\yin_i_d1_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(3),
      Q => yin_i_d1(16),
      R => '0'
    );
\yin_i_d1_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(4),
      Q => yin_i_d1(17),
      R => '0'
    );
\yin_i_d1_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(5),
      Q => yin_i_d1(18),
      R => '0'
    );
\yin_i_d1_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(6),
      Q => yin_i_d1(19),
      R => '0'
    );
\yin_i_d1_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(7),
      Q => yin_i_d1(20),
      R => '0'
    );
\yin_i_d1_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(8),
      Q => yin_i_d1(21),
      R => '0'
    );
\yin_i_d1_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(9),
      Q => yin_i_d1(22),
      R => '0'
    );
\yin_i_d1_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(10),
      Q => yin_i_d1(23),
      R => '0'
    );
\yin_i_d1_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(11),
      Q => yin_i_d1(24),
      R => '0'
    );
\yin_i_d1_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(12),
      Q => yin_i_d1(25),
      R => '0'
    );
\yin_i_d1_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(13),
      Q => yin_i_d1(26),
      R => '0'
    );
\yin_i_d1_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(14),
      Q => yin_i_d1(27),
      R => '0'
    );
\yin_i_d1_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(15),
      Q => yin_i_d1(28),
      R => '0'
    );
\yin_q_d1_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => '1',
      Q => yin_q_d1(12),
      R => '0'
    );
\yin_q_d1_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(16),
      Q => yin_q_d1(13),
      R => '0'
    );
\yin_q_d1_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(17),
      Q => yin_q_d1(14),
      R => '0'
    );
\yin_q_d1_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(18),
      Q => yin_q_d1(15),
      R => '0'
    );
\yin_q_d1_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(19),
      Q => yin_q_d1(16),
      R => '0'
    );
\yin_q_d1_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(20),
      Q => yin_q_d1(17),
      R => '0'
    );
\yin_q_d1_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(21),
      Q => yin_q_d1(18),
      R => '0'
    );
\yin_q_d1_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(22),
      Q => yin_q_d1(19),
      R => '0'
    );
\yin_q_d1_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(23),
      Q => yin_q_d1(20),
      R => '0'
    );
\yin_q_d1_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(24),
      Q => yin_q_d1(21),
      R => '0'
    );
\yin_q_d1_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(25),
      Q => yin_q_d1(22),
      R => '0'
    );
\yin_q_d1_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(26),
      Q => yin_q_d1(23),
      R => '0'
    );
\yin_q_d1_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(27),
      Q => yin_q_d1(24),
      R => '0'
    );
\yin_q_d1_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(28),
      Q => yin_q_d1(25),
      R => '0'
    );
\yin_q_d1_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(29),
      Q => yin_q_d1(26),
      R => '0'
    );
\yin_q_d1_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(30),
      Q => yin_q_d1(27),
      R => '0'
    );
\yin_q_d1_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(31),
      Q => yin_q_d1(28),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__5\ is
  port (
    aclk : in STD_LOGIC;
    i_gain : in STD_LOGIC_VECTOR ( 15 downto 0 );
    q_gain : in STD_LOGIC_VECTOR ( 15 downto 0 );
    xin_iq : in STD_LOGIC_VECTOR ( 31 downto 0 );
    yin_iq : in STD_LOGIC_VECTOR ( 31 downto 0 );
    zout_iq : out STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__5\ : entity is "iq_scale_add";
end \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__5\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__5\ is
  signal ain_i_d0 : STD_LOGIC_VECTOR ( 17 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of ain_i_d0 : signal is "yes";
  signal ain_q_d0 : STD_LOGIC_VECTOR ( 17 downto 0 );
  attribute RTL_KEEP of ain_q_d0 : signal is "yes";
  signal sum_i_d3_reg_n_100 : STD_LOGIC;
  signal sum_i_d3_reg_n_101 : STD_LOGIC;
  signal sum_i_d3_reg_n_102 : STD_LOGIC;
  signal sum_i_d3_reg_n_103 : STD_LOGIC;
  signal sum_i_d3_reg_n_104 : STD_LOGIC;
  signal sum_i_d3_reg_n_105 : STD_LOGIC;
  signal sum_i_d3_reg_n_77 : STD_LOGIC;
  signal sum_i_d3_reg_n_78 : STD_LOGIC;
  signal sum_i_d3_reg_n_79 : STD_LOGIC;
  signal sum_i_d3_reg_n_80 : STD_LOGIC;
  signal sum_i_d3_reg_n_81 : STD_LOGIC;
  signal sum_i_d3_reg_n_82 : STD_LOGIC;
  signal sum_i_d3_reg_n_83 : STD_LOGIC;
  signal sum_i_d3_reg_n_84 : STD_LOGIC;
  signal sum_i_d3_reg_n_85 : STD_LOGIC;
  signal sum_i_d3_reg_n_86 : STD_LOGIC;
  signal sum_i_d3_reg_n_87 : STD_LOGIC;
  signal sum_i_d3_reg_n_88 : STD_LOGIC;
  signal sum_i_d3_reg_n_89 : STD_LOGIC;
  signal sum_i_d3_reg_n_90 : STD_LOGIC;
  signal sum_i_d3_reg_n_91 : STD_LOGIC;
  signal sum_i_d3_reg_n_92 : STD_LOGIC;
  signal sum_i_d3_reg_n_93 : STD_LOGIC;
  signal sum_i_d3_reg_n_94 : STD_LOGIC;
  signal sum_i_d3_reg_n_95 : STD_LOGIC;
  signal sum_i_d3_reg_n_96 : STD_LOGIC;
  signal sum_i_d3_reg_n_97 : STD_LOGIC;
  signal sum_i_d3_reg_n_98 : STD_LOGIC;
  signal sum_i_d3_reg_n_99 : STD_LOGIC;
  signal sum_q_d3_reg_n_100 : STD_LOGIC;
  signal sum_q_d3_reg_n_101 : STD_LOGIC;
  signal sum_q_d3_reg_n_102 : STD_LOGIC;
  signal sum_q_d3_reg_n_103 : STD_LOGIC;
  signal sum_q_d3_reg_n_104 : STD_LOGIC;
  signal sum_q_d3_reg_n_105 : STD_LOGIC;
  signal sum_q_d3_reg_n_77 : STD_LOGIC;
  signal sum_q_d3_reg_n_78 : STD_LOGIC;
  signal sum_q_d3_reg_n_79 : STD_LOGIC;
  signal sum_q_d3_reg_n_80 : STD_LOGIC;
  signal sum_q_d3_reg_n_81 : STD_LOGIC;
  signal sum_q_d3_reg_n_82 : STD_LOGIC;
  signal sum_q_d3_reg_n_83 : STD_LOGIC;
  signal sum_q_d3_reg_n_84 : STD_LOGIC;
  signal sum_q_d3_reg_n_85 : STD_LOGIC;
  signal sum_q_d3_reg_n_86 : STD_LOGIC;
  signal sum_q_d3_reg_n_87 : STD_LOGIC;
  signal sum_q_d3_reg_n_88 : STD_LOGIC;
  signal sum_q_d3_reg_n_89 : STD_LOGIC;
  signal sum_q_d3_reg_n_90 : STD_LOGIC;
  signal sum_q_d3_reg_n_91 : STD_LOGIC;
  signal sum_q_d3_reg_n_92 : STD_LOGIC;
  signal sum_q_d3_reg_n_93 : STD_LOGIC;
  signal sum_q_d3_reg_n_94 : STD_LOGIC;
  signal sum_q_d3_reg_n_95 : STD_LOGIC;
  signal sum_q_d3_reg_n_96 : STD_LOGIC;
  signal sum_q_d3_reg_n_97 : STD_LOGIC;
  signal sum_q_d3_reg_n_98 : STD_LOGIC;
  signal sum_q_d3_reg_n_99 : STD_LOGIC;
  signal yin_i_d1 : STD_LOGIC_VECTOR ( 28 downto 13 );
  signal yin_q_d1 : STD_LOGIC_VECTOR ( 28 downto 12 );
  signal NLW_sum_i_d3_reg_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_sum_i_d3_reg_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_sum_i_d3_reg_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_sum_i_d3_reg_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 29 );
  signal NLW_sum_i_d3_reg_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal NLW_sum_i_d3_reg_XOROUT_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_sum_q_d3_reg_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_sum_q_d3_reg_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_sum_q_d3_reg_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_sum_q_d3_reg_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 29 );
  signal NLW_sum_q_d3_reg_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal NLW_sum_q_d3_reg_XOROUT_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
begin
  ain_i_d0(15 downto 0) <= i_gain(15 downto 0);
  ain_q_d0(15 downto 0) <= q_gain(15 downto 0);
ain_i_d0_inst: unisim.vcomponents.LUT1
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ain_i_d0(15),
      O => ain_i_d0(17)
    );
\ain_i_d0_inst__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ain_i_d0(15),
      O => ain_i_d0(16)
    );
ain_q_d0_inst: unisim.vcomponents.LUT1
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ain_q_d0(15),
      O => ain_q_d0(17)
    );
\ain_q_d0_inst__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ain_q_d0(15),
      O => ain_q_d0(16)
    );
sum_i_d3_reg: unisim.vcomponents.DSP48E2
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AMULTSEL => "A",
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      AUTORESET_PRIORITY => "RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BMULTSEL => "B",
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREADDINSEL => "A",
      PREG => 1,
      RND => X"000000000000",
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48",
      USE_WIDEXOR => "FALSE",
      XORSIMD => "XOR24_48_96"
    )
        port map (
      A(29) => ain_i_d0(17),
      A(28) => ain_i_d0(17),
      A(27) => ain_i_d0(17),
      A(26) => ain_i_d0(17),
      A(25) => ain_i_d0(17),
      A(24) => ain_i_d0(17),
      A(23) => ain_i_d0(17),
      A(22) => ain_i_d0(17),
      A(21) => ain_i_d0(17),
      A(20) => ain_i_d0(17),
      A(19) => ain_i_d0(17),
      A(18) => ain_i_d0(17),
      A(17 downto 0) => ain_i_d0(17 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_sum_i_d3_reg_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => xin_iq(15),
      B(16) => xin_iq(15),
      B(15 downto 0) => xin_iq(15 downto 0),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_sum_i_d3_reg_BCOUT_UNCONNECTED(17 downto 0),
      C(47) => yin_i_d1(28),
      C(46) => yin_i_d1(28),
      C(45) => yin_i_d1(28),
      C(44) => yin_i_d1(28),
      C(43) => yin_i_d1(28),
      C(42) => yin_i_d1(28),
      C(41) => yin_i_d1(28),
      C(40) => yin_i_d1(28),
      C(39) => yin_i_d1(28),
      C(38) => yin_i_d1(28),
      C(37) => yin_i_d1(28),
      C(36) => yin_i_d1(28),
      C(35) => yin_i_d1(28),
      C(34) => yin_i_d1(28),
      C(33) => yin_i_d1(28),
      C(32) => yin_i_d1(28),
      C(31) => yin_i_d1(28),
      C(30) => yin_i_d1(28),
      C(29) => yin_i_d1(28),
      C(28 downto 13) => yin_i_d1(28 downto 13),
      C(12) => yin_q_d1(12),
      C(11 downto 0) => B"000000000000",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_sum_i_d3_reg_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_sum_i_d3_reg_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '1',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '1',
      CEC => '1',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '1',
      CEP => '1',
      CLK => aclk,
      D(26 downto 0) => B"000000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_sum_i_d3_reg_MULTSIGNOUT_UNCONNECTED,
      OPMODE(8 downto 0) => B"000110101",
      OVERFLOW => NLW_sum_i_d3_reg_OVERFLOW_UNCONNECTED,
      P(47 downto 29) => NLW_sum_i_d3_reg_P_UNCONNECTED(47 downto 29),
      P(28) => sum_i_d3_reg_n_77,
      P(27) => sum_i_d3_reg_n_78,
      P(26) => sum_i_d3_reg_n_79,
      P(25) => sum_i_d3_reg_n_80,
      P(24) => sum_i_d3_reg_n_81,
      P(23) => sum_i_d3_reg_n_82,
      P(22) => sum_i_d3_reg_n_83,
      P(21) => sum_i_d3_reg_n_84,
      P(20) => sum_i_d3_reg_n_85,
      P(19) => sum_i_d3_reg_n_86,
      P(18) => sum_i_d3_reg_n_87,
      P(17) => sum_i_d3_reg_n_88,
      P(16) => sum_i_d3_reg_n_89,
      P(15) => sum_i_d3_reg_n_90,
      P(14) => sum_i_d3_reg_n_91,
      P(13) => sum_i_d3_reg_n_92,
      P(12) => sum_i_d3_reg_n_93,
      P(11) => sum_i_d3_reg_n_94,
      P(10) => sum_i_d3_reg_n_95,
      P(9) => sum_i_d3_reg_n_96,
      P(8) => sum_i_d3_reg_n_97,
      P(7) => sum_i_d3_reg_n_98,
      P(6) => sum_i_d3_reg_n_99,
      P(5) => sum_i_d3_reg_n_100,
      P(4) => sum_i_d3_reg_n_101,
      P(3) => sum_i_d3_reg_n_102,
      P(2) => sum_i_d3_reg_n_103,
      P(1) => sum_i_d3_reg_n_104,
      P(0) => sum_i_d3_reg_n_105,
      PATTERNBDETECT => NLW_sum_i_d3_reg_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_sum_i_d3_reg_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => NLW_sum_i_d3_reg_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_sum_i_d3_reg_UNDERFLOW_UNCONNECTED,
      XOROUT(7 downto 0) => NLW_sum_i_d3_reg_XOROUT_UNCONNECTED(7 downto 0)
    );
\sum_i_d4_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_92,
      Q => zout_iq(0),
      R => '0'
    );
\sum_i_d4_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_91,
      Q => zout_iq(1),
      R => '0'
    );
\sum_i_d4_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_90,
      Q => zout_iq(2),
      R => '0'
    );
\sum_i_d4_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_89,
      Q => zout_iq(3),
      R => '0'
    );
\sum_i_d4_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_88,
      Q => zout_iq(4),
      R => '0'
    );
\sum_i_d4_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_87,
      Q => zout_iq(5),
      R => '0'
    );
\sum_i_d4_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_86,
      Q => zout_iq(6),
      R => '0'
    );
\sum_i_d4_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_85,
      Q => zout_iq(7),
      R => '0'
    );
\sum_i_d4_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_84,
      Q => zout_iq(8),
      R => '0'
    );
\sum_i_d4_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_83,
      Q => zout_iq(9),
      R => '0'
    );
\sum_i_d4_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_82,
      Q => zout_iq(10),
      R => '0'
    );
\sum_i_d4_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_81,
      Q => zout_iq(11),
      R => '0'
    );
\sum_i_d4_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_80,
      Q => zout_iq(12),
      R => '0'
    );
\sum_i_d4_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_79,
      Q => zout_iq(13),
      R => '0'
    );
\sum_i_d4_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_78,
      Q => zout_iq(14),
      R => '0'
    );
\sum_i_d4_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_77,
      Q => zout_iq(15),
      R => '0'
    );
sum_q_d3_reg: unisim.vcomponents.DSP48E2
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AMULTSEL => "A",
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      AUTORESET_PRIORITY => "RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BMULTSEL => "B",
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREADDINSEL => "A",
      PREG => 1,
      RND => X"000000000000",
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48",
      USE_WIDEXOR => "FALSE",
      XORSIMD => "XOR24_48_96"
    )
        port map (
      A(29) => ain_q_d0(17),
      A(28) => ain_q_d0(17),
      A(27) => ain_q_d0(17),
      A(26) => ain_q_d0(17),
      A(25) => ain_q_d0(17),
      A(24) => ain_q_d0(17),
      A(23) => ain_q_d0(17),
      A(22) => ain_q_d0(17),
      A(21) => ain_q_d0(17),
      A(20) => ain_q_d0(17),
      A(19) => ain_q_d0(17),
      A(18) => ain_q_d0(17),
      A(17 downto 0) => ain_q_d0(17 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_sum_q_d3_reg_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => xin_iq(31),
      B(16) => xin_iq(31),
      B(15 downto 0) => xin_iq(31 downto 16),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_sum_q_d3_reg_BCOUT_UNCONNECTED(17 downto 0),
      C(47) => yin_q_d1(28),
      C(46) => yin_q_d1(28),
      C(45) => yin_q_d1(28),
      C(44) => yin_q_d1(28),
      C(43) => yin_q_d1(28),
      C(42) => yin_q_d1(28),
      C(41) => yin_q_d1(28),
      C(40) => yin_q_d1(28),
      C(39) => yin_q_d1(28),
      C(38) => yin_q_d1(28),
      C(37) => yin_q_d1(28),
      C(36) => yin_q_d1(28),
      C(35) => yin_q_d1(28),
      C(34) => yin_q_d1(28),
      C(33) => yin_q_d1(28),
      C(32) => yin_q_d1(28),
      C(31) => yin_q_d1(28),
      C(30) => yin_q_d1(28),
      C(29) => yin_q_d1(28),
      C(28 downto 12) => yin_q_d1(28 downto 12),
      C(11 downto 0) => B"000000000000",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_sum_q_d3_reg_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_sum_q_d3_reg_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '1',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '1',
      CEC => '1',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '1',
      CEP => '1',
      CLK => aclk,
      D(26 downto 0) => B"000000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_sum_q_d3_reg_MULTSIGNOUT_UNCONNECTED,
      OPMODE(8 downto 0) => B"000110101",
      OVERFLOW => NLW_sum_q_d3_reg_OVERFLOW_UNCONNECTED,
      P(47 downto 29) => NLW_sum_q_d3_reg_P_UNCONNECTED(47 downto 29),
      P(28) => sum_q_d3_reg_n_77,
      P(27) => sum_q_d3_reg_n_78,
      P(26) => sum_q_d3_reg_n_79,
      P(25) => sum_q_d3_reg_n_80,
      P(24) => sum_q_d3_reg_n_81,
      P(23) => sum_q_d3_reg_n_82,
      P(22) => sum_q_d3_reg_n_83,
      P(21) => sum_q_d3_reg_n_84,
      P(20) => sum_q_d3_reg_n_85,
      P(19) => sum_q_d3_reg_n_86,
      P(18) => sum_q_d3_reg_n_87,
      P(17) => sum_q_d3_reg_n_88,
      P(16) => sum_q_d3_reg_n_89,
      P(15) => sum_q_d3_reg_n_90,
      P(14) => sum_q_d3_reg_n_91,
      P(13) => sum_q_d3_reg_n_92,
      P(12) => sum_q_d3_reg_n_93,
      P(11) => sum_q_d3_reg_n_94,
      P(10) => sum_q_d3_reg_n_95,
      P(9) => sum_q_d3_reg_n_96,
      P(8) => sum_q_d3_reg_n_97,
      P(7) => sum_q_d3_reg_n_98,
      P(6) => sum_q_d3_reg_n_99,
      P(5) => sum_q_d3_reg_n_100,
      P(4) => sum_q_d3_reg_n_101,
      P(3) => sum_q_d3_reg_n_102,
      P(2) => sum_q_d3_reg_n_103,
      P(1) => sum_q_d3_reg_n_104,
      P(0) => sum_q_d3_reg_n_105,
      PATTERNBDETECT => NLW_sum_q_d3_reg_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_sum_q_d3_reg_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => NLW_sum_q_d3_reg_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_sum_q_d3_reg_UNDERFLOW_UNCONNECTED,
      XOROUT(7 downto 0) => NLW_sum_q_d3_reg_XOROUT_UNCONNECTED(7 downto 0)
    );
\sum_q_d4_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_92,
      Q => zout_iq(16),
      R => '0'
    );
\sum_q_d4_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_91,
      Q => zout_iq(17),
      R => '0'
    );
\sum_q_d4_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_90,
      Q => zout_iq(18),
      R => '0'
    );
\sum_q_d4_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_89,
      Q => zout_iq(19),
      R => '0'
    );
\sum_q_d4_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_88,
      Q => zout_iq(20),
      R => '0'
    );
\sum_q_d4_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_87,
      Q => zout_iq(21),
      R => '0'
    );
\sum_q_d4_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_86,
      Q => zout_iq(22),
      R => '0'
    );
\sum_q_d4_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_85,
      Q => zout_iq(23),
      R => '0'
    );
\sum_q_d4_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_84,
      Q => zout_iq(24),
      R => '0'
    );
\sum_q_d4_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_83,
      Q => zout_iq(25),
      R => '0'
    );
\sum_q_d4_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_82,
      Q => zout_iq(26),
      R => '0'
    );
\sum_q_d4_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_81,
      Q => zout_iq(27),
      R => '0'
    );
\sum_q_d4_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_80,
      Q => zout_iq(28),
      R => '0'
    );
\sum_q_d4_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_79,
      Q => zout_iq(29),
      R => '0'
    );
\sum_q_d4_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_78,
      Q => zout_iq(30),
      R => '0'
    );
\sum_q_d4_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_77,
      Q => zout_iq(31),
      R => '0'
    );
\yin_i_d1_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(0),
      Q => yin_i_d1(13),
      R => '0'
    );
\yin_i_d1_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(1),
      Q => yin_i_d1(14),
      R => '0'
    );
\yin_i_d1_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(2),
      Q => yin_i_d1(15),
      R => '0'
    );
\yin_i_d1_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(3),
      Q => yin_i_d1(16),
      R => '0'
    );
\yin_i_d1_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(4),
      Q => yin_i_d1(17),
      R => '0'
    );
\yin_i_d1_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(5),
      Q => yin_i_d1(18),
      R => '0'
    );
\yin_i_d1_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(6),
      Q => yin_i_d1(19),
      R => '0'
    );
\yin_i_d1_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(7),
      Q => yin_i_d1(20),
      R => '0'
    );
\yin_i_d1_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(8),
      Q => yin_i_d1(21),
      R => '0'
    );
\yin_i_d1_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(9),
      Q => yin_i_d1(22),
      R => '0'
    );
\yin_i_d1_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(10),
      Q => yin_i_d1(23),
      R => '0'
    );
\yin_i_d1_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(11),
      Q => yin_i_d1(24),
      R => '0'
    );
\yin_i_d1_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(12),
      Q => yin_i_d1(25),
      R => '0'
    );
\yin_i_d1_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(13),
      Q => yin_i_d1(26),
      R => '0'
    );
\yin_i_d1_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(14),
      Q => yin_i_d1(27),
      R => '0'
    );
\yin_i_d1_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(15),
      Q => yin_i_d1(28),
      R => '0'
    );
\yin_q_d1_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => '1',
      Q => yin_q_d1(12),
      R => '0'
    );
\yin_q_d1_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(16),
      Q => yin_q_d1(13),
      R => '0'
    );
\yin_q_d1_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(17),
      Q => yin_q_d1(14),
      R => '0'
    );
\yin_q_d1_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(18),
      Q => yin_q_d1(15),
      R => '0'
    );
\yin_q_d1_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(19),
      Q => yin_q_d1(16),
      R => '0'
    );
\yin_q_d1_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(20),
      Q => yin_q_d1(17),
      R => '0'
    );
\yin_q_d1_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(21),
      Q => yin_q_d1(18),
      R => '0'
    );
\yin_q_d1_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(22),
      Q => yin_q_d1(19),
      R => '0'
    );
\yin_q_d1_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(23),
      Q => yin_q_d1(20),
      R => '0'
    );
\yin_q_d1_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(24),
      Q => yin_q_d1(21),
      R => '0'
    );
\yin_q_d1_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(25),
      Q => yin_q_d1(22),
      R => '0'
    );
\yin_q_d1_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(26),
      Q => yin_q_d1(23),
      R => '0'
    );
\yin_q_d1_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(27),
      Q => yin_q_d1(24),
      R => '0'
    );
\yin_q_d1_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(28),
      Q => yin_q_d1(25),
      R => '0'
    );
\yin_q_d1_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(29),
      Q => yin_q_d1(26),
      R => '0'
    );
\yin_q_d1_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(30),
      Q => yin_q_d1(27),
      R => '0'
    );
\yin_q_d1_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(31),
      Q => yin_q_d1(28),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__6\ is
  port (
    aclk : in STD_LOGIC;
    i_gain : in STD_LOGIC_VECTOR ( 15 downto 0 );
    q_gain : in STD_LOGIC_VECTOR ( 15 downto 0 );
    xin_iq : in STD_LOGIC_VECTOR ( 31 downto 0 );
    yin_iq : in STD_LOGIC_VECTOR ( 31 downto 0 );
    zout_iq : out STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__6\ : entity is "iq_scale_add";
end \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__6\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__6\ is
  signal ain_i_d0 : STD_LOGIC_VECTOR ( 17 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of ain_i_d0 : signal is "yes";
  signal ain_q_d0 : STD_LOGIC_VECTOR ( 17 downto 0 );
  attribute RTL_KEEP of ain_q_d0 : signal is "yes";
  signal sum_i_d3_reg_n_100 : STD_LOGIC;
  signal sum_i_d3_reg_n_101 : STD_LOGIC;
  signal sum_i_d3_reg_n_102 : STD_LOGIC;
  signal sum_i_d3_reg_n_103 : STD_LOGIC;
  signal sum_i_d3_reg_n_104 : STD_LOGIC;
  signal sum_i_d3_reg_n_105 : STD_LOGIC;
  signal sum_i_d3_reg_n_77 : STD_LOGIC;
  signal sum_i_d3_reg_n_78 : STD_LOGIC;
  signal sum_i_d3_reg_n_79 : STD_LOGIC;
  signal sum_i_d3_reg_n_80 : STD_LOGIC;
  signal sum_i_d3_reg_n_81 : STD_LOGIC;
  signal sum_i_d3_reg_n_82 : STD_LOGIC;
  signal sum_i_d3_reg_n_83 : STD_LOGIC;
  signal sum_i_d3_reg_n_84 : STD_LOGIC;
  signal sum_i_d3_reg_n_85 : STD_LOGIC;
  signal sum_i_d3_reg_n_86 : STD_LOGIC;
  signal sum_i_d3_reg_n_87 : STD_LOGIC;
  signal sum_i_d3_reg_n_88 : STD_LOGIC;
  signal sum_i_d3_reg_n_89 : STD_LOGIC;
  signal sum_i_d3_reg_n_90 : STD_LOGIC;
  signal sum_i_d3_reg_n_91 : STD_LOGIC;
  signal sum_i_d3_reg_n_92 : STD_LOGIC;
  signal sum_i_d3_reg_n_93 : STD_LOGIC;
  signal sum_i_d3_reg_n_94 : STD_LOGIC;
  signal sum_i_d3_reg_n_95 : STD_LOGIC;
  signal sum_i_d3_reg_n_96 : STD_LOGIC;
  signal sum_i_d3_reg_n_97 : STD_LOGIC;
  signal sum_i_d3_reg_n_98 : STD_LOGIC;
  signal sum_i_d3_reg_n_99 : STD_LOGIC;
  signal sum_q_d3_reg_n_100 : STD_LOGIC;
  signal sum_q_d3_reg_n_101 : STD_LOGIC;
  signal sum_q_d3_reg_n_102 : STD_LOGIC;
  signal sum_q_d3_reg_n_103 : STD_LOGIC;
  signal sum_q_d3_reg_n_104 : STD_LOGIC;
  signal sum_q_d3_reg_n_105 : STD_LOGIC;
  signal sum_q_d3_reg_n_77 : STD_LOGIC;
  signal sum_q_d3_reg_n_78 : STD_LOGIC;
  signal sum_q_d3_reg_n_79 : STD_LOGIC;
  signal sum_q_d3_reg_n_80 : STD_LOGIC;
  signal sum_q_d3_reg_n_81 : STD_LOGIC;
  signal sum_q_d3_reg_n_82 : STD_LOGIC;
  signal sum_q_d3_reg_n_83 : STD_LOGIC;
  signal sum_q_d3_reg_n_84 : STD_LOGIC;
  signal sum_q_d3_reg_n_85 : STD_LOGIC;
  signal sum_q_d3_reg_n_86 : STD_LOGIC;
  signal sum_q_d3_reg_n_87 : STD_LOGIC;
  signal sum_q_d3_reg_n_88 : STD_LOGIC;
  signal sum_q_d3_reg_n_89 : STD_LOGIC;
  signal sum_q_d3_reg_n_90 : STD_LOGIC;
  signal sum_q_d3_reg_n_91 : STD_LOGIC;
  signal sum_q_d3_reg_n_92 : STD_LOGIC;
  signal sum_q_d3_reg_n_93 : STD_LOGIC;
  signal sum_q_d3_reg_n_94 : STD_LOGIC;
  signal sum_q_d3_reg_n_95 : STD_LOGIC;
  signal sum_q_d3_reg_n_96 : STD_LOGIC;
  signal sum_q_d3_reg_n_97 : STD_LOGIC;
  signal sum_q_d3_reg_n_98 : STD_LOGIC;
  signal sum_q_d3_reg_n_99 : STD_LOGIC;
  signal yin_i_d1 : STD_LOGIC_VECTOR ( 28 downto 13 );
  signal yin_q_d1 : STD_LOGIC_VECTOR ( 28 downto 12 );
  signal NLW_sum_i_d3_reg_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_i_d3_reg_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_sum_i_d3_reg_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_sum_i_d3_reg_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_sum_i_d3_reg_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 29 );
  signal NLW_sum_i_d3_reg_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal NLW_sum_i_d3_reg_XOROUT_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_sum_q_d3_reg_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_sum_q_d3_reg_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_sum_q_d3_reg_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_sum_q_d3_reg_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_sum_q_d3_reg_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 29 );
  signal NLW_sum_q_d3_reg_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal NLW_sum_q_d3_reg_XOROUT_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
begin
  ain_i_d0(15 downto 0) <= i_gain(15 downto 0);
  ain_q_d0(15 downto 0) <= q_gain(15 downto 0);
ain_i_d0_inst: unisim.vcomponents.LUT1
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ain_i_d0(15),
      O => ain_i_d0(17)
    );
\ain_i_d0_inst__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ain_i_d0(15),
      O => ain_i_d0(16)
    );
ain_q_d0_inst: unisim.vcomponents.LUT1
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ain_q_d0(15),
      O => ain_q_d0(17)
    );
\ain_q_d0_inst__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ain_q_d0(15),
      O => ain_q_d0(16)
    );
sum_i_d3_reg: unisim.vcomponents.DSP48E2
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AMULTSEL => "A",
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      AUTORESET_PRIORITY => "RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BMULTSEL => "B",
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREADDINSEL => "A",
      PREG => 1,
      RND => X"000000000000",
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48",
      USE_WIDEXOR => "FALSE",
      XORSIMD => "XOR24_48_96"
    )
        port map (
      A(29) => ain_i_d0(17),
      A(28) => ain_i_d0(17),
      A(27) => ain_i_d0(17),
      A(26) => ain_i_d0(17),
      A(25) => ain_i_d0(17),
      A(24) => ain_i_d0(17),
      A(23) => ain_i_d0(17),
      A(22) => ain_i_d0(17),
      A(21) => ain_i_d0(17),
      A(20) => ain_i_d0(17),
      A(19) => ain_i_d0(17),
      A(18) => ain_i_d0(17),
      A(17 downto 0) => ain_i_d0(17 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_sum_i_d3_reg_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => xin_iq(15),
      B(16) => xin_iq(15),
      B(15 downto 0) => xin_iq(15 downto 0),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_sum_i_d3_reg_BCOUT_UNCONNECTED(17 downto 0),
      C(47) => yin_i_d1(28),
      C(46) => yin_i_d1(28),
      C(45) => yin_i_d1(28),
      C(44) => yin_i_d1(28),
      C(43) => yin_i_d1(28),
      C(42) => yin_i_d1(28),
      C(41) => yin_i_d1(28),
      C(40) => yin_i_d1(28),
      C(39) => yin_i_d1(28),
      C(38) => yin_i_d1(28),
      C(37) => yin_i_d1(28),
      C(36) => yin_i_d1(28),
      C(35) => yin_i_d1(28),
      C(34) => yin_i_d1(28),
      C(33) => yin_i_d1(28),
      C(32) => yin_i_d1(28),
      C(31) => yin_i_d1(28),
      C(30) => yin_i_d1(28),
      C(29) => yin_i_d1(28),
      C(28 downto 13) => yin_i_d1(28 downto 13),
      C(12) => yin_q_d1(12),
      C(11 downto 0) => B"000000000000",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_sum_i_d3_reg_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_sum_i_d3_reg_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '1',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '1',
      CEC => '1',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '1',
      CEP => '1',
      CLK => aclk,
      D(26 downto 0) => B"000000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_sum_i_d3_reg_MULTSIGNOUT_UNCONNECTED,
      OPMODE(8 downto 0) => B"000110101",
      OVERFLOW => NLW_sum_i_d3_reg_OVERFLOW_UNCONNECTED,
      P(47 downto 29) => NLW_sum_i_d3_reg_P_UNCONNECTED(47 downto 29),
      P(28) => sum_i_d3_reg_n_77,
      P(27) => sum_i_d3_reg_n_78,
      P(26) => sum_i_d3_reg_n_79,
      P(25) => sum_i_d3_reg_n_80,
      P(24) => sum_i_d3_reg_n_81,
      P(23) => sum_i_d3_reg_n_82,
      P(22) => sum_i_d3_reg_n_83,
      P(21) => sum_i_d3_reg_n_84,
      P(20) => sum_i_d3_reg_n_85,
      P(19) => sum_i_d3_reg_n_86,
      P(18) => sum_i_d3_reg_n_87,
      P(17) => sum_i_d3_reg_n_88,
      P(16) => sum_i_d3_reg_n_89,
      P(15) => sum_i_d3_reg_n_90,
      P(14) => sum_i_d3_reg_n_91,
      P(13) => sum_i_d3_reg_n_92,
      P(12) => sum_i_d3_reg_n_93,
      P(11) => sum_i_d3_reg_n_94,
      P(10) => sum_i_d3_reg_n_95,
      P(9) => sum_i_d3_reg_n_96,
      P(8) => sum_i_d3_reg_n_97,
      P(7) => sum_i_d3_reg_n_98,
      P(6) => sum_i_d3_reg_n_99,
      P(5) => sum_i_d3_reg_n_100,
      P(4) => sum_i_d3_reg_n_101,
      P(3) => sum_i_d3_reg_n_102,
      P(2) => sum_i_d3_reg_n_103,
      P(1) => sum_i_d3_reg_n_104,
      P(0) => sum_i_d3_reg_n_105,
      PATTERNBDETECT => NLW_sum_i_d3_reg_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_sum_i_d3_reg_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => NLW_sum_i_d3_reg_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_sum_i_d3_reg_UNDERFLOW_UNCONNECTED,
      XOROUT(7 downto 0) => NLW_sum_i_d3_reg_XOROUT_UNCONNECTED(7 downto 0)
    );
\sum_i_d4_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_92,
      Q => zout_iq(0),
      R => '0'
    );
\sum_i_d4_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_91,
      Q => zout_iq(1),
      R => '0'
    );
\sum_i_d4_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_90,
      Q => zout_iq(2),
      R => '0'
    );
\sum_i_d4_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_89,
      Q => zout_iq(3),
      R => '0'
    );
\sum_i_d4_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_88,
      Q => zout_iq(4),
      R => '0'
    );
\sum_i_d4_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_87,
      Q => zout_iq(5),
      R => '0'
    );
\sum_i_d4_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_86,
      Q => zout_iq(6),
      R => '0'
    );
\sum_i_d4_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_85,
      Q => zout_iq(7),
      R => '0'
    );
\sum_i_d4_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_84,
      Q => zout_iq(8),
      R => '0'
    );
\sum_i_d4_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_83,
      Q => zout_iq(9),
      R => '0'
    );
\sum_i_d4_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_82,
      Q => zout_iq(10),
      R => '0'
    );
\sum_i_d4_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_81,
      Q => zout_iq(11),
      R => '0'
    );
\sum_i_d4_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_80,
      Q => zout_iq(12),
      R => '0'
    );
\sum_i_d4_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_79,
      Q => zout_iq(13),
      R => '0'
    );
\sum_i_d4_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_78,
      Q => zout_iq(14),
      R => '0'
    );
\sum_i_d4_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_i_d3_reg_n_77,
      Q => zout_iq(15),
      R => '0'
    );
sum_q_d3_reg: unisim.vcomponents.DSP48E2
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AMULTSEL => "A",
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      AUTORESET_PRIORITY => "RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BMULTSEL => "B",
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREADDINSEL => "A",
      PREG => 1,
      RND => X"000000000000",
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48",
      USE_WIDEXOR => "FALSE",
      XORSIMD => "XOR24_48_96"
    )
        port map (
      A(29) => ain_q_d0(17),
      A(28) => ain_q_d0(17),
      A(27) => ain_q_d0(17),
      A(26) => ain_q_d0(17),
      A(25) => ain_q_d0(17),
      A(24) => ain_q_d0(17),
      A(23) => ain_q_d0(17),
      A(22) => ain_q_d0(17),
      A(21) => ain_q_d0(17),
      A(20) => ain_q_d0(17),
      A(19) => ain_q_d0(17),
      A(18) => ain_q_d0(17),
      A(17 downto 0) => ain_q_d0(17 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_sum_q_d3_reg_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => xin_iq(31),
      B(16) => xin_iq(31),
      B(15 downto 0) => xin_iq(31 downto 16),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_sum_q_d3_reg_BCOUT_UNCONNECTED(17 downto 0),
      C(47) => yin_q_d1(28),
      C(46) => yin_q_d1(28),
      C(45) => yin_q_d1(28),
      C(44) => yin_q_d1(28),
      C(43) => yin_q_d1(28),
      C(42) => yin_q_d1(28),
      C(41) => yin_q_d1(28),
      C(40) => yin_q_d1(28),
      C(39) => yin_q_d1(28),
      C(38) => yin_q_d1(28),
      C(37) => yin_q_d1(28),
      C(36) => yin_q_d1(28),
      C(35) => yin_q_d1(28),
      C(34) => yin_q_d1(28),
      C(33) => yin_q_d1(28),
      C(32) => yin_q_d1(28),
      C(31) => yin_q_d1(28),
      C(30) => yin_q_d1(28),
      C(29) => yin_q_d1(28),
      C(28 downto 12) => yin_q_d1(28 downto 12),
      C(11 downto 0) => B"000000000000",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_sum_q_d3_reg_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_sum_q_d3_reg_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '1',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '1',
      CEC => '1',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '1',
      CEP => '1',
      CLK => aclk,
      D(26 downto 0) => B"000000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_sum_q_d3_reg_MULTSIGNOUT_UNCONNECTED,
      OPMODE(8 downto 0) => B"000110101",
      OVERFLOW => NLW_sum_q_d3_reg_OVERFLOW_UNCONNECTED,
      P(47 downto 29) => NLW_sum_q_d3_reg_P_UNCONNECTED(47 downto 29),
      P(28) => sum_q_d3_reg_n_77,
      P(27) => sum_q_d3_reg_n_78,
      P(26) => sum_q_d3_reg_n_79,
      P(25) => sum_q_d3_reg_n_80,
      P(24) => sum_q_d3_reg_n_81,
      P(23) => sum_q_d3_reg_n_82,
      P(22) => sum_q_d3_reg_n_83,
      P(21) => sum_q_d3_reg_n_84,
      P(20) => sum_q_d3_reg_n_85,
      P(19) => sum_q_d3_reg_n_86,
      P(18) => sum_q_d3_reg_n_87,
      P(17) => sum_q_d3_reg_n_88,
      P(16) => sum_q_d3_reg_n_89,
      P(15) => sum_q_d3_reg_n_90,
      P(14) => sum_q_d3_reg_n_91,
      P(13) => sum_q_d3_reg_n_92,
      P(12) => sum_q_d3_reg_n_93,
      P(11) => sum_q_d3_reg_n_94,
      P(10) => sum_q_d3_reg_n_95,
      P(9) => sum_q_d3_reg_n_96,
      P(8) => sum_q_d3_reg_n_97,
      P(7) => sum_q_d3_reg_n_98,
      P(6) => sum_q_d3_reg_n_99,
      P(5) => sum_q_d3_reg_n_100,
      P(4) => sum_q_d3_reg_n_101,
      P(3) => sum_q_d3_reg_n_102,
      P(2) => sum_q_d3_reg_n_103,
      P(1) => sum_q_d3_reg_n_104,
      P(0) => sum_q_d3_reg_n_105,
      PATTERNBDETECT => NLW_sum_q_d3_reg_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_sum_q_d3_reg_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => NLW_sum_q_d3_reg_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_sum_q_d3_reg_UNDERFLOW_UNCONNECTED,
      XOROUT(7 downto 0) => NLW_sum_q_d3_reg_XOROUT_UNCONNECTED(7 downto 0)
    );
\sum_q_d4_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_92,
      Q => zout_iq(16),
      R => '0'
    );
\sum_q_d4_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_91,
      Q => zout_iq(17),
      R => '0'
    );
\sum_q_d4_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_90,
      Q => zout_iq(18),
      R => '0'
    );
\sum_q_d4_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_89,
      Q => zout_iq(19),
      R => '0'
    );
\sum_q_d4_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_88,
      Q => zout_iq(20),
      R => '0'
    );
\sum_q_d4_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_87,
      Q => zout_iq(21),
      R => '0'
    );
\sum_q_d4_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_86,
      Q => zout_iq(22),
      R => '0'
    );
\sum_q_d4_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_85,
      Q => zout_iq(23),
      R => '0'
    );
\sum_q_d4_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_84,
      Q => zout_iq(24),
      R => '0'
    );
\sum_q_d4_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_83,
      Q => zout_iq(25),
      R => '0'
    );
\sum_q_d4_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_82,
      Q => zout_iq(26),
      R => '0'
    );
\sum_q_d4_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_81,
      Q => zout_iq(27),
      R => '0'
    );
\sum_q_d4_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_80,
      Q => zout_iq(28),
      R => '0'
    );
\sum_q_d4_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_79,
      Q => zout_iq(29),
      R => '0'
    );
\sum_q_d4_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_78,
      Q => zout_iq(30),
      R => '0'
    );
\sum_q_d4_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sum_q_d3_reg_n_77,
      Q => zout_iq(31),
      R => '0'
    );
\yin_i_d1_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(0),
      Q => yin_i_d1(13),
      R => '0'
    );
\yin_i_d1_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(1),
      Q => yin_i_d1(14),
      R => '0'
    );
\yin_i_d1_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(2),
      Q => yin_i_d1(15),
      R => '0'
    );
\yin_i_d1_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(3),
      Q => yin_i_d1(16),
      R => '0'
    );
\yin_i_d1_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(4),
      Q => yin_i_d1(17),
      R => '0'
    );
\yin_i_d1_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(5),
      Q => yin_i_d1(18),
      R => '0'
    );
\yin_i_d1_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(6),
      Q => yin_i_d1(19),
      R => '0'
    );
\yin_i_d1_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(7),
      Q => yin_i_d1(20),
      R => '0'
    );
\yin_i_d1_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(8),
      Q => yin_i_d1(21),
      R => '0'
    );
\yin_i_d1_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(9),
      Q => yin_i_d1(22),
      R => '0'
    );
\yin_i_d1_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(10),
      Q => yin_i_d1(23),
      R => '0'
    );
\yin_i_d1_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(11),
      Q => yin_i_d1(24),
      R => '0'
    );
\yin_i_d1_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(12),
      Q => yin_i_d1(25),
      R => '0'
    );
\yin_i_d1_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(13),
      Q => yin_i_d1(26),
      R => '0'
    );
\yin_i_d1_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(14),
      Q => yin_i_d1(27),
      R => '0'
    );
\yin_i_d1_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(15),
      Q => yin_i_d1(28),
      R => '0'
    );
\yin_q_d1_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => '1',
      Q => yin_q_d1(12),
      R => '0'
    );
\yin_q_d1_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(16),
      Q => yin_q_d1(13),
      R => '0'
    );
\yin_q_d1_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(17),
      Q => yin_q_d1(14),
      R => '0'
    );
\yin_q_d1_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(18),
      Q => yin_q_d1(15),
      R => '0'
    );
\yin_q_d1_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(19),
      Q => yin_q_d1(16),
      R => '0'
    );
\yin_q_d1_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(20),
      Q => yin_q_d1(17),
      R => '0'
    );
\yin_q_d1_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(21),
      Q => yin_q_d1(18),
      R => '0'
    );
\yin_q_d1_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(22),
      Q => yin_q_d1(19),
      R => '0'
    );
\yin_q_d1_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(23),
      Q => yin_q_d1(20),
      R => '0'
    );
\yin_q_d1_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(24),
      Q => yin_q_d1(21),
      R => '0'
    );
\yin_q_d1_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(25),
      Q => yin_q_d1(22),
      R => '0'
    );
\yin_q_d1_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(26),
      Q => yin_q_d1(23),
      R => '0'
    );
\yin_q_d1_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(27),
      Q => yin_q_d1(24),
      R => '0'
    );
\yin_q_d1_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(28),
      Q => yin_q_d1(25),
      R => '0'
    );
\yin_q_d1_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(29),
      Q => yin_q_d1(26),
      R => '0'
    );
\yin_q_d1_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(30),
      Q => yin_q_d1(27),
      R => '0'
    );
\yin_q_d1_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => yin_iq(31),
      Q => yin_q_d1(28),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv is
  port (
    m_axis_dout_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    D : in STD_LOGIC_VECTOR ( 31 downto 0 );
    aclk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv : entity is "util_del_slv";
end dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv;

architecture STRUCTURE of dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv is
  signal \G1.p_reg[0]\ : STD_LOGIC_VECTOR ( 31 downto 0 );
begin
\G1.p_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(0),
      Q => \G1.p_reg[0]\(0),
      R => '0'
    );
\G1.p_reg[0][10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(10),
      Q => \G1.p_reg[0]\(10),
      R => '0'
    );
\G1.p_reg[0][11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(11),
      Q => \G1.p_reg[0]\(11),
      R => '0'
    );
\G1.p_reg[0][12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(12),
      Q => \G1.p_reg[0]\(12),
      R => '0'
    );
\G1.p_reg[0][13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(13),
      Q => \G1.p_reg[0]\(13),
      R => '0'
    );
\G1.p_reg[0][14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(14),
      Q => \G1.p_reg[0]\(14),
      R => '0'
    );
\G1.p_reg[0][15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(15),
      Q => \G1.p_reg[0]\(15),
      R => '0'
    );
\G1.p_reg[0][16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(16),
      Q => \G1.p_reg[0]\(16),
      R => '0'
    );
\G1.p_reg[0][17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(17),
      Q => \G1.p_reg[0]\(17),
      R => '0'
    );
\G1.p_reg[0][18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(18),
      Q => \G1.p_reg[0]\(18),
      R => '0'
    );
\G1.p_reg[0][19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(19),
      Q => \G1.p_reg[0]\(19),
      R => '0'
    );
\G1.p_reg[0][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(1),
      Q => \G1.p_reg[0]\(1),
      R => '0'
    );
\G1.p_reg[0][20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(20),
      Q => \G1.p_reg[0]\(20),
      R => '0'
    );
\G1.p_reg[0][21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(21),
      Q => \G1.p_reg[0]\(21),
      R => '0'
    );
\G1.p_reg[0][22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(22),
      Q => \G1.p_reg[0]\(22),
      R => '0'
    );
\G1.p_reg[0][23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(23),
      Q => \G1.p_reg[0]\(23),
      R => '0'
    );
\G1.p_reg[0][24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(24),
      Q => \G1.p_reg[0]\(24),
      R => '0'
    );
\G1.p_reg[0][25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(25),
      Q => \G1.p_reg[0]\(25),
      R => '0'
    );
\G1.p_reg[0][26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(26),
      Q => \G1.p_reg[0]\(26),
      R => '0'
    );
\G1.p_reg[0][27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(27),
      Q => \G1.p_reg[0]\(27),
      R => '0'
    );
\G1.p_reg[0][28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(28),
      Q => \G1.p_reg[0]\(28),
      R => '0'
    );
\G1.p_reg[0][29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(29),
      Q => \G1.p_reg[0]\(29),
      R => '0'
    );
\G1.p_reg[0][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(2),
      Q => \G1.p_reg[0]\(2),
      R => '0'
    );
\G1.p_reg[0][30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(30),
      Q => \G1.p_reg[0]\(30),
      R => '0'
    );
\G1.p_reg[0][31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(31),
      Q => \G1.p_reg[0]\(31),
      R => '0'
    );
\G1.p_reg[0][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(3),
      Q => \G1.p_reg[0]\(3),
      R => '0'
    );
\G1.p_reg[0][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(4),
      Q => \G1.p_reg[0]\(4),
      R => '0'
    );
\G1.p_reg[0][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(5),
      Q => \G1.p_reg[0]\(5),
      R => '0'
    );
\G1.p_reg[0][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(6),
      Q => \G1.p_reg[0]\(6),
      R => '0'
    );
\G1.p_reg[0][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(7),
      Q => \G1.p_reg[0]\(7),
      R => '0'
    );
\G1.p_reg[0][8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(8),
      Q => \G1.p_reg[0]\(8),
      R => '0'
    );
\G1.p_reg[0][9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => D(9),
      Q => \G1.p_reg[0]\(9),
      R => '0'
    );
\G1.p_reg[1][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(0),
      Q => m_axis_dout_tdata(0),
      R => '0'
    );
\G1.p_reg[1][10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(10),
      Q => m_axis_dout_tdata(10),
      R => '0'
    );
\G1.p_reg[1][11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(11),
      Q => m_axis_dout_tdata(11),
      R => '0'
    );
\G1.p_reg[1][12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(12),
      Q => m_axis_dout_tdata(12),
      R => '0'
    );
\G1.p_reg[1][13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(13),
      Q => m_axis_dout_tdata(13),
      R => '0'
    );
\G1.p_reg[1][14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(14),
      Q => m_axis_dout_tdata(14),
      R => '0'
    );
\G1.p_reg[1][15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(15),
      Q => m_axis_dout_tdata(15),
      R => '0'
    );
\G1.p_reg[1][16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(16),
      Q => m_axis_dout_tdata(16),
      R => '0'
    );
\G1.p_reg[1][17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(17),
      Q => m_axis_dout_tdata(17),
      R => '0'
    );
\G1.p_reg[1][18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(18),
      Q => m_axis_dout_tdata(18),
      R => '0'
    );
\G1.p_reg[1][19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(19),
      Q => m_axis_dout_tdata(19),
      R => '0'
    );
\G1.p_reg[1][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(1),
      Q => m_axis_dout_tdata(1),
      R => '0'
    );
\G1.p_reg[1][20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(20),
      Q => m_axis_dout_tdata(20),
      R => '0'
    );
\G1.p_reg[1][21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(21),
      Q => m_axis_dout_tdata(21),
      R => '0'
    );
\G1.p_reg[1][22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(22),
      Q => m_axis_dout_tdata(22),
      R => '0'
    );
\G1.p_reg[1][23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(23),
      Q => m_axis_dout_tdata(23),
      R => '0'
    );
\G1.p_reg[1][24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(24),
      Q => m_axis_dout_tdata(24),
      R => '0'
    );
\G1.p_reg[1][25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(25),
      Q => m_axis_dout_tdata(25),
      R => '0'
    );
\G1.p_reg[1][26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(26),
      Q => m_axis_dout_tdata(26),
      R => '0'
    );
\G1.p_reg[1][27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(27),
      Q => m_axis_dout_tdata(27),
      R => '0'
    );
\G1.p_reg[1][28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(28),
      Q => m_axis_dout_tdata(28),
      R => '0'
    );
\G1.p_reg[1][29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(29),
      Q => m_axis_dout_tdata(29),
      R => '0'
    );
\G1.p_reg[1][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(2),
      Q => m_axis_dout_tdata(2),
      R => '0'
    );
\G1.p_reg[1][30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(30),
      Q => m_axis_dout_tdata(30),
      R => '0'
    );
\G1.p_reg[1][31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(31),
      Q => m_axis_dout_tdata(31),
      R => '0'
    );
\G1.p_reg[1][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(3),
      Q => m_axis_dout_tdata(3),
      R => '0'
    );
\G1.p_reg[1][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(4),
      Q => m_axis_dout_tdata(4),
      R => '0'
    );
\G1.p_reg[1][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(5),
      Q => m_axis_dout_tdata(5),
      R => '0'
    );
\G1.p_reg[1][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(6),
      Q => m_axis_dout_tdata(6),
      R => '0'
    );
\G1.p_reg[1][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(7),
      Q => m_axis_dout_tdata(7),
      R => '0'
    );
\G1.p_reg[1][8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(8),
      Q => m_axis_dout_tdata(8),
      R => '0'
    );
\G1.p_reg[1][9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(9),
      Q => m_axis_dout_tdata(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_1 is
  port (
    m_axis_dout_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    din : in STD_LOGIC_VECTOR ( 31 downto 0 );
    aclk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_1 : entity is "util_del_slv";
end dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_1;

architecture STRUCTURE of dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_1 is
  signal \G1.p_reg[0]\ : STD_LOGIC_VECTOR ( 31 downto 0 );
begin
\G1.p_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(0),
      Q => \G1.p_reg[0]\(0),
      R => '0'
    );
\G1.p_reg[0][10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(10),
      Q => \G1.p_reg[0]\(10),
      R => '0'
    );
\G1.p_reg[0][11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(11),
      Q => \G1.p_reg[0]\(11),
      R => '0'
    );
\G1.p_reg[0][12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(12),
      Q => \G1.p_reg[0]\(12),
      R => '0'
    );
\G1.p_reg[0][13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(13),
      Q => \G1.p_reg[0]\(13),
      R => '0'
    );
\G1.p_reg[0][14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(14),
      Q => \G1.p_reg[0]\(14),
      R => '0'
    );
\G1.p_reg[0][15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(15),
      Q => \G1.p_reg[0]\(15),
      R => '0'
    );
\G1.p_reg[0][16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(16),
      Q => \G1.p_reg[0]\(16),
      R => '0'
    );
\G1.p_reg[0][17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(17),
      Q => \G1.p_reg[0]\(17),
      R => '0'
    );
\G1.p_reg[0][18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(18),
      Q => \G1.p_reg[0]\(18),
      R => '0'
    );
\G1.p_reg[0][19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(19),
      Q => \G1.p_reg[0]\(19),
      R => '0'
    );
\G1.p_reg[0][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(1),
      Q => \G1.p_reg[0]\(1),
      R => '0'
    );
\G1.p_reg[0][20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(20),
      Q => \G1.p_reg[0]\(20),
      R => '0'
    );
\G1.p_reg[0][21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(21),
      Q => \G1.p_reg[0]\(21),
      R => '0'
    );
\G1.p_reg[0][22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(22),
      Q => \G1.p_reg[0]\(22),
      R => '0'
    );
\G1.p_reg[0][23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(23),
      Q => \G1.p_reg[0]\(23),
      R => '0'
    );
\G1.p_reg[0][24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(24),
      Q => \G1.p_reg[0]\(24),
      R => '0'
    );
\G1.p_reg[0][25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(25),
      Q => \G1.p_reg[0]\(25),
      R => '0'
    );
\G1.p_reg[0][26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(26),
      Q => \G1.p_reg[0]\(26),
      R => '0'
    );
\G1.p_reg[0][27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(27),
      Q => \G1.p_reg[0]\(27),
      R => '0'
    );
\G1.p_reg[0][28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(28),
      Q => \G1.p_reg[0]\(28),
      R => '0'
    );
\G1.p_reg[0][29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(29),
      Q => \G1.p_reg[0]\(29),
      R => '0'
    );
\G1.p_reg[0][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(2),
      Q => \G1.p_reg[0]\(2),
      R => '0'
    );
\G1.p_reg[0][30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(30),
      Q => \G1.p_reg[0]\(30),
      R => '0'
    );
\G1.p_reg[0][31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(31),
      Q => \G1.p_reg[0]\(31),
      R => '0'
    );
\G1.p_reg[0][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(3),
      Q => \G1.p_reg[0]\(3),
      R => '0'
    );
\G1.p_reg[0][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(4),
      Q => \G1.p_reg[0]\(4),
      R => '0'
    );
\G1.p_reg[0][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(5),
      Q => \G1.p_reg[0]\(5),
      R => '0'
    );
\G1.p_reg[0][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(6),
      Q => \G1.p_reg[0]\(6),
      R => '0'
    );
\G1.p_reg[0][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(7),
      Q => \G1.p_reg[0]\(7),
      R => '0'
    );
\G1.p_reg[0][8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(8),
      Q => \G1.p_reg[0]\(8),
      R => '0'
    );
\G1.p_reg[0][9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(9),
      Q => \G1.p_reg[0]\(9),
      R => '0'
    );
\G1.p_reg[1][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(0),
      Q => m_axis_dout_tdata(0),
      R => '0'
    );
\G1.p_reg[1][10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(10),
      Q => m_axis_dout_tdata(10),
      R => '0'
    );
\G1.p_reg[1][11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(11),
      Q => m_axis_dout_tdata(11),
      R => '0'
    );
\G1.p_reg[1][12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(12),
      Q => m_axis_dout_tdata(12),
      R => '0'
    );
\G1.p_reg[1][13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(13),
      Q => m_axis_dout_tdata(13),
      R => '0'
    );
\G1.p_reg[1][14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(14),
      Q => m_axis_dout_tdata(14),
      R => '0'
    );
\G1.p_reg[1][15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(15),
      Q => m_axis_dout_tdata(15),
      R => '0'
    );
\G1.p_reg[1][16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(16),
      Q => m_axis_dout_tdata(16),
      R => '0'
    );
\G1.p_reg[1][17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(17),
      Q => m_axis_dout_tdata(17),
      R => '0'
    );
\G1.p_reg[1][18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(18),
      Q => m_axis_dout_tdata(18),
      R => '0'
    );
\G1.p_reg[1][19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(19),
      Q => m_axis_dout_tdata(19),
      R => '0'
    );
\G1.p_reg[1][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(1),
      Q => m_axis_dout_tdata(1),
      R => '0'
    );
\G1.p_reg[1][20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(20),
      Q => m_axis_dout_tdata(20),
      R => '0'
    );
\G1.p_reg[1][21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(21),
      Q => m_axis_dout_tdata(21),
      R => '0'
    );
\G1.p_reg[1][22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(22),
      Q => m_axis_dout_tdata(22),
      R => '0'
    );
\G1.p_reg[1][23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(23),
      Q => m_axis_dout_tdata(23),
      R => '0'
    );
\G1.p_reg[1][24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(24),
      Q => m_axis_dout_tdata(24),
      R => '0'
    );
\G1.p_reg[1][25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(25),
      Q => m_axis_dout_tdata(25),
      R => '0'
    );
\G1.p_reg[1][26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(26),
      Q => m_axis_dout_tdata(26),
      R => '0'
    );
\G1.p_reg[1][27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(27),
      Q => m_axis_dout_tdata(27),
      R => '0'
    );
\G1.p_reg[1][28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(28),
      Q => m_axis_dout_tdata(28),
      R => '0'
    );
\G1.p_reg[1][29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(29),
      Q => m_axis_dout_tdata(29),
      R => '0'
    );
\G1.p_reg[1][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(2),
      Q => m_axis_dout_tdata(2),
      R => '0'
    );
\G1.p_reg[1][30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(30),
      Q => m_axis_dout_tdata(30),
      R => '0'
    );
\G1.p_reg[1][31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(31),
      Q => m_axis_dout_tdata(31),
      R => '0'
    );
\G1.p_reg[1][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(3),
      Q => m_axis_dout_tdata(3),
      R => '0'
    );
\G1.p_reg[1][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(4),
      Q => m_axis_dout_tdata(4),
      R => '0'
    );
\G1.p_reg[1][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(5),
      Q => m_axis_dout_tdata(5),
      R => '0'
    );
\G1.p_reg[1][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(6),
      Q => m_axis_dout_tdata(6),
      R => '0'
    );
\G1.p_reg[1][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(7),
      Q => m_axis_dout_tdata(7),
      R => '0'
    );
\G1.p_reg[1][8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(8),
      Q => m_axis_dout_tdata(8),
      R => '0'
    );
\G1.p_reg[1][9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(9),
      Q => m_axis_dout_tdata(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_5 is
  port (
    m_axis_dout_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    din : in STD_LOGIC_VECTOR ( 31 downto 0 );
    aclk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_5 : entity is "util_del_slv";
end dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_5;

architecture STRUCTURE of dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_5 is
  signal \G1.p_reg[0]\ : STD_LOGIC_VECTOR ( 31 downto 0 );
begin
\G1.p_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(0),
      Q => \G1.p_reg[0]\(0),
      R => '0'
    );
\G1.p_reg[0][10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(10),
      Q => \G1.p_reg[0]\(10),
      R => '0'
    );
\G1.p_reg[0][11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(11),
      Q => \G1.p_reg[0]\(11),
      R => '0'
    );
\G1.p_reg[0][12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(12),
      Q => \G1.p_reg[0]\(12),
      R => '0'
    );
\G1.p_reg[0][13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(13),
      Q => \G1.p_reg[0]\(13),
      R => '0'
    );
\G1.p_reg[0][14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(14),
      Q => \G1.p_reg[0]\(14),
      R => '0'
    );
\G1.p_reg[0][15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(15),
      Q => \G1.p_reg[0]\(15),
      R => '0'
    );
\G1.p_reg[0][16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(16),
      Q => \G1.p_reg[0]\(16),
      R => '0'
    );
\G1.p_reg[0][17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(17),
      Q => \G1.p_reg[0]\(17),
      R => '0'
    );
\G1.p_reg[0][18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(18),
      Q => \G1.p_reg[0]\(18),
      R => '0'
    );
\G1.p_reg[0][19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(19),
      Q => \G1.p_reg[0]\(19),
      R => '0'
    );
\G1.p_reg[0][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(1),
      Q => \G1.p_reg[0]\(1),
      R => '0'
    );
\G1.p_reg[0][20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(20),
      Q => \G1.p_reg[0]\(20),
      R => '0'
    );
\G1.p_reg[0][21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(21),
      Q => \G1.p_reg[0]\(21),
      R => '0'
    );
\G1.p_reg[0][22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(22),
      Q => \G1.p_reg[0]\(22),
      R => '0'
    );
\G1.p_reg[0][23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(23),
      Q => \G1.p_reg[0]\(23),
      R => '0'
    );
\G1.p_reg[0][24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(24),
      Q => \G1.p_reg[0]\(24),
      R => '0'
    );
\G1.p_reg[0][25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(25),
      Q => \G1.p_reg[0]\(25),
      R => '0'
    );
\G1.p_reg[0][26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(26),
      Q => \G1.p_reg[0]\(26),
      R => '0'
    );
\G1.p_reg[0][27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(27),
      Q => \G1.p_reg[0]\(27),
      R => '0'
    );
\G1.p_reg[0][28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(28),
      Q => \G1.p_reg[0]\(28),
      R => '0'
    );
\G1.p_reg[0][29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(29),
      Q => \G1.p_reg[0]\(29),
      R => '0'
    );
\G1.p_reg[0][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(2),
      Q => \G1.p_reg[0]\(2),
      R => '0'
    );
\G1.p_reg[0][30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(30),
      Q => \G1.p_reg[0]\(30),
      R => '0'
    );
\G1.p_reg[0][31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(31),
      Q => \G1.p_reg[0]\(31),
      R => '0'
    );
\G1.p_reg[0][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(3),
      Q => \G1.p_reg[0]\(3),
      R => '0'
    );
\G1.p_reg[0][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(4),
      Q => \G1.p_reg[0]\(4),
      R => '0'
    );
\G1.p_reg[0][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(5),
      Q => \G1.p_reg[0]\(5),
      R => '0'
    );
\G1.p_reg[0][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(6),
      Q => \G1.p_reg[0]\(6),
      R => '0'
    );
\G1.p_reg[0][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(7),
      Q => \G1.p_reg[0]\(7),
      R => '0'
    );
\G1.p_reg[0][8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(8),
      Q => \G1.p_reg[0]\(8),
      R => '0'
    );
\G1.p_reg[0][9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(9),
      Q => \G1.p_reg[0]\(9),
      R => '0'
    );
\G1.p_reg[1][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(0),
      Q => m_axis_dout_tdata(0),
      R => '0'
    );
\G1.p_reg[1][10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(10),
      Q => m_axis_dout_tdata(10),
      R => '0'
    );
\G1.p_reg[1][11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(11),
      Q => m_axis_dout_tdata(11),
      R => '0'
    );
\G1.p_reg[1][12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(12),
      Q => m_axis_dout_tdata(12),
      R => '0'
    );
\G1.p_reg[1][13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(13),
      Q => m_axis_dout_tdata(13),
      R => '0'
    );
\G1.p_reg[1][14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(14),
      Q => m_axis_dout_tdata(14),
      R => '0'
    );
\G1.p_reg[1][15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(15),
      Q => m_axis_dout_tdata(15),
      R => '0'
    );
\G1.p_reg[1][16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(16),
      Q => m_axis_dout_tdata(16),
      R => '0'
    );
\G1.p_reg[1][17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(17),
      Q => m_axis_dout_tdata(17),
      R => '0'
    );
\G1.p_reg[1][18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(18),
      Q => m_axis_dout_tdata(18),
      R => '0'
    );
\G1.p_reg[1][19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(19),
      Q => m_axis_dout_tdata(19),
      R => '0'
    );
\G1.p_reg[1][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(1),
      Q => m_axis_dout_tdata(1),
      R => '0'
    );
\G1.p_reg[1][20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(20),
      Q => m_axis_dout_tdata(20),
      R => '0'
    );
\G1.p_reg[1][21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(21),
      Q => m_axis_dout_tdata(21),
      R => '0'
    );
\G1.p_reg[1][22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(22),
      Q => m_axis_dout_tdata(22),
      R => '0'
    );
\G1.p_reg[1][23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(23),
      Q => m_axis_dout_tdata(23),
      R => '0'
    );
\G1.p_reg[1][24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(24),
      Q => m_axis_dout_tdata(24),
      R => '0'
    );
\G1.p_reg[1][25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(25),
      Q => m_axis_dout_tdata(25),
      R => '0'
    );
\G1.p_reg[1][26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(26),
      Q => m_axis_dout_tdata(26),
      R => '0'
    );
\G1.p_reg[1][27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(27),
      Q => m_axis_dout_tdata(27),
      R => '0'
    );
\G1.p_reg[1][28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(28),
      Q => m_axis_dout_tdata(28),
      R => '0'
    );
\G1.p_reg[1][29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(29),
      Q => m_axis_dout_tdata(29),
      R => '0'
    );
\G1.p_reg[1][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(2),
      Q => m_axis_dout_tdata(2),
      R => '0'
    );
\G1.p_reg[1][30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(30),
      Q => m_axis_dout_tdata(30),
      R => '0'
    );
\G1.p_reg[1][31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(31),
      Q => m_axis_dout_tdata(31),
      R => '0'
    );
\G1.p_reg[1][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(3),
      Q => m_axis_dout_tdata(3),
      R => '0'
    );
\G1.p_reg[1][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(4),
      Q => m_axis_dout_tdata(4),
      R => '0'
    );
\G1.p_reg[1][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(5),
      Q => m_axis_dout_tdata(5),
      R => '0'
    );
\G1.p_reg[1][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(6),
      Q => m_axis_dout_tdata(6),
      R => '0'
    );
\G1.p_reg[1][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(7),
      Q => m_axis_dout_tdata(7),
      R => '0'
    );
\G1.p_reg[1][8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(8),
      Q => m_axis_dout_tdata(8),
      R => '0'
    );
\G1.p_reg[1][9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(9),
      Q => m_axis_dout_tdata(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_9 is
  port (
    m_axis_dout_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    din : in STD_LOGIC_VECTOR ( 31 downto 0 );
    aclk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_9 : entity is "util_del_slv";
end dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_9;

architecture STRUCTURE of dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_9 is
  signal \G1.p_reg[0]\ : STD_LOGIC_VECTOR ( 31 downto 0 );
begin
\G1.p_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(0),
      Q => \G1.p_reg[0]\(0),
      R => '0'
    );
\G1.p_reg[0][10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(10),
      Q => \G1.p_reg[0]\(10),
      R => '0'
    );
\G1.p_reg[0][11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(11),
      Q => \G1.p_reg[0]\(11),
      R => '0'
    );
\G1.p_reg[0][12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(12),
      Q => \G1.p_reg[0]\(12),
      R => '0'
    );
\G1.p_reg[0][13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(13),
      Q => \G1.p_reg[0]\(13),
      R => '0'
    );
\G1.p_reg[0][14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(14),
      Q => \G1.p_reg[0]\(14),
      R => '0'
    );
\G1.p_reg[0][15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(15),
      Q => \G1.p_reg[0]\(15),
      R => '0'
    );
\G1.p_reg[0][16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(16),
      Q => \G1.p_reg[0]\(16),
      R => '0'
    );
\G1.p_reg[0][17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(17),
      Q => \G1.p_reg[0]\(17),
      R => '0'
    );
\G1.p_reg[0][18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(18),
      Q => \G1.p_reg[0]\(18),
      R => '0'
    );
\G1.p_reg[0][19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(19),
      Q => \G1.p_reg[0]\(19),
      R => '0'
    );
\G1.p_reg[0][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(1),
      Q => \G1.p_reg[0]\(1),
      R => '0'
    );
\G1.p_reg[0][20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(20),
      Q => \G1.p_reg[0]\(20),
      R => '0'
    );
\G1.p_reg[0][21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(21),
      Q => \G1.p_reg[0]\(21),
      R => '0'
    );
\G1.p_reg[0][22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(22),
      Q => \G1.p_reg[0]\(22),
      R => '0'
    );
\G1.p_reg[0][23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(23),
      Q => \G1.p_reg[0]\(23),
      R => '0'
    );
\G1.p_reg[0][24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(24),
      Q => \G1.p_reg[0]\(24),
      R => '0'
    );
\G1.p_reg[0][25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(25),
      Q => \G1.p_reg[0]\(25),
      R => '0'
    );
\G1.p_reg[0][26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(26),
      Q => \G1.p_reg[0]\(26),
      R => '0'
    );
\G1.p_reg[0][27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(27),
      Q => \G1.p_reg[0]\(27),
      R => '0'
    );
\G1.p_reg[0][28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(28),
      Q => \G1.p_reg[0]\(28),
      R => '0'
    );
\G1.p_reg[0][29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(29),
      Q => \G1.p_reg[0]\(29),
      R => '0'
    );
\G1.p_reg[0][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(2),
      Q => \G1.p_reg[0]\(2),
      R => '0'
    );
\G1.p_reg[0][30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(30),
      Q => \G1.p_reg[0]\(30),
      R => '0'
    );
\G1.p_reg[0][31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(31),
      Q => \G1.p_reg[0]\(31),
      R => '0'
    );
\G1.p_reg[0][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(3),
      Q => \G1.p_reg[0]\(3),
      R => '0'
    );
\G1.p_reg[0][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(4),
      Q => \G1.p_reg[0]\(4),
      R => '0'
    );
\G1.p_reg[0][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(5),
      Q => \G1.p_reg[0]\(5),
      R => '0'
    );
\G1.p_reg[0][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(6),
      Q => \G1.p_reg[0]\(6),
      R => '0'
    );
\G1.p_reg[0][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(7),
      Q => \G1.p_reg[0]\(7),
      R => '0'
    );
\G1.p_reg[0][8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(8),
      Q => \G1.p_reg[0]\(8),
      R => '0'
    );
\G1.p_reg[0][9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => din(9),
      Q => \G1.p_reg[0]\(9),
      R => '0'
    );
\G1.p_reg[1][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(0),
      Q => m_axis_dout_tdata(0),
      R => '0'
    );
\G1.p_reg[1][10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(10),
      Q => m_axis_dout_tdata(10),
      R => '0'
    );
\G1.p_reg[1][11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(11),
      Q => m_axis_dout_tdata(11),
      R => '0'
    );
\G1.p_reg[1][12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(12),
      Q => m_axis_dout_tdata(12),
      R => '0'
    );
\G1.p_reg[1][13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(13),
      Q => m_axis_dout_tdata(13),
      R => '0'
    );
\G1.p_reg[1][14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(14),
      Q => m_axis_dout_tdata(14),
      R => '0'
    );
\G1.p_reg[1][15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(15),
      Q => m_axis_dout_tdata(15),
      R => '0'
    );
\G1.p_reg[1][16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(16),
      Q => m_axis_dout_tdata(16),
      R => '0'
    );
\G1.p_reg[1][17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(17),
      Q => m_axis_dout_tdata(17),
      R => '0'
    );
\G1.p_reg[1][18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(18),
      Q => m_axis_dout_tdata(18),
      R => '0'
    );
\G1.p_reg[1][19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(19),
      Q => m_axis_dout_tdata(19),
      R => '0'
    );
\G1.p_reg[1][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(1),
      Q => m_axis_dout_tdata(1),
      R => '0'
    );
\G1.p_reg[1][20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(20),
      Q => m_axis_dout_tdata(20),
      R => '0'
    );
\G1.p_reg[1][21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(21),
      Q => m_axis_dout_tdata(21),
      R => '0'
    );
\G1.p_reg[1][22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(22),
      Q => m_axis_dout_tdata(22),
      R => '0'
    );
\G1.p_reg[1][23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(23),
      Q => m_axis_dout_tdata(23),
      R => '0'
    );
\G1.p_reg[1][24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(24),
      Q => m_axis_dout_tdata(24),
      R => '0'
    );
\G1.p_reg[1][25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(25),
      Q => m_axis_dout_tdata(25),
      R => '0'
    );
\G1.p_reg[1][26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(26),
      Q => m_axis_dout_tdata(26),
      R => '0'
    );
\G1.p_reg[1][27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(27),
      Q => m_axis_dout_tdata(27),
      R => '0'
    );
\G1.p_reg[1][28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(28),
      Q => m_axis_dout_tdata(28),
      R => '0'
    );
\G1.p_reg[1][29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(29),
      Q => m_axis_dout_tdata(29),
      R => '0'
    );
\G1.p_reg[1][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(2),
      Q => m_axis_dout_tdata(2),
      R => '0'
    );
\G1.p_reg[1][30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(30),
      Q => m_axis_dout_tdata(30),
      R => '0'
    );
\G1.p_reg[1][31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(31),
      Q => m_axis_dout_tdata(31),
      R => '0'
    );
\G1.p_reg[1][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(3),
      Q => m_axis_dout_tdata(3),
      R => '0'
    );
\G1.p_reg[1][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(4),
      Q => m_axis_dout_tdata(4),
      R => '0'
    );
\G1.p_reg[1][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(5),
      Q => m_axis_dout_tdata(5),
      R => '0'
    );
\G1.p_reg[1][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(6),
      Q => m_axis_dout_tdata(6),
      R => '0'
    );
\G1.p_reg[1][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(7),
      Q => m_axis_dout_tdata(7),
      R => '0'
    );
\G1.p_reg[1][8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(8),
      Q => m_axis_dout_tdata(8),
      R => '0'
    );
\G1.p_reg[1][9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[0]\(9),
      Q => m_axis_dout_tdata(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0\ is
  port (
    m_axis_dout_tuser : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    s_axis_din_tuser : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0\ : entity is "util_del_slv";
end \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0\ is
  signal \G1.p_reg[4][0]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][1]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][2]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][3]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][4]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][5]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][6]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][7]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][0]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][1]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][2]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][3]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][4]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][5]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][6]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][7]\ : STD_LOGIC;
  attribute srl_bus_name : string;
  attribute srl_bus_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name : string;
  attribute srl_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][0]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][1]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][1]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][1]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][2]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][2]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][2]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][3]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][3]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][3]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][4]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][4]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][4]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][5]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][5]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][5]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][6]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][6]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][6]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][7]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][7]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][7]_srl4 ";
begin
\G1.p_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(0),
      Q => \G1.p_reg_n_0_[0][0]\,
      R => '0'
    );
\G1.p_reg[0][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(1),
      Q => \G1.p_reg_n_0_[0][1]\,
      R => '0'
    );
\G1.p_reg[0][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(2),
      Q => \G1.p_reg_n_0_[0][2]\,
      R => '0'
    );
\G1.p_reg[0][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(3),
      Q => \G1.p_reg_n_0_[0][3]\,
      R => '0'
    );
\G1.p_reg[0][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(4),
      Q => \G1.p_reg_n_0_[0][4]\,
      R => '0'
    );
\G1.p_reg[0][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(5),
      Q => \G1.p_reg_n_0_[0][5]\,
      R => '0'
    );
\G1.p_reg[0][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(6),
      Q => \G1.p_reg_n_0_[0][6]\,
      R => '0'
    );
\G1.p_reg[0][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(7),
      Q => \G1.p_reg_n_0_[0][7]\,
      R => '0'
    );
\G1.p_reg[4][0]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][0]\,
      Q => \G1.p_reg[4][0]_srl4_n_0\
    );
\G1.p_reg[4][1]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][1]\,
      Q => \G1.p_reg[4][1]_srl4_n_0\
    );
\G1.p_reg[4][2]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][2]\,
      Q => \G1.p_reg[4][2]_srl4_n_0\
    );
\G1.p_reg[4][3]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][3]\,
      Q => \G1.p_reg[4][3]_srl4_n_0\
    );
\G1.p_reg[4][4]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][4]\,
      Q => \G1.p_reg[4][4]_srl4_n_0\
    );
\G1.p_reg[4][5]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][5]\,
      Q => \G1.p_reg[4][5]_srl4_n_0\
    );
\G1.p_reg[4][6]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][6]\,
      Q => \G1.p_reg[4][6]_srl4_n_0\
    );
\G1.p_reg[4][7]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][7]\,
      Q => \G1.p_reg[4][7]_srl4_n_0\
    );
\G1.p_reg[5][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][0]_srl4_n_0\,
      Q => m_axis_dout_tuser(0),
      R => '0'
    );
\G1.p_reg[5][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][1]_srl4_n_0\,
      Q => m_axis_dout_tuser(1),
      R => '0'
    );
\G1.p_reg[5][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][2]_srl4_n_0\,
      Q => m_axis_dout_tuser(2),
      R => '0'
    );
\G1.p_reg[5][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][3]_srl4_n_0\,
      Q => m_axis_dout_tuser(3),
      R => '0'
    );
\G1.p_reg[5][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][4]_srl4_n_0\,
      Q => m_axis_dout_tuser(4),
      R => '0'
    );
\G1.p_reg[5][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][5]_srl4_n_0\,
      Q => m_axis_dout_tuser(5),
      R => '0'
    );
\G1.p_reg[5][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][6]_srl4_n_0\,
      Q => m_axis_dout_tuser(6),
      R => '0'
    );
\G1.p_reg[5][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][7]_srl4_n_0\,
      Q => m_axis_dout_tuser(7),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_11\ is
  port (
    m_axis_dout_tuser : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    s_axis_din_tuser : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_11\ : entity is "util_del_slv";
end \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_11\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_11\ is
  signal \G1.p_reg[4][0]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][1]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][2]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][3]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][4]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][5]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][6]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][7]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][0]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][1]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][2]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][3]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][4]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][5]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][6]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][7]\ : STD_LOGIC;
  attribute srl_bus_name : string;
  attribute srl_bus_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name : string;
  attribute srl_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][0]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][1]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][1]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][1]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][2]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][2]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][2]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][3]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][3]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][3]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][4]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][4]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][4]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][5]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][5]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][5]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][6]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][6]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][6]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][7]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][7]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][7]_srl4 ";
begin
\G1.p_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(0),
      Q => \G1.p_reg_n_0_[0][0]\,
      R => '0'
    );
\G1.p_reg[0][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(1),
      Q => \G1.p_reg_n_0_[0][1]\,
      R => '0'
    );
\G1.p_reg[0][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(2),
      Q => \G1.p_reg_n_0_[0][2]\,
      R => '0'
    );
\G1.p_reg[0][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(3),
      Q => \G1.p_reg_n_0_[0][3]\,
      R => '0'
    );
\G1.p_reg[0][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(4),
      Q => \G1.p_reg_n_0_[0][4]\,
      R => '0'
    );
\G1.p_reg[0][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(5),
      Q => \G1.p_reg_n_0_[0][5]\,
      R => '0'
    );
\G1.p_reg[0][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(6),
      Q => \G1.p_reg_n_0_[0][6]\,
      R => '0'
    );
\G1.p_reg[0][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(7),
      Q => \G1.p_reg_n_0_[0][7]\,
      R => '0'
    );
\G1.p_reg[4][0]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][0]\,
      Q => \G1.p_reg[4][0]_srl4_n_0\
    );
\G1.p_reg[4][1]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][1]\,
      Q => \G1.p_reg[4][1]_srl4_n_0\
    );
\G1.p_reg[4][2]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][2]\,
      Q => \G1.p_reg[4][2]_srl4_n_0\
    );
\G1.p_reg[4][3]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][3]\,
      Q => \G1.p_reg[4][3]_srl4_n_0\
    );
\G1.p_reg[4][4]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][4]\,
      Q => \G1.p_reg[4][4]_srl4_n_0\
    );
\G1.p_reg[4][5]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][5]\,
      Q => \G1.p_reg[4][5]_srl4_n_0\
    );
\G1.p_reg[4][6]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][6]\,
      Q => \G1.p_reg[4][6]_srl4_n_0\
    );
\G1.p_reg[4][7]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][7]\,
      Q => \G1.p_reg[4][7]_srl4_n_0\
    );
\G1.p_reg[5][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][0]_srl4_n_0\,
      Q => m_axis_dout_tuser(0),
      R => '0'
    );
\G1.p_reg[5][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][1]_srl4_n_0\,
      Q => m_axis_dout_tuser(1),
      R => '0'
    );
\G1.p_reg[5][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][2]_srl4_n_0\,
      Q => m_axis_dout_tuser(2),
      R => '0'
    );
\G1.p_reg[5][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][3]_srl4_n_0\,
      Q => m_axis_dout_tuser(3),
      R => '0'
    );
\G1.p_reg[5][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][4]_srl4_n_0\,
      Q => m_axis_dout_tuser(4),
      R => '0'
    );
\G1.p_reg[5][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][5]_srl4_n_0\,
      Q => m_axis_dout_tuser(5),
      R => '0'
    );
\G1.p_reg[5][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][6]_srl4_n_0\,
      Q => m_axis_dout_tuser(6),
      R => '0'
    );
\G1.p_reg[5][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][7]_srl4_n_0\,
      Q => m_axis_dout_tuser(7),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_3\ is
  port (
    m_axis_dout_tuser : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    s_axis_din_tuser : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_3\ : entity is "util_del_slv";
end \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_3\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_3\ is
  signal \G1.p_reg[4][0]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][1]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][2]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][3]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][4]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][5]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][6]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][7]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][0]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][1]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][2]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][3]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][4]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][5]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][6]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][7]\ : STD_LOGIC;
  attribute srl_bus_name : string;
  attribute srl_bus_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name : string;
  attribute srl_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][0]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][1]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][1]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][1]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][2]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][2]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][2]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][3]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][3]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][3]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][4]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][4]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][4]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][5]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][5]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][5]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][6]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][6]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][6]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][7]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][7]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][7]_srl4 ";
begin
\G1.p_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(0),
      Q => \G1.p_reg_n_0_[0][0]\,
      R => '0'
    );
\G1.p_reg[0][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(1),
      Q => \G1.p_reg_n_0_[0][1]\,
      R => '0'
    );
\G1.p_reg[0][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(2),
      Q => \G1.p_reg_n_0_[0][2]\,
      R => '0'
    );
\G1.p_reg[0][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(3),
      Q => \G1.p_reg_n_0_[0][3]\,
      R => '0'
    );
\G1.p_reg[0][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(4),
      Q => \G1.p_reg_n_0_[0][4]\,
      R => '0'
    );
\G1.p_reg[0][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(5),
      Q => \G1.p_reg_n_0_[0][5]\,
      R => '0'
    );
\G1.p_reg[0][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(6),
      Q => \G1.p_reg_n_0_[0][6]\,
      R => '0'
    );
\G1.p_reg[0][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(7),
      Q => \G1.p_reg_n_0_[0][7]\,
      R => '0'
    );
\G1.p_reg[4][0]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][0]\,
      Q => \G1.p_reg[4][0]_srl4_n_0\
    );
\G1.p_reg[4][1]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][1]\,
      Q => \G1.p_reg[4][1]_srl4_n_0\
    );
\G1.p_reg[4][2]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][2]\,
      Q => \G1.p_reg[4][2]_srl4_n_0\
    );
\G1.p_reg[4][3]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][3]\,
      Q => \G1.p_reg[4][3]_srl4_n_0\
    );
\G1.p_reg[4][4]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][4]\,
      Q => \G1.p_reg[4][4]_srl4_n_0\
    );
\G1.p_reg[4][5]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][5]\,
      Q => \G1.p_reg[4][5]_srl4_n_0\
    );
\G1.p_reg[4][6]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][6]\,
      Q => \G1.p_reg[4][6]_srl4_n_0\
    );
\G1.p_reg[4][7]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][7]\,
      Q => \G1.p_reg[4][7]_srl4_n_0\
    );
\G1.p_reg[5][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][0]_srl4_n_0\,
      Q => m_axis_dout_tuser(0),
      R => '0'
    );
\G1.p_reg[5][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][1]_srl4_n_0\,
      Q => m_axis_dout_tuser(1),
      R => '0'
    );
\G1.p_reg[5][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][2]_srl4_n_0\,
      Q => m_axis_dout_tuser(2),
      R => '0'
    );
\G1.p_reg[5][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][3]_srl4_n_0\,
      Q => m_axis_dout_tuser(3),
      R => '0'
    );
\G1.p_reg[5][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][4]_srl4_n_0\,
      Q => m_axis_dout_tuser(4),
      R => '0'
    );
\G1.p_reg[5][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][5]_srl4_n_0\,
      Q => m_axis_dout_tuser(5),
      R => '0'
    );
\G1.p_reg[5][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][6]_srl4_n_0\,
      Q => m_axis_dout_tuser(6),
      R => '0'
    );
\G1.p_reg[5][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][7]_srl4_n_0\,
      Q => m_axis_dout_tuser(7),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_7\ is
  port (
    m_axis_dout_tuser : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    s_axis_din_tuser : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_7\ : entity is "util_del_slv";
end \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_7\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_7\ is
  signal \G1.p_reg[4][0]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][1]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][2]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][3]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][4]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][5]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][6]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg[4][7]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][0]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][1]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][2]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][3]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][4]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][5]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][6]\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][7]\ : STD_LOGIC;
  attribute srl_bus_name : string;
  attribute srl_bus_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name : string;
  attribute srl_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][0]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][1]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][1]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][1]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][2]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][2]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][2]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][3]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][3]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][3]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][4]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][4]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][4]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][5]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][5]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][5]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][6]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][6]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][6]_srl4 ";
  attribute srl_bus_name of \G1.p_reg[4][7]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] ";
  attribute srl_name of \G1.p_reg[4][7]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][7]_srl4 ";
begin
\G1.p_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(0),
      Q => \G1.p_reg_n_0_[0][0]\,
      R => '0'
    );
\G1.p_reg[0][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(1),
      Q => \G1.p_reg_n_0_[0][1]\,
      R => '0'
    );
\G1.p_reg[0][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(2),
      Q => \G1.p_reg_n_0_[0][2]\,
      R => '0'
    );
\G1.p_reg[0][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(3),
      Q => \G1.p_reg_n_0_[0][3]\,
      R => '0'
    );
\G1.p_reg[0][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(4),
      Q => \G1.p_reg_n_0_[0][4]\,
      R => '0'
    );
\G1.p_reg[0][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(5),
      Q => \G1.p_reg_n_0_[0][5]\,
      R => '0'
    );
\G1.p_reg[0][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(6),
      Q => \G1.p_reg_n_0_[0][6]\,
      R => '0'
    );
\G1.p_reg[0][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tuser(7),
      Q => \G1.p_reg_n_0_[0][7]\,
      R => '0'
    );
\G1.p_reg[4][0]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][0]\,
      Q => \G1.p_reg[4][0]_srl4_n_0\
    );
\G1.p_reg[4][1]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][1]\,
      Q => \G1.p_reg[4][1]_srl4_n_0\
    );
\G1.p_reg[4][2]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][2]\,
      Q => \G1.p_reg[4][2]_srl4_n_0\
    );
\G1.p_reg[4][3]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][3]\,
      Q => \G1.p_reg[4][3]_srl4_n_0\
    );
\G1.p_reg[4][4]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][4]\,
      Q => \G1.p_reg[4][4]_srl4_n_0\
    );
\G1.p_reg[4][5]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][5]\,
      Q => \G1.p_reg[4][5]_srl4_n_0\
    );
\G1.p_reg[4][6]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][6]\,
      Q => \G1.p_reg[4][6]_srl4_n_0\
    );
\G1.p_reg[4][7]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][7]\,
      Q => \G1.p_reg[4][7]_srl4_n_0\
    );
\G1.p_reg[5][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][0]_srl4_n_0\,
      Q => m_axis_dout_tuser(0),
      R => '0'
    );
\G1.p_reg[5][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][1]_srl4_n_0\,
      Q => m_axis_dout_tuser(1),
      R => '0'
    );
\G1.p_reg[5][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][2]_srl4_n_0\,
      Q => m_axis_dout_tuser(2),
      R => '0'
    );
\G1.p_reg[5][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][3]_srl4_n_0\,
      Q => m_axis_dout_tuser(3),
      R => '0'
    );
\G1.p_reg[5][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][4]_srl4_n_0\,
      Q => m_axis_dout_tuser(4),
      R => '0'
    );
\G1.p_reg[5][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][5]_srl4_n_0\,
      Q => m_axis_dout_tuser(5),
      R => '0'
    );
\G1.p_reg[5][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][6]_srl4_n_0\,
      Q => m_axis_dout_tuser(6),
      R => '0'
    );
\G1.p_reg[5][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][7]_srl4_n_0\,
      Q => m_axis_dout_tuser(7),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1\ is
  port (
    m_axis_dout_tlast : out STD_LOGIC;
    aclk : in STD_LOGIC;
    s_axis_din_tlast : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1\ : entity is "util_del_slv";
end \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1\ is
  signal \G1.p_reg[4][0]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][0]\ : STD_LOGIC;
  attribute srl_bus_name : string;
  attribute srl_bus_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tlast_pipe/G1.p_reg[4] ";
  attribute srl_name : string;
  attribute srl_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tlast_pipe/G1.p_reg[4][0]_srl4 ";
begin
\G1.p_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tlast,
      Q => \G1.p_reg_n_0_[0][0]\,
      R => '0'
    );
\G1.p_reg[4][0]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][0]\,
      Q => \G1.p_reg[4][0]_srl4_n_0\
    );
\G1.p_reg[5][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][0]_srl4_n_0\,
      Q => m_axis_dout_tlast,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_0\ is
  port (
    m_axis_dout_tvalid : out STD_LOGIC;
    aclk : in STD_LOGIC;
    s_axis_din_tvalid : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_0\ : entity is "util_del_slv";
end \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_0\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_0\ is
  signal \G1.p_reg[4][0]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][0]\ : STD_LOGIC;
  attribute srl_bus_name : string;
  attribute srl_bus_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tvalid_pipe/G1.p_reg[4] ";
  attribute srl_name : string;
  attribute srl_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tvalid_pipe/G1.p_reg[4][0]_srl4 ";
begin
\G1.p_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tvalid,
      Q => \G1.p_reg_n_0_[0][0]\,
      R => '0'
    );
\G1.p_reg[4][0]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][0]\,
      Q => \G1.p_reg[4][0]_srl4_n_0\
    );
\G1.p_reg[5][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][0]_srl4_n_0\,
      Q => m_axis_dout_tvalid,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_10\ is
  port (
    m_axis_dout_tlast : out STD_LOGIC;
    aclk : in STD_LOGIC;
    s_axis_din_tlast : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_10\ : entity is "util_del_slv";
end \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_10\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_10\ is
  signal \G1.p_reg[4][0]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][0]\ : STD_LOGIC;
  attribute srl_bus_name : string;
  attribute srl_bus_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tlast_pipe/G1.p_reg[4] ";
  attribute srl_name : string;
  attribute srl_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tlast_pipe/G1.p_reg[4][0]_srl4 ";
begin
\G1.p_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tlast,
      Q => \G1.p_reg_n_0_[0][0]\,
      R => '0'
    );
\G1.p_reg[4][0]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][0]\,
      Q => \G1.p_reg[4][0]_srl4_n_0\
    );
\G1.p_reg[5][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][0]_srl4_n_0\,
      Q => m_axis_dout_tlast,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_12\ is
  port (
    m_axis_dout_tvalid : out STD_LOGIC;
    aclk : in STD_LOGIC;
    s_axis_din_tvalid : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_12\ : entity is "util_del_slv";
end \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_12\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_12\ is
  signal \G1.p_reg[4][0]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][0]\ : STD_LOGIC;
  attribute srl_bus_name : string;
  attribute srl_bus_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tvalid_pipe/G1.p_reg[4] ";
  attribute srl_name : string;
  attribute srl_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tvalid_pipe/G1.p_reg[4][0]_srl4 ";
begin
\G1.p_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tvalid,
      Q => \G1.p_reg_n_0_[0][0]\,
      R => '0'
    );
\G1.p_reg[4][0]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][0]\,
      Q => \G1.p_reg[4][0]_srl4_n_0\
    );
\G1.p_reg[5][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][0]_srl4_n_0\,
      Q => m_axis_dout_tvalid,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_2\ is
  port (
    m_axis_dout_tlast : out STD_LOGIC;
    aclk : in STD_LOGIC;
    s_axis_din_tlast : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_2\ : entity is "util_del_slv";
end \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_2\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_2\ is
  signal \G1.p_reg[4][0]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][0]\ : STD_LOGIC;
  attribute srl_bus_name : string;
  attribute srl_bus_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tlast_pipe/G1.p_reg[4] ";
  attribute srl_name : string;
  attribute srl_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tlast_pipe/G1.p_reg[4][0]_srl4 ";
begin
\G1.p_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tlast,
      Q => \G1.p_reg_n_0_[0][0]\,
      R => '0'
    );
\G1.p_reg[4][0]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][0]\,
      Q => \G1.p_reg[4][0]_srl4_n_0\
    );
\G1.p_reg[5][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][0]_srl4_n_0\,
      Q => m_axis_dout_tlast,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_4\ is
  port (
    m_axis_dout_tvalid : out STD_LOGIC;
    aclk : in STD_LOGIC;
    s_axis_din_tvalid : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_4\ : entity is "util_del_slv";
end \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_4\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_4\ is
  signal \G1.p_reg[4][0]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][0]\ : STD_LOGIC;
  attribute srl_bus_name : string;
  attribute srl_bus_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tvalid_pipe/G1.p_reg[4] ";
  attribute srl_name : string;
  attribute srl_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tvalid_pipe/G1.p_reg[4][0]_srl4 ";
begin
\G1.p_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tvalid,
      Q => \G1.p_reg_n_0_[0][0]\,
      R => '0'
    );
\G1.p_reg[4][0]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][0]\,
      Q => \G1.p_reg[4][0]_srl4_n_0\
    );
\G1.p_reg[5][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][0]_srl4_n_0\,
      Q => m_axis_dout_tvalid,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_6\ is
  port (
    m_axis_dout_tlast : out STD_LOGIC;
    aclk : in STD_LOGIC;
    s_axis_din_tlast : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_6\ : entity is "util_del_slv";
end \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_6\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_6\ is
  signal \G1.p_reg[4][0]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][0]\ : STD_LOGIC;
  attribute srl_bus_name : string;
  attribute srl_bus_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tlast_pipe/G1.p_reg[4] ";
  attribute srl_name : string;
  attribute srl_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tlast_pipe/G1.p_reg[4][0]_srl4 ";
begin
\G1.p_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tlast,
      Q => \G1.p_reg_n_0_[0][0]\,
      R => '0'
    );
\G1.p_reg[4][0]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][0]\,
      Q => \G1.p_reg[4][0]_srl4_n_0\
    );
\G1.p_reg[5][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][0]_srl4_n_0\,
      Q => m_axis_dout_tlast,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_8\ is
  port (
    m_axis_dout_tvalid : out STD_LOGIC;
    aclk : in STD_LOGIC;
    s_axis_din_tvalid : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_8\ : entity is "util_del_slv";
end \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_8\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_8\ is
  signal \G1.p_reg[4][0]_srl4_n_0\ : STD_LOGIC;
  signal \G1.p_reg_n_0_[0][0]\ : STD_LOGIC;
  attribute srl_bus_name : string;
  attribute srl_bus_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tvalid_pipe/G1.p_reg[4] ";
  attribute srl_name : string;
  attribute srl_name of \G1.p_reg[4][0]_srl4\ : label is "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tvalid_pipe/G1.p_reg[4][0]_srl4 ";
begin
\G1.p_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => s_axis_din_tvalid,
      Q => \G1.p_reg_n_0_[0][0]\,
      R => '0'
    );
\G1.p_reg[4][0]_srl4\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => aclk,
      D => \G1.p_reg_n_0_[0][0]\,
      Q => \G1.p_reg[4][0]_srl4_n_0\
    );
\G1.p_reg[5][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => \G1.p_reg[4][0]_srl4_n_0\,
      Q => m_axis_dout_tvalid,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single is
  port (
    src_clk : in STD_LOGIC;
    src_in : in STD_LOGIC;
    dest_clk : in STD_LOGIC;
    dest_out : out STD_LOGIC
  );
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single : entity is 2;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single : entity is 0;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single : entity is "xpm_cdc_single";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single : entity is 0;
  attribute SRC_INPUT_REG : integer;
  attribute SRC_INPUT_REG of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single : entity is 0;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single : entity is "SINGLE";
end dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single;

architecture STRUCTURE of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single is
  signal syncstages_ff : STD_LOGIC_VECTOR ( 1 downto 0 );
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
begin
  dest_out <= syncstages_ff(1);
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
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__10\ is
  port (
    src_clk : in STD_LOGIC;
    src_in : in STD_LOGIC;
    dest_clk : in STD_LOGIC;
    dest_out : out STD_LOGIC
  );
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__10\ : entity is 2;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__10\ : entity is 0;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__10\ : entity is "xpm_cdc_single";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__10\ : entity is 0;
  attribute SRC_INPUT_REG : integer;
  attribute SRC_INPUT_REG of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__10\ : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__10\ : entity is 0;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__10\ : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__10\ : entity is "SINGLE";
end \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__10\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__10\ is
  signal syncstages_ff : STD_LOGIC_VECTOR ( 1 downto 0 );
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
begin
  dest_out <= syncstages_ff(1);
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
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__11\ is
  port (
    src_clk : in STD_LOGIC;
    src_in : in STD_LOGIC;
    dest_clk : in STD_LOGIC;
    dest_out : out STD_LOGIC
  );
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__11\ : entity is 2;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__11\ : entity is 0;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__11\ : entity is "xpm_cdc_single";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__11\ : entity is 0;
  attribute SRC_INPUT_REG : integer;
  attribute SRC_INPUT_REG of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__11\ : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__11\ : entity is 0;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__11\ : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__11\ : entity is "SINGLE";
end \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__11\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__11\ is
  signal syncstages_ff : STD_LOGIC_VECTOR ( 1 downto 0 );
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
begin
  dest_out <= syncstages_ff(1);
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
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__12\ is
  port (
    src_clk : in STD_LOGIC;
    src_in : in STD_LOGIC;
    dest_clk : in STD_LOGIC;
    dest_out : out STD_LOGIC
  );
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__12\ : entity is 2;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__12\ : entity is 0;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__12\ : entity is "xpm_cdc_single";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__12\ : entity is 0;
  attribute SRC_INPUT_REG : integer;
  attribute SRC_INPUT_REG of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__12\ : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__12\ : entity is 0;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__12\ : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__12\ : entity is "SINGLE";
end \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__12\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__12\ is
  signal syncstages_ff : STD_LOGIC_VECTOR ( 1 downto 0 );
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
begin
  dest_out <= syncstages_ff(1);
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
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__13\ is
  port (
    src_clk : in STD_LOGIC;
    src_in : in STD_LOGIC;
    dest_clk : in STD_LOGIC;
    dest_out : out STD_LOGIC
  );
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__13\ : entity is 2;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__13\ : entity is 0;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__13\ : entity is "xpm_cdc_single";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__13\ : entity is 0;
  attribute SRC_INPUT_REG : integer;
  attribute SRC_INPUT_REG of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__13\ : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__13\ : entity is 0;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__13\ : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__13\ : entity is "SINGLE";
end \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__13\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__13\ is
  signal syncstages_ff : STD_LOGIC_VECTOR ( 1 downto 0 );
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
begin
  dest_out <= syncstages_ff(1);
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
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__14\ is
  port (
    src_clk : in STD_LOGIC;
    src_in : in STD_LOGIC;
    dest_clk : in STD_LOGIC;
    dest_out : out STD_LOGIC
  );
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__14\ : entity is 2;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__14\ : entity is 0;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__14\ : entity is "xpm_cdc_single";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__14\ : entity is 0;
  attribute SRC_INPUT_REG : integer;
  attribute SRC_INPUT_REG of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__14\ : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__14\ : entity is 0;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__14\ : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__14\ : entity is "SINGLE";
end \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__14\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__14\ is
  signal syncstages_ff : STD_LOGIC_VECTOR ( 1 downto 0 );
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
begin
  dest_out <= syncstages_ff(1);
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
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__8\ is
  port (
    src_clk : in STD_LOGIC;
    src_in : in STD_LOGIC;
    dest_clk : in STD_LOGIC;
    dest_out : out STD_LOGIC
  );
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__8\ : entity is 2;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__8\ : entity is 0;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__8\ : entity is "xpm_cdc_single";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__8\ : entity is 0;
  attribute SRC_INPUT_REG : integer;
  attribute SRC_INPUT_REG of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__8\ : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__8\ : entity is 0;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__8\ : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__8\ : entity is "SINGLE";
end \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__8\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__8\ is
  signal syncstages_ff : STD_LOGIC_VECTOR ( 1 downto 0 );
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
begin
  dest_out <= syncstages_ff(1);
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
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__9\ is
  port (
    src_clk : in STD_LOGIC;
    src_in : in STD_LOGIC;
    dest_clk : in STD_LOGIC;
    dest_out : out STD_LOGIC
  );
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__9\ : entity is 2;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__9\ : entity is 0;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__9\ : entity is "xpm_cdc_single";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__9\ : entity is 0;
  attribute SRC_INPUT_REG : integer;
  attribute SRC_INPUT_REG of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__9\ : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__9\ : entity is 0;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__9\ : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__9\ : entity is "SINGLE";
end \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__9\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__9\ is
  signal syncstages_ff : STD_LOGIC_VECTOR ( 1 downto 0 );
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
begin
  dest_out <= syncstages_ff(1);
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
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg is
  port (
    s_axi_ctrl_awready : out STD_LOGIC;
    s_axi_ctrl_wready : out STD_LOGIC;
    s_axi_ctrl_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_ctrl_bvalid : out STD_LOGIC;
    m_axis_tdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    m_axis_tvalid : out STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_ctrl_arready : out STD_LOGIC;
    s_axi_ctrl_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_ctrl_rvalid : out STD_LOGIC;
    s_axi_ctrl_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_ctrl_aclk : in STD_LOGIC;
    s_axi_ctrl_aresetn_d : in STD_LOGIC;
    s_axi_ctrl_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_ctrl_awvalid : in STD_LOGIC;
    s_axi_ctrl_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_ctrl_wvalid : in STD_LOGIC;
    s_axi_ctrl_bready : in STD_LOGIC;
    m_axis_tready : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_ctrl_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_ctrl_arvalid : in STD_LOGIC;
    s_axi_ctrl_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg : entity is "dfe_reg";
end dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg;

architecture STRUCTURE of dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg is
  signal i_dfe_reg_s2mm_n_36 : STD_LOGIC;
  signal i_dfe_reg_s2mm_n_37 : STD_LOGIC;
  signal i_dfe_reg_s2mm_n_38 : STD_LOGIC;
  signal i_dfe_reg_s2mm_n_39 : STD_LOGIC;
  signal \^m_axis_tdata\ : STD_LOGIC_VECTOR ( 127 downto 0 );
  attribute c_addr_width : integer;
  attribute c_addr_width of i_dfe_reg_mm2s : label is 32;
  attribute c_data_width : integer;
  attribute c_data_width of i_dfe_reg_mm2s : label is 32;
  attribute c_n_regs : integer;
  attribute c_n_regs of i_dfe_reg_mm2s : label is 4;
  attribute c_addr_width of i_dfe_reg_s2mm : label is 32;
  attribute c_data_width of i_dfe_reg_s2mm : label is 32;
  attribute c_n_regs of i_dfe_reg_s2mm : label is 4;
begin
  m_axis_tdata(127 downto 0) <= \^m_axis_tdata\(127 downto 0);
i_dfe_reg_mm2s: entity work.dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_mm2s
     port map (
      aclk => s_axi_ctrl_aclk,
      aresetn => s_axi_ctrl_aresetn_d,
      m_axis_tdata(127 downto 0) => \^m_axis_tdata\(127 downto 0),
      m_axis_tready(3 downto 0) => m_axis_tready(3 downto 0),
      m_axis_tvalid(3 downto 0) => m_axis_tvalid(3 downto 0),
      s_axi_awaddr(31 downto 0) => s_axi_ctrl_awaddr(31 downto 0),
      s_axi_awready => s_axi_ctrl_awready,
      s_axi_awvalid => s_axi_ctrl_awvalid,
      s_axi_bready => s_axi_ctrl_bready,
      s_axi_bresp(1 downto 0) => s_axi_ctrl_bresp(1 downto 0),
      s_axi_bvalid => s_axi_ctrl_bvalid,
      s_axi_wdata(31 downto 0) => s_axi_ctrl_wdata(31 downto 0),
      s_axi_wready => s_axi_ctrl_wready,
      s_axi_wvalid => s_axi_ctrl_wvalid,
      stream_mode(3 downto 0) => B"1111"
    );
i_dfe_reg_s2mm: entity work.dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_s2mm
     port map (
      aclk => s_axi_ctrl_aclk,
      aresetn => s_axi_ctrl_aresetn_d,
      s_axi_araddr(31 downto 0) => s_axi_ctrl_araddr(31 downto 0),
      s_axi_arready => s_axi_ctrl_arready,
      s_axi_arvalid => s_axi_ctrl_arvalid,
      s_axi_rdata(31 downto 0) => s_axi_ctrl_rdata(31 downto 0),
      s_axi_rready => s_axi_ctrl_rready,
      s_axi_rresp(1 downto 0) => s_axi_ctrl_rresp(1 downto 0),
      s_axi_rvalid => s_axi_ctrl_rvalid,
      s_axis_tdata(127 downto 126) => \^m_axis_tdata\(127 downto 126),
      s_axis_tdata(125 downto 112) => B"00000000000000",
      s_axis_tdata(111 downto 94) => \^m_axis_tdata\(111 downto 94),
      s_axis_tdata(93 downto 80) => B"00000000000000",
      s_axis_tdata(79 downto 62) => \^m_axis_tdata\(79 downto 62),
      s_axis_tdata(61 downto 48) => B"00000000000000",
      s_axis_tdata(47 downto 30) => \^m_axis_tdata\(47 downto 30),
      s_axis_tdata(29 downto 16) => B"00000000000000",
      s_axis_tdata(15 downto 0) => \^m_axis_tdata\(15 downto 0),
      s_axis_tready(3) => i_dfe_reg_s2mm_n_36,
      s_axis_tready(2) => i_dfe_reg_s2mm_n_37,
      s_axis_tready(1) => i_dfe_reg_s2mm_n_38,
      s_axis_tready(0) => i_dfe_reg_s2mm_n_39,
      s_axis_tvalid(3 downto 0) => B"1111",
      stream_mode(3 downto 0) => B"0000"
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap is
  port (
    aclk : in STD_LOGIC;
    i_gain : in STD_LOGIC_VECTOR ( 15 downto 0 );
    q_gain : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axis_din_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_din_tuser : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axis_din_tlast : in STD_LOGIC;
    s_axis_din_tvalid : in STD_LOGIC;
    m_axis_dout_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_dout_tuser : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axis_dout_tlast : out STD_LOGIC;
    m_axis_dout_tvalid : out STD_LOGIC
  );
  attribute C_ANTENNAS : integer;
  attribute C_ANTENNAS of dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap : entity is 1;
  attribute C_HAS_GAIN : integer;
  attribute C_HAS_GAIN of dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap : entity is 1;
  attribute C_OUTPUT_REG : integer;
  attribute C_OUTPUT_REG of dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap : entity is 2;
  attribute C_PHASES : integer;
  attribute C_PHASES of dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap : entity is 1;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap : entity is "iq_scale_add_wrap";
end dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap;

architecture STRUCTURE of dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap is
  signal scale_tdata : STD_LOGIC_VECTOR ( 31 downto 0 );
begin
\g_gain.g_iq_scale[0].i_iq_scale\: entity work.dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add
     port map (
      aclk => aclk,
      i_gain(15 downto 0) => i_gain(15 downto 0),
      q_gain(15 downto 0) => q_gain(15 downto 0),
      xin_iq(31 downto 0) => s_axis_din_tdata(31 downto 0),
      yin_iq(31 downto 0) => B"00000000000000000000000000000000",
      zout_iq(31 downto 0) => scale_tdata(31 downto 0)
    );
\g_gain.i_tdata_pipe\: entity work.dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv
     port map (
      D(31 downto 0) => scale_tdata(31 downto 0),
      aclk => aclk,
      m_axis_dout_tdata(31 downto 0) => m_axis_dout_tdata(31 downto 0)
    );
\g_gain.i_tlast_pipe\: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1\
     port map (
      aclk => aclk,
      m_axis_dout_tlast => m_axis_dout_tlast,
      s_axis_din_tlast => s_axis_din_tlast
    );
\g_gain.i_tuser_pipe\: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0\
     port map (
      aclk => aclk,
      m_axis_dout_tuser(7 downto 0) => m_axis_dout_tuser(7 downto 0),
      s_axis_din_tuser(7 downto 0) => s_axis_din_tuser(7 downto 0)
    );
\g_gain.i_tvalid_pipe\: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_0\
     port map (
      aclk => aclk,
      m_axis_dout_tvalid => m_axis_dout_tvalid,
      s_axis_din_tvalid => s_axis_din_tvalid
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__4\ is
  port (
    aclk : in STD_LOGIC;
    i_gain : in STD_LOGIC_VECTOR ( 15 downto 0 );
    q_gain : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axis_din_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_din_tuser : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axis_din_tlast : in STD_LOGIC;
    s_axis_din_tvalid : in STD_LOGIC;
    m_axis_dout_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_dout_tuser : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axis_dout_tlast : out STD_LOGIC;
    m_axis_dout_tvalid : out STD_LOGIC
  );
  attribute C_ANTENNAS : integer;
  attribute C_ANTENNAS of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__4\ : entity is 1;
  attribute C_HAS_GAIN : integer;
  attribute C_HAS_GAIN of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__4\ : entity is 1;
  attribute C_OUTPUT_REG : integer;
  attribute C_OUTPUT_REG of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__4\ : entity is 2;
  attribute C_PHASES : integer;
  attribute C_PHASES of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__4\ : entity is 1;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__4\ : entity is "iq_scale_add_wrap";
end \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__4\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__4\ is
  signal scale_tdata : STD_LOGIC_VECTOR ( 31 downto 0 );
begin
\g_gain.g_iq_scale[0].i_iq_scale\: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__4\
     port map (
      aclk => aclk,
      i_gain(15 downto 0) => i_gain(15 downto 0),
      q_gain(15 downto 0) => q_gain(15 downto 0),
      xin_iq(31 downto 0) => s_axis_din_tdata(31 downto 0),
      yin_iq(31 downto 0) => B"00000000000000000000000000000000",
      zout_iq(31 downto 0) => scale_tdata(31 downto 0)
    );
\g_gain.i_tdata_pipe\: entity work.dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_9
     port map (
      aclk => aclk,
      din(31 downto 0) => scale_tdata(31 downto 0),
      m_axis_dout_tdata(31 downto 0) => m_axis_dout_tdata(31 downto 0)
    );
\g_gain.i_tlast_pipe\: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_10\
     port map (
      aclk => aclk,
      m_axis_dout_tlast => m_axis_dout_tlast,
      s_axis_din_tlast => s_axis_din_tlast
    );
\g_gain.i_tuser_pipe\: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_11\
     port map (
      aclk => aclk,
      m_axis_dout_tuser(7 downto 0) => m_axis_dout_tuser(7 downto 0),
      s_axis_din_tuser(7 downto 0) => s_axis_din_tuser(7 downto 0)
    );
\g_gain.i_tvalid_pipe\: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_12\
     port map (
      aclk => aclk,
      m_axis_dout_tvalid => m_axis_dout_tvalid,
      s_axis_din_tvalid => s_axis_din_tvalid
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__5\ is
  port (
    aclk : in STD_LOGIC;
    i_gain : in STD_LOGIC_VECTOR ( 15 downto 0 );
    q_gain : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axis_din_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_din_tuser : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axis_din_tlast : in STD_LOGIC;
    s_axis_din_tvalid : in STD_LOGIC;
    m_axis_dout_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_dout_tuser : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axis_dout_tlast : out STD_LOGIC;
    m_axis_dout_tvalid : out STD_LOGIC
  );
  attribute C_ANTENNAS : integer;
  attribute C_ANTENNAS of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__5\ : entity is 1;
  attribute C_HAS_GAIN : integer;
  attribute C_HAS_GAIN of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__5\ : entity is 1;
  attribute C_OUTPUT_REG : integer;
  attribute C_OUTPUT_REG of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__5\ : entity is 2;
  attribute C_PHASES : integer;
  attribute C_PHASES of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__5\ : entity is 1;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__5\ : entity is "iq_scale_add_wrap";
end \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__5\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__5\ is
  signal scale_tdata : STD_LOGIC_VECTOR ( 31 downto 0 );
begin
\g_gain.g_iq_scale[0].i_iq_scale\: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__5\
     port map (
      aclk => aclk,
      i_gain(15 downto 0) => i_gain(15 downto 0),
      q_gain(15 downto 0) => q_gain(15 downto 0),
      xin_iq(31 downto 0) => s_axis_din_tdata(31 downto 0),
      yin_iq(31 downto 0) => B"00000000000000000000000000000000",
      zout_iq(31 downto 0) => scale_tdata(31 downto 0)
    );
\g_gain.i_tdata_pipe\: entity work.dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_5
     port map (
      aclk => aclk,
      din(31 downto 0) => scale_tdata(31 downto 0),
      m_axis_dout_tdata(31 downto 0) => m_axis_dout_tdata(31 downto 0)
    );
\g_gain.i_tlast_pipe\: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_6\
     port map (
      aclk => aclk,
      m_axis_dout_tlast => m_axis_dout_tlast,
      s_axis_din_tlast => s_axis_din_tlast
    );
\g_gain.i_tuser_pipe\: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_7\
     port map (
      aclk => aclk,
      m_axis_dout_tuser(7 downto 0) => m_axis_dout_tuser(7 downto 0),
      s_axis_din_tuser(7 downto 0) => s_axis_din_tuser(7 downto 0)
    );
\g_gain.i_tvalid_pipe\: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_8\
     port map (
      aclk => aclk,
      m_axis_dout_tvalid => m_axis_dout_tvalid,
      s_axis_din_tvalid => s_axis_din_tvalid
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__6\ is
  port (
    aclk : in STD_LOGIC;
    i_gain : in STD_LOGIC_VECTOR ( 15 downto 0 );
    q_gain : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axis_din_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_din_tuser : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axis_din_tlast : in STD_LOGIC;
    s_axis_din_tvalid : in STD_LOGIC;
    m_axis_dout_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_dout_tuser : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axis_dout_tlast : out STD_LOGIC;
    m_axis_dout_tvalid : out STD_LOGIC
  );
  attribute C_ANTENNAS : integer;
  attribute C_ANTENNAS of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__6\ : entity is 1;
  attribute C_HAS_GAIN : integer;
  attribute C_HAS_GAIN of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__6\ : entity is 1;
  attribute C_OUTPUT_REG : integer;
  attribute C_OUTPUT_REG of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__6\ : entity is 2;
  attribute C_PHASES : integer;
  attribute C_PHASES of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__6\ : entity is 1;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__6\ : entity is "iq_scale_add_wrap";
end \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__6\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__6\ is
  signal scale_tdata : STD_LOGIC_VECTOR ( 31 downto 0 );
begin
\g_gain.g_iq_scale[0].i_iq_scale\: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__6\
     port map (
      aclk => aclk,
      i_gain(15 downto 0) => i_gain(15 downto 0),
      q_gain(15 downto 0) => q_gain(15 downto 0),
      xin_iq(31 downto 0) => s_axis_din_tdata(31 downto 0),
      yin_iq(31 downto 0) => B"00000000000000000000000000000000",
      zout_iq(31 downto 0) => scale_tdata(31 downto 0)
    );
\g_gain.i_tdata_pipe\: entity work.dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_1
     port map (
      aclk => aclk,
      din(31 downto 0) => scale_tdata(31 downto 0),
      m_axis_dout_tdata(31 downto 0) => m_axis_dout_tdata(31 downto 0)
    );
\g_gain.i_tlast_pipe\: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_2\
     port map (
      aclk => aclk,
      m_axis_dout_tlast => m_axis_dout_tlast,
      s_axis_din_tlast => s_axis_din_tlast
    );
\g_gain.i_tuser_pipe\: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_3\
     port map (
      aclk => aclk,
      m_axis_dout_tuser(7 downto 0) => m_axis_dout_tuser(7 downto 0),
      s_axis_din_tuser(7 downto 0) => s_axis_din_tuser(7 downto 0)
    );
\g_gain.i_tvalid_pipe\: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_4\
     port map (
      aclk => aclk,
      m_axis_dout_tvalid => m_axis_dout_tvalid,
      s_axis_din_tvalid => s_axis_din_tvalid
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake is
  port (
    src_clk : in STD_LOGIC;
    src_in : in STD_LOGIC_VECTOR ( 31 downto 0 );
    src_send : in STD_LOGIC;
    src_rcv : out STD_LOGIC;
    dest_clk : in STD_LOGIC;
    dest_out : out STD_LOGIC_VECTOR ( 31 downto 0 );
    dest_req : out STD_LOGIC;
    dest_ack : in STD_LOGIC
  );
  attribute DEST_EXT_HSK : integer;
  attribute DEST_EXT_HSK of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake : entity is 0;
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake : entity is 2;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake : entity is 0;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake : entity is "xpm_cdc_handshake";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake : entity is 0;
  attribute SRC_SYNC_FF : integer;
  attribute SRC_SYNC_FF of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake : entity is 2;
  attribute VERSION : integer;
  attribute VERSION of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake : entity is 0;
  attribute WIDTH : integer;
  attribute WIDTH of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake : entity is 32;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake : entity is "HANDSHAKE";
end dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake;

architecture STRUCTURE of dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake is
  signal dest_hsdata_en : STD_LOGIC;
  attribute DIRECT_ENABLE : boolean;
  attribute DIRECT_ENABLE of dest_hsdata_en : signal is std.standard.true;
  signal dest_hsdata_ff : STD_LOGIC_VECTOR ( 31 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of dest_hsdata_ff : signal is "true";
  attribute xpm_cdc of dest_hsdata_ff : signal is "HANDSHAKE";
  signal dest_req_ff : STD_LOGIC;
  signal dest_req_nxt : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal src_hsdata_ff : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal src_sendd_ff : STD_LOGIC;
  attribute KEEP : string;
  attribute KEEP of \dest_hsdata_ff_reg[0]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[0]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[10]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[10]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[11]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[11]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[12]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[12]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[13]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[13]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[14]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[14]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[15]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[15]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[16]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[16]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[17]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[17]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[18]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[18]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[19]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[19]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[1]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[1]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[20]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[20]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[21]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[21]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[22]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[22]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[23]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[23]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[24]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[24]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[25]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[25]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[26]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[26]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[27]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[27]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[28]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[28]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[29]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[29]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[2]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[2]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[30]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[30]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[31]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[31]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[3]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[3]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[4]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[4]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[5]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[5]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[6]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[6]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[7]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[7]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[8]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[8]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[9]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[9]\ : label is "HANDSHAKE";
  attribute DEST_SYNC_FF of xpm_cdc_single_dest2src_inst : label is 2;
  attribute INIT_SYNC_FF of xpm_cdc_single_dest2src_inst : label is 0;
  attribute SIM_ASSERT_CHK of xpm_cdc_single_dest2src_inst : label is 0;
  attribute SRC_INPUT_REG : integer;
  attribute SRC_INPUT_REG of xpm_cdc_single_dest2src_inst : label is 0;
  attribute VERSION of xpm_cdc_single_dest2src_inst : label is 0;
  attribute XPM_CDC of xpm_cdc_single_dest2src_inst : label is "SINGLE";
  attribute XPM_MODULE of xpm_cdc_single_dest2src_inst : label is "TRUE";
  attribute DEST_SYNC_FF of xpm_cdc_single_src2dest_inst : label is 2;
  attribute INIT_SYNC_FF of xpm_cdc_single_src2dest_inst : label is 0;
  attribute SIM_ASSERT_CHK of xpm_cdc_single_src2dest_inst : label is 0;
  attribute SRC_INPUT_REG of xpm_cdc_single_src2dest_inst : label is 0;
  attribute VERSION of xpm_cdc_single_src2dest_inst : label is 0;
  attribute XPM_CDC of xpm_cdc_single_src2dest_inst : label is "SINGLE";
  attribute XPM_MODULE of xpm_cdc_single_src2dest_inst : label is "TRUE";
begin
  dest_out(31 downto 0) <= dest_hsdata_ff(31 downto 0);
\dest_hsdata_ff_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(0),
      Q => dest_hsdata_ff(0),
      R => '0'
    );
\dest_hsdata_ff_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(10),
      Q => dest_hsdata_ff(10),
      R => '0'
    );
\dest_hsdata_ff_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(11),
      Q => dest_hsdata_ff(11),
      R => '0'
    );
\dest_hsdata_ff_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(12),
      Q => dest_hsdata_ff(12),
      R => '0'
    );
\dest_hsdata_ff_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(13),
      Q => dest_hsdata_ff(13),
      R => '0'
    );
\dest_hsdata_ff_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(14),
      Q => dest_hsdata_ff(14),
      R => '0'
    );
\dest_hsdata_ff_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(15),
      Q => dest_hsdata_ff(15),
      R => '0'
    );
\dest_hsdata_ff_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(16),
      Q => dest_hsdata_ff(16),
      R => '0'
    );
\dest_hsdata_ff_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(17),
      Q => dest_hsdata_ff(17),
      R => '0'
    );
\dest_hsdata_ff_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(18),
      Q => dest_hsdata_ff(18),
      R => '0'
    );
\dest_hsdata_ff_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(19),
      Q => dest_hsdata_ff(19),
      R => '0'
    );
\dest_hsdata_ff_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(1),
      Q => dest_hsdata_ff(1),
      R => '0'
    );
\dest_hsdata_ff_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(20),
      Q => dest_hsdata_ff(20),
      R => '0'
    );
\dest_hsdata_ff_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(21),
      Q => dest_hsdata_ff(21),
      R => '0'
    );
\dest_hsdata_ff_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(22),
      Q => dest_hsdata_ff(22),
      R => '0'
    );
\dest_hsdata_ff_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(23),
      Q => dest_hsdata_ff(23),
      R => '0'
    );
\dest_hsdata_ff_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(24),
      Q => dest_hsdata_ff(24),
      R => '0'
    );
\dest_hsdata_ff_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(25),
      Q => dest_hsdata_ff(25),
      R => '0'
    );
\dest_hsdata_ff_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(26),
      Q => dest_hsdata_ff(26),
      R => '0'
    );
\dest_hsdata_ff_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(27),
      Q => dest_hsdata_ff(27),
      R => '0'
    );
\dest_hsdata_ff_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(28),
      Q => dest_hsdata_ff(28),
      R => '0'
    );
\dest_hsdata_ff_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(29),
      Q => dest_hsdata_ff(29),
      R => '0'
    );
\dest_hsdata_ff_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(2),
      Q => dest_hsdata_ff(2),
      R => '0'
    );
\dest_hsdata_ff_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(30),
      Q => dest_hsdata_ff(30),
      R => '0'
    );
\dest_hsdata_ff_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(31),
      Q => dest_hsdata_ff(31),
      R => '0'
    );
\dest_hsdata_ff_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(3),
      Q => dest_hsdata_ff(3),
      R => '0'
    );
\dest_hsdata_ff_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(4),
      Q => dest_hsdata_ff(4),
      R => '0'
    );
\dest_hsdata_ff_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(5),
      Q => dest_hsdata_ff(5),
      R => '0'
    );
\dest_hsdata_ff_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(6),
      Q => dest_hsdata_ff(6),
      R => '0'
    );
\dest_hsdata_ff_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(7),
      Q => dest_hsdata_ff(7),
      R => '0'
    );
\dest_hsdata_ff_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(8),
      Q => dest_hsdata_ff(8),
      R => '0'
    );
\dest_hsdata_ff_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(9),
      Q => dest_hsdata_ff(9),
      R => '0'
    );
dest_req_ext_ff_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => dest_req_nxt,
      I1 => dest_req_ff,
      O => dest_hsdata_en
    );
dest_req_ext_ff_reg: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => dest_hsdata_en,
      Q => dest_req,
      R => '0'
    );
dest_req_ff_reg: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => dest_req_nxt,
      Q => dest_req_ff,
      R => '0'
    );
\src_hsdata_ff[31]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => src_sendd_ff,
      O => p_0_in
    );
\src_hsdata_ff_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(0),
      Q => src_hsdata_ff(0),
      R => '0'
    );
\src_hsdata_ff_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(10),
      Q => src_hsdata_ff(10),
      R => '0'
    );
\src_hsdata_ff_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(11),
      Q => src_hsdata_ff(11),
      R => '0'
    );
\src_hsdata_ff_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(12),
      Q => src_hsdata_ff(12),
      R => '0'
    );
\src_hsdata_ff_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(13),
      Q => src_hsdata_ff(13),
      R => '0'
    );
\src_hsdata_ff_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(14),
      Q => src_hsdata_ff(14),
      R => '0'
    );
\src_hsdata_ff_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(15),
      Q => src_hsdata_ff(15),
      R => '0'
    );
\src_hsdata_ff_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(16),
      Q => src_hsdata_ff(16),
      R => '0'
    );
\src_hsdata_ff_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(17),
      Q => src_hsdata_ff(17),
      R => '0'
    );
\src_hsdata_ff_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(18),
      Q => src_hsdata_ff(18),
      R => '0'
    );
\src_hsdata_ff_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(19),
      Q => src_hsdata_ff(19),
      R => '0'
    );
\src_hsdata_ff_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(1),
      Q => src_hsdata_ff(1),
      R => '0'
    );
\src_hsdata_ff_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(20),
      Q => src_hsdata_ff(20),
      R => '0'
    );
\src_hsdata_ff_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(21),
      Q => src_hsdata_ff(21),
      R => '0'
    );
\src_hsdata_ff_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(22),
      Q => src_hsdata_ff(22),
      R => '0'
    );
\src_hsdata_ff_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(23),
      Q => src_hsdata_ff(23),
      R => '0'
    );
\src_hsdata_ff_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(24),
      Q => src_hsdata_ff(24),
      R => '0'
    );
\src_hsdata_ff_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(25),
      Q => src_hsdata_ff(25),
      R => '0'
    );
\src_hsdata_ff_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(26),
      Q => src_hsdata_ff(26),
      R => '0'
    );
\src_hsdata_ff_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(27),
      Q => src_hsdata_ff(27),
      R => '0'
    );
\src_hsdata_ff_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(28),
      Q => src_hsdata_ff(28),
      R => '0'
    );
\src_hsdata_ff_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(29),
      Q => src_hsdata_ff(29),
      R => '0'
    );
\src_hsdata_ff_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(2),
      Q => src_hsdata_ff(2),
      R => '0'
    );
\src_hsdata_ff_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(30),
      Q => src_hsdata_ff(30),
      R => '0'
    );
\src_hsdata_ff_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(31),
      Q => src_hsdata_ff(31),
      R => '0'
    );
\src_hsdata_ff_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(3),
      Q => src_hsdata_ff(3),
      R => '0'
    );
\src_hsdata_ff_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(4),
      Q => src_hsdata_ff(4),
      R => '0'
    );
\src_hsdata_ff_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(5),
      Q => src_hsdata_ff(5),
      R => '0'
    );
\src_hsdata_ff_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(6),
      Q => src_hsdata_ff(6),
      R => '0'
    );
\src_hsdata_ff_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(7),
      Q => src_hsdata_ff(7),
      R => '0'
    );
\src_hsdata_ff_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(8),
      Q => src_hsdata_ff(8),
      R => '0'
    );
\src_hsdata_ff_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(9),
      Q => src_hsdata_ff(9),
      R => '0'
    );
src_sendd_ff_reg: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => '1',
      D => src_send,
      Q => src_sendd_ff,
      R => '0'
    );
xpm_cdc_single_dest2src_inst: entity work.dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single
     port map (
      dest_clk => src_clk,
      dest_out => src_rcv,
      src_clk => dest_clk,
      src_in => dest_req_ff
    );
xpm_cdc_single_src2dest_inst: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__14\
     port map (
      dest_clk => dest_clk,
      dest_out => dest_req_nxt,
      src_clk => src_clk,
      src_in => src_sendd_ff
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__1\ is
  port (
    src_clk : in STD_LOGIC;
    src_in : in STD_LOGIC_VECTOR ( 31 downto 0 );
    src_send : in STD_LOGIC;
    src_rcv : out STD_LOGIC;
    dest_clk : in STD_LOGIC;
    dest_out : out STD_LOGIC_VECTOR ( 31 downto 0 );
    dest_req : out STD_LOGIC;
    dest_ack : in STD_LOGIC
  );
  attribute DEST_EXT_HSK : integer;
  attribute DEST_EXT_HSK of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__1\ : entity is 0;
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__1\ : entity is 2;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__1\ : entity is 0;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__1\ : entity is "xpm_cdc_handshake";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__1\ : entity is 0;
  attribute SRC_SYNC_FF : integer;
  attribute SRC_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__1\ : entity is 2;
  attribute VERSION : integer;
  attribute VERSION of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__1\ : entity is 0;
  attribute WIDTH : integer;
  attribute WIDTH of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__1\ : entity is 32;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__1\ : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__1\ : entity is "HANDSHAKE";
end \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__1\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__1\ is
  signal dest_hsdata_en : STD_LOGIC;
  attribute DIRECT_ENABLE : boolean;
  attribute DIRECT_ENABLE of dest_hsdata_en : signal is std.standard.true;
  signal dest_hsdata_ff : STD_LOGIC_VECTOR ( 31 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of dest_hsdata_ff : signal is "true";
  attribute xpm_cdc of dest_hsdata_ff : signal is "HANDSHAKE";
  signal dest_req_ff : STD_LOGIC;
  signal dest_req_nxt : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal src_hsdata_ff : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal src_sendd_ff : STD_LOGIC;
  attribute KEEP : string;
  attribute KEEP of \dest_hsdata_ff_reg[0]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[0]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[10]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[10]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[11]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[11]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[12]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[12]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[13]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[13]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[14]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[14]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[15]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[15]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[16]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[16]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[17]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[17]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[18]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[18]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[19]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[19]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[1]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[1]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[20]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[20]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[21]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[21]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[22]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[22]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[23]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[23]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[24]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[24]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[25]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[25]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[26]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[26]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[27]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[27]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[28]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[28]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[29]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[29]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[2]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[2]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[30]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[30]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[31]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[31]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[3]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[3]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[4]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[4]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[5]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[5]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[6]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[6]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[7]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[7]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[8]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[8]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[9]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[9]\ : label is "HANDSHAKE";
  attribute DEST_SYNC_FF of xpm_cdc_single_dest2src_inst : label is 2;
  attribute INIT_SYNC_FF of xpm_cdc_single_dest2src_inst : label is 0;
  attribute SIM_ASSERT_CHK of xpm_cdc_single_dest2src_inst : label is 0;
  attribute SRC_INPUT_REG : integer;
  attribute SRC_INPUT_REG of xpm_cdc_single_dest2src_inst : label is 0;
  attribute VERSION of xpm_cdc_single_dest2src_inst : label is 0;
  attribute XPM_CDC of xpm_cdc_single_dest2src_inst : label is "SINGLE";
  attribute XPM_MODULE of xpm_cdc_single_dest2src_inst : label is "TRUE";
  attribute DEST_SYNC_FF of xpm_cdc_single_src2dest_inst : label is 2;
  attribute INIT_SYNC_FF of xpm_cdc_single_src2dest_inst : label is 0;
  attribute SIM_ASSERT_CHK of xpm_cdc_single_src2dest_inst : label is 0;
  attribute SRC_INPUT_REG of xpm_cdc_single_src2dest_inst : label is 0;
  attribute VERSION of xpm_cdc_single_src2dest_inst : label is 0;
  attribute XPM_CDC of xpm_cdc_single_src2dest_inst : label is "SINGLE";
  attribute XPM_MODULE of xpm_cdc_single_src2dest_inst : label is "TRUE";
begin
  dest_out(31 downto 0) <= dest_hsdata_ff(31 downto 0);
\dest_hsdata_ff_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(0),
      Q => dest_hsdata_ff(0),
      R => '0'
    );
\dest_hsdata_ff_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(10),
      Q => dest_hsdata_ff(10),
      R => '0'
    );
\dest_hsdata_ff_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(11),
      Q => dest_hsdata_ff(11),
      R => '0'
    );
\dest_hsdata_ff_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(12),
      Q => dest_hsdata_ff(12),
      R => '0'
    );
\dest_hsdata_ff_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(13),
      Q => dest_hsdata_ff(13),
      R => '0'
    );
\dest_hsdata_ff_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(14),
      Q => dest_hsdata_ff(14),
      R => '0'
    );
\dest_hsdata_ff_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(15),
      Q => dest_hsdata_ff(15),
      R => '0'
    );
\dest_hsdata_ff_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(16),
      Q => dest_hsdata_ff(16),
      R => '0'
    );
\dest_hsdata_ff_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(17),
      Q => dest_hsdata_ff(17),
      R => '0'
    );
\dest_hsdata_ff_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(18),
      Q => dest_hsdata_ff(18),
      R => '0'
    );
\dest_hsdata_ff_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(19),
      Q => dest_hsdata_ff(19),
      R => '0'
    );
\dest_hsdata_ff_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(1),
      Q => dest_hsdata_ff(1),
      R => '0'
    );
\dest_hsdata_ff_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(20),
      Q => dest_hsdata_ff(20),
      R => '0'
    );
\dest_hsdata_ff_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(21),
      Q => dest_hsdata_ff(21),
      R => '0'
    );
\dest_hsdata_ff_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(22),
      Q => dest_hsdata_ff(22),
      R => '0'
    );
\dest_hsdata_ff_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(23),
      Q => dest_hsdata_ff(23),
      R => '0'
    );
\dest_hsdata_ff_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(24),
      Q => dest_hsdata_ff(24),
      R => '0'
    );
\dest_hsdata_ff_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(25),
      Q => dest_hsdata_ff(25),
      R => '0'
    );
\dest_hsdata_ff_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(26),
      Q => dest_hsdata_ff(26),
      R => '0'
    );
\dest_hsdata_ff_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(27),
      Q => dest_hsdata_ff(27),
      R => '0'
    );
\dest_hsdata_ff_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(28),
      Q => dest_hsdata_ff(28),
      R => '0'
    );
\dest_hsdata_ff_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(29),
      Q => dest_hsdata_ff(29),
      R => '0'
    );
\dest_hsdata_ff_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(2),
      Q => dest_hsdata_ff(2),
      R => '0'
    );
\dest_hsdata_ff_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(30),
      Q => dest_hsdata_ff(30),
      R => '0'
    );
\dest_hsdata_ff_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(31),
      Q => dest_hsdata_ff(31),
      R => '0'
    );
\dest_hsdata_ff_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(3),
      Q => dest_hsdata_ff(3),
      R => '0'
    );
\dest_hsdata_ff_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(4),
      Q => dest_hsdata_ff(4),
      R => '0'
    );
\dest_hsdata_ff_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(5),
      Q => dest_hsdata_ff(5),
      R => '0'
    );
\dest_hsdata_ff_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(6),
      Q => dest_hsdata_ff(6),
      R => '0'
    );
\dest_hsdata_ff_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(7),
      Q => dest_hsdata_ff(7),
      R => '0'
    );
\dest_hsdata_ff_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(8),
      Q => dest_hsdata_ff(8),
      R => '0'
    );
\dest_hsdata_ff_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(9),
      Q => dest_hsdata_ff(9),
      R => '0'
    );
dest_req_ext_ff_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => dest_req_nxt,
      I1 => dest_req_ff,
      O => dest_hsdata_en
    );
dest_req_ext_ff_reg: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => dest_hsdata_en,
      Q => dest_req,
      R => '0'
    );
dest_req_ff_reg: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => dest_req_nxt,
      Q => dest_req_ff,
      R => '0'
    );
\src_hsdata_ff[31]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => src_sendd_ff,
      O => p_0_in
    );
\src_hsdata_ff_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(0),
      Q => src_hsdata_ff(0),
      R => '0'
    );
\src_hsdata_ff_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(10),
      Q => src_hsdata_ff(10),
      R => '0'
    );
\src_hsdata_ff_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(11),
      Q => src_hsdata_ff(11),
      R => '0'
    );
\src_hsdata_ff_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(12),
      Q => src_hsdata_ff(12),
      R => '0'
    );
\src_hsdata_ff_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(13),
      Q => src_hsdata_ff(13),
      R => '0'
    );
\src_hsdata_ff_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(14),
      Q => src_hsdata_ff(14),
      R => '0'
    );
\src_hsdata_ff_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(15),
      Q => src_hsdata_ff(15),
      R => '0'
    );
\src_hsdata_ff_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(16),
      Q => src_hsdata_ff(16),
      R => '0'
    );
\src_hsdata_ff_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(17),
      Q => src_hsdata_ff(17),
      R => '0'
    );
\src_hsdata_ff_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(18),
      Q => src_hsdata_ff(18),
      R => '0'
    );
\src_hsdata_ff_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(19),
      Q => src_hsdata_ff(19),
      R => '0'
    );
\src_hsdata_ff_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(1),
      Q => src_hsdata_ff(1),
      R => '0'
    );
\src_hsdata_ff_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(20),
      Q => src_hsdata_ff(20),
      R => '0'
    );
\src_hsdata_ff_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(21),
      Q => src_hsdata_ff(21),
      R => '0'
    );
\src_hsdata_ff_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(22),
      Q => src_hsdata_ff(22),
      R => '0'
    );
\src_hsdata_ff_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(23),
      Q => src_hsdata_ff(23),
      R => '0'
    );
\src_hsdata_ff_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(24),
      Q => src_hsdata_ff(24),
      R => '0'
    );
\src_hsdata_ff_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(25),
      Q => src_hsdata_ff(25),
      R => '0'
    );
\src_hsdata_ff_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(26),
      Q => src_hsdata_ff(26),
      R => '0'
    );
\src_hsdata_ff_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(27),
      Q => src_hsdata_ff(27),
      R => '0'
    );
\src_hsdata_ff_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(28),
      Q => src_hsdata_ff(28),
      R => '0'
    );
\src_hsdata_ff_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(29),
      Q => src_hsdata_ff(29),
      R => '0'
    );
\src_hsdata_ff_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(2),
      Q => src_hsdata_ff(2),
      R => '0'
    );
\src_hsdata_ff_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(30),
      Q => src_hsdata_ff(30),
      R => '0'
    );
\src_hsdata_ff_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(31),
      Q => src_hsdata_ff(31),
      R => '0'
    );
\src_hsdata_ff_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(3),
      Q => src_hsdata_ff(3),
      R => '0'
    );
\src_hsdata_ff_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(4),
      Q => src_hsdata_ff(4),
      R => '0'
    );
\src_hsdata_ff_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(5),
      Q => src_hsdata_ff(5),
      R => '0'
    );
\src_hsdata_ff_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(6),
      Q => src_hsdata_ff(6),
      R => '0'
    );
\src_hsdata_ff_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(7),
      Q => src_hsdata_ff(7),
      R => '0'
    );
\src_hsdata_ff_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(8),
      Q => src_hsdata_ff(8),
      R => '0'
    );
\src_hsdata_ff_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(9),
      Q => src_hsdata_ff(9),
      R => '0'
    );
src_sendd_ff_reg: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => '1',
      D => src_send,
      Q => src_sendd_ff,
      R => '0'
    );
xpm_cdc_single_dest2src_inst: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__9\
     port map (
      dest_clk => src_clk,
      dest_out => src_rcv,
      src_clk => dest_clk,
      src_in => dest_req_ff
    );
xpm_cdc_single_src2dest_inst: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__8\
     port map (
      dest_clk => dest_clk,
      dest_out => dest_req_nxt,
      src_clk => src_clk,
      src_in => src_sendd_ff
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__2\ is
  port (
    src_clk : in STD_LOGIC;
    src_in : in STD_LOGIC_VECTOR ( 31 downto 0 );
    src_send : in STD_LOGIC;
    src_rcv : out STD_LOGIC;
    dest_clk : in STD_LOGIC;
    dest_out : out STD_LOGIC_VECTOR ( 31 downto 0 );
    dest_req : out STD_LOGIC;
    dest_ack : in STD_LOGIC
  );
  attribute DEST_EXT_HSK : integer;
  attribute DEST_EXT_HSK of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__2\ : entity is 0;
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__2\ : entity is 2;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__2\ : entity is 0;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__2\ : entity is "xpm_cdc_handshake";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__2\ : entity is 0;
  attribute SRC_SYNC_FF : integer;
  attribute SRC_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__2\ : entity is 2;
  attribute VERSION : integer;
  attribute VERSION of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__2\ : entity is 0;
  attribute WIDTH : integer;
  attribute WIDTH of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__2\ : entity is 32;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__2\ : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__2\ : entity is "HANDSHAKE";
end \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__2\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__2\ is
  signal dest_hsdata_en : STD_LOGIC;
  attribute DIRECT_ENABLE : boolean;
  attribute DIRECT_ENABLE of dest_hsdata_en : signal is std.standard.true;
  signal dest_hsdata_ff : STD_LOGIC_VECTOR ( 31 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of dest_hsdata_ff : signal is "true";
  attribute xpm_cdc of dest_hsdata_ff : signal is "HANDSHAKE";
  signal dest_req_ff : STD_LOGIC;
  signal dest_req_nxt : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal src_hsdata_ff : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal src_sendd_ff : STD_LOGIC;
  attribute KEEP : string;
  attribute KEEP of \dest_hsdata_ff_reg[0]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[0]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[10]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[10]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[11]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[11]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[12]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[12]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[13]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[13]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[14]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[14]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[15]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[15]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[16]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[16]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[17]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[17]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[18]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[18]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[19]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[19]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[1]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[1]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[20]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[20]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[21]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[21]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[22]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[22]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[23]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[23]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[24]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[24]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[25]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[25]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[26]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[26]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[27]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[27]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[28]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[28]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[29]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[29]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[2]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[2]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[30]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[30]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[31]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[31]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[3]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[3]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[4]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[4]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[5]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[5]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[6]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[6]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[7]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[7]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[8]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[8]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[9]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[9]\ : label is "HANDSHAKE";
  attribute DEST_SYNC_FF of xpm_cdc_single_dest2src_inst : label is 2;
  attribute INIT_SYNC_FF of xpm_cdc_single_dest2src_inst : label is 0;
  attribute SIM_ASSERT_CHK of xpm_cdc_single_dest2src_inst : label is 0;
  attribute SRC_INPUT_REG : integer;
  attribute SRC_INPUT_REG of xpm_cdc_single_dest2src_inst : label is 0;
  attribute VERSION of xpm_cdc_single_dest2src_inst : label is 0;
  attribute XPM_CDC of xpm_cdc_single_dest2src_inst : label is "SINGLE";
  attribute XPM_MODULE of xpm_cdc_single_dest2src_inst : label is "TRUE";
  attribute DEST_SYNC_FF of xpm_cdc_single_src2dest_inst : label is 2;
  attribute INIT_SYNC_FF of xpm_cdc_single_src2dest_inst : label is 0;
  attribute SIM_ASSERT_CHK of xpm_cdc_single_src2dest_inst : label is 0;
  attribute SRC_INPUT_REG of xpm_cdc_single_src2dest_inst : label is 0;
  attribute VERSION of xpm_cdc_single_src2dest_inst : label is 0;
  attribute XPM_CDC of xpm_cdc_single_src2dest_inst : label is "SINGLE";
  attribute XPM_MODULE of xpm_cdc_single_src2dest_inst : label is "TRUE";
begin
  dest_out(31 downto 0) <= dest_hsdata_ff(31 downto 0);
\dest_hsdata_ff_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(0),
      Q => dest_hsdata_ff(0),
      R => '0'
    );
\dest_hsdata_ff_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(10),
      Q => dest_hsdata_ff(10),
      R => '0'
    );
\dest_hsdata_ff_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(11),
      Q => dest_hsdata_ff(11),
      R => '0'
    );
\dest_hsdata_ff_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(12),
      Q => dest_hsdata_ff(12),
      R => '0'
    );
\dest_hsdata_ff_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(13),
      Q => dest_hsdata_ff(13),
      R => '0'
    );
\dest_hsdata_ff_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(14),
      Q => dest_hsdata_ff(14),
      R => '0'
    );
\dest_hsdata_ff_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(15),
      Q => dest_hsdata_ff(15),
      R => '0'
    );
\dest_hsdata_ff_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(16),
      Q => dest_hsdata_ff(16),
      R => '0'
    );
\dest_hsdata_ff_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(17),
      Q => dest_hsdata_ff(17),
      R => '0'
    );
\dest_hsdata_ff_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(18),
      Q => dest_hsdata_ff(18),
      R => '0'
    );
\dest_hsdata_ff_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(19),
      Q => dest_hsdata_ff(19),
      R => '0'
    );
\dest_hsdata_ff_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(1),
      Q => dest_hsdata_ff(1),
      R => '0'
    );
\dest_hsdata_ff_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(20),
      Q => dest_hsdata_ff(20),
      R => '0'
    );
\dest_hsdata_ff_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(21),
      Q => dest_hsdata_ff(21),
      R => '0'
    );
\dest_hsdata_ff_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(22),
      Q => dest_hsdata_ff(22),
      R => '0'
    );
\dest_hsdata_ff_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(23),
      Q => dest_hsdata_ff(23),
      R => '0'
    );
\dest_hsdata_ff_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(24),
      Q => dest_hsdata_ff(24),
      R => '0'
    );
\dest_hsdata_ff_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(25),
      Q => dest_hsdata_ff(25),
      R => '0'
    );
\dest_hsdata_ff_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(26),
      Q => dest_hsdata_ff(26),
      R => '0'
    );
\dest_hsdata_ff_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(27),
      Q => dest_hsdata_ff(27),
      R => '0'
    );
\dest_hsdata_ff_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(28),
      Q => dest_hsdata_ff(28),
      R => '0'
    );
\dest_hsdata_ff_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(29),
      Q => dest_hsdata_ff(29),
      R => '0'
    );
\dest_hsdata_ff_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(2),
      Q => dest_hsdata_ff(2),
      R => '0'
    );
\dest_hsdata_ff_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(30),
      Q => dest_hsdata_ff(30),
      R => '0'
    );
\dest_hsdata_ff_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(31),
      Q => dest_hsdata_ff(31),
      R => '0'
    );
\dest_hsdata_ff_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(3),
      Q => dest_hsdata_ff(3),
      R => '0'
    );
\dest_hsdata_ff_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(4),
      Q => dest_hsdata_ff(4),
      R => '0'
    );
\dest_hsdata_ff_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(5),
      Q => dest_hsdata_ff(5),
      R => '0'
    );
\dest_hsdata_ff_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(6),
      Q => dest_hsdata_ff(6),
      R => '0'
    );
\dest_hsdata_ff_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(7),
      Q => dest_hsdata_ff(7),
      R => '0'
    );
\dest_hsdata_ff_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(8),
      Q => dest_hsdata_ff(8),
      R => '0'
    );
\dest_hsdata_ff_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(9),
      Q => dest_hsdata_ff(9),
      R => '0'
    );
dest_req_ext_ff_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => dest_req_nxt,
      I1 => dest_req_ff,
      O => dest_hsdata_en
    );
dest_req_ext_ff_reg: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => dest_hsdata_en,
      Q => dest_req,
      R => '0'
    );
dest_req_ff_reg: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => dest_req_nxt,
      Q => dest_req_ff,
      R => '0'
    );
\src_hsdata_ff[31]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => src_sendd_ff,
      O => p_0_in
    );
\src_hsdata_ff_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(0),
      Q => src_hsdata_ff(0),
      R => '0'
    );
\src_hsdata_ff_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(10),
      Q => src_hsdata_ff(10),
      R => '0'
    );
\src_hsdata_ff_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(11),
      Q => src_hsdata_ff(11),
      R => '0'
    );
\src_hsdata_ff_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(12),
      Q => src_hsdata_ff(12),
      R => '0'
    );
\src_hsdata_ff_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(13),
      Q => src_hsdata_ff(13),
      R => '0'
    );
\src_hsdata_ff_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(14),
      Q => src_hsdata_ff(14),
      R => '0'
    );
\src_hsdata_ff_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(15),
      Q => src_hsdata_ff(15),
      R => '0'
    );
\src_hsdata_ff_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(16),
      Q => src_hsdata_ff(16),
      R => '0'
    );
\src_hsdata_ff_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(17),
      Q => src_hsdata_ff(17),
      R => '0'
    );
\src_hsdata_ff_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(18),
      Q => src_hsdata_ff(18),
      R => '0'
    );
\src_hsdata_ff_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(19),
      Q => src_hsdata_ff(19),
      R => '0'
    );
\src_hsdata_ff_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(1),
      Q => src_hsdata_ff(1),
      R => '0'
    );
\src_hsdata_ff_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(20),
      Q => src_hsdata_ff(20),
      R => '0'
    );
\src_hsdata_ff_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(21),
      Q => src_hsdata_ff(21),
      R => '0'
    );
\src_hsdata_ff_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(22),
      Q => src_hsdata_ff(22),
      R => '0'
    );
\src_hsdata_ff_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(23),
      Q => src_hsdata_ff(23),
      R => '0'
    );
\src_hsdata_ff_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(24),
      Q => src_hsdata_ff(24),
      R => '0'
    );
\src_hsdata_ff_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(25),
      Q => src_hsdata_ff(25),
      R => '0'
    );
\src_hsdata_ff_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(26),
      Q => src_hsdata_ff(26),
      R => '0'
    );
\src_hsdata_ff_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(27),
      Q => src_hsdata_ff(27),
      R => '0'
    );
\src_hsdata_ff_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(28),
      Q => src_hsdata_ff(28),
      R => '0'
    );
\src_hsdata_ff_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(29),
      Q => src_hsdata_ff(29),
      R => '0'
    );
\src_hsdata_ff_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(2),
      Q => src_hsdata_ff(2),
      R => '0'
    );
\src_hsdata_ff_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(30),
      Q => src_hsdata_ff(30),
      R => '0'
    );
\src_hsdata_ff_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(31),
      Q => src_hsdata_ff(31),
      R => '0'
    );
\src_hsdata_ff_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(3),
      Q => src_hsdata_ff(3),
      R => '0'
    );
\src_hsdata_ff_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(4),
      Q => src_hsdata_ff(4),
      R => '0'
    );
\src_hsdata_ff_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(5),
      Q => src_hsdata_ff(5),
      R => '0'
    );
\src_hsdata_ff_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(6),
      Q => src_hsdata_ff(6),
      R => '0'
    );
\src_hsdata_ff_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(7),
      Q => src_hsdata_ff(7),
      R => '0'
    );
\src_hsdata_ff_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(8),
      Q => src_hsdata_ff(8),
      R => '0'
    );
\src_hsdata_ff_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(9),
      Q => src_hsdata_ff(9),
      R => '0'
    );
src_sendd_ff_reg: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => '1',
      D => src_send,
      Q => src_sendd_ff,
      R => '0'
    );
xpm_cdc_single_dest2src_inst: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__11\
     port map (
      dest_clk => src_clk,
      dest_out => src_rcv,
      src_clk => dest_clk,
      src_in => dest_req_ff
    );
xpm_cdc_single_src2dest_inst: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__10\
     port map (
      dest_clk => dest_clk,
      dest_out => dest_req_nxt,
      src_clk => src_clk,
      src_in => src_sendd_ff
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__3\ is
  port (
    src_clk : in STD_LOGIC;
    src_in : in STD_LOGIC_VECTOR ( 31 downto 0 );
    src_send : in STD_LOGIC;
    src_rcv : out STD_LOGIC;
    dest_clk : in STD_LOGIC;
    dest_out : out STD_LOGIC_VECTOR ( 31 downto 0 );
    dest_req : out STD_LOGIC;
    dest_ack : in STD_LOGIC
  );
  attribute DEST_EXT_HSK : integer;
  attribute DEST_EXT_HSK of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__3\ : entity is 0;
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__3\ : entity is 2;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__3\ : entity is 0;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__3\ : entity is "xpm_cdc_handshake";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__3\ : entity is 0;
  attribute SRC_SYNC_FF : integer;
  attribute SRC_SYNC_FF of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__3\ : entity is 2;
  attribute VERSION : integer;
  attribute VERSION of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__3\ : entity is 0;
  attribute WIDTH : integer;
  attribute WIDTH of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__3\ : entity is 32;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__3\ : entity is "TRUE";
  attribute xpm_cdc : string;
  attribute xpm_cdc of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__3\ : entity is "HANDSHAKE";
end \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__3\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__3\ is
  signal dest_hsdata_en : STD_LOGIC;
  attribute DIRECT_ENABLE : boolean;
  attribute DIRECT_ENABLE of dest_hsdata_en : signal is std.standard.true;
  signal dest_hsdata_ff : STD_LOGIC_VECTOR ( 31 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of dest_hsdata_ff : signal is "true";
  attribute xpm_cdc of dest_hsdata_ff : signal is "HANDSHAKE";
  signal dest_req_ff : STD_LOGIC;
  signal dest_req_nxt : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal src_hsdata_ff : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal src_sendd_ff : STD_LOGIC;
  attribute KEEP : string;
  attribute KEEP of \dest_hsdata_ff_reg[0]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[0]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[10]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[10]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[11]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[11]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[12]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[12]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[13]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[13]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[14]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[14]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[15]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[15]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[16]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[16]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[17]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[17]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[18]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[18]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[19]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[19]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[1]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[1]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[20]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[20]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[21]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[21]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[22]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[22]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[23]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[23]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[24]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[24]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[25]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[25]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[26]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[26]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[27]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[27]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[28]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[28]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[29]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[29]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[2]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[2]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[30]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[30]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[31]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[31]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[3]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[3]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[4]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[4]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[5]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[5]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[6]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[6]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[7]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[7]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[8]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[8]\ : label is "HANDSHAKE";
  attribute KEEP of \dest_hsdata_ff_reg[9]\ : label is "true";
  attribute XPM_CDC of \dest_hsdata_ff_reg[9]\ : label is "HANDSHAKE";
  attribute DEST_SYNC_FF of xpm_cdc_single_dest2src_inst : label is 2;
  attribute INIT_SYNC_FF of xpm_cdc_single_dest2src_inst : label is 0;
  attribute SIM_ASSERT_CHK of xpm_cdc_single_dest2src_inst : label is 0;
  attribute SRC_INPUT_REG : integer;
  attribute SRC_INPUT_REG of xpm_cdc_single_dest2src_inst : label is 0;
  attribute VERSION of xpm_cdc_single_dest2src_inst : label is 0;
  attribute XPM_CDC of xpm_cdc_single_dest2src_inst : label is "SINGLE";
  attribute XPM_MODULE of xpm_cdc_single_dest2src_inst : label is "TRUE";
  attribute DEST_SYNC_FF of xpm_cdc_single_src2dest_inst : label is 2;
  attribute INIT_SYNC_FF of xpm_cdc_single_src2dest_inst : label is 0;
  attribute SIM_ASSERT_CHK of xpm_cdc_single_src2dest_inst : label is 0;
  attribute SRC_INPUT_REG of xpm_cdc_single_src2dest_inst : label is 0;
  attribute VERSION of xpm_cdc_single_src2dest_inst : label is 0;
  attribute XPM_CDC of xpm_cdc_single_src2dest_inst : label is "SINGLE";
  attribute XPM_MODULE of xpm_cdc_single_src2dest_inst : label is "TRUE";
begin
  dest_out(31 downto 0) <= dest_hsdata_ff(31 downto 0);
\dest_hsdata_ff_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(0),
      Q => dest_hsdata_ff(0),
      R => '0'
    );
\dest_hsdata_ff_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(10),
      Q => dest_hsdata_ff(10),
      R => '0'
    );
\dest_hsdata_ff_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(11),
      Q => dest_hsdata_ff(11),
      R => '0'
    );
\dest_hsdata_ff_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(12),
      Q => dest_hsdata_ff(12),
      R => '0'
    );
\dest_hsdata_ff_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(13),
      Q => dest_hsdata_ff(13),
      R => '0'
    );
\dest_hsdata_ff_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(14),
      Q => dest_hsdata_ff(14),
      R => '0'
    );
\dest_hsdata_ff_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(15),
      Q => dest_hsdata_ff(15),
      R => '0'
    );
\dest_hsdata_ff_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(16),
      Q => dest_hsdata_ff(16),
      R => '0'
    );
\dest_hsdata_ff_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(17),
      Q => dest_hsdata_ff(17),
      R => '0'
    );
\dest_hsdata_ff_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(18),
      Q => dest_hsdata_ff(18),
      R => '0'
    );
\dest_hsdata_ff_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(19),
      Q => dest_hsdata_ff(19),
      R => '0'
    );
\dest_hsdata_ff_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(1),
      Q => dest_hsdata_ff(1),
      R => '0'
    );
\dest_hsdata_ff_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(20),
      Q => dest_hsdata_ff(20),
      R => '0'
    );
\dest_hsdata_ff_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(21),
      Q => dest_hsdata_ff(21),
      R => '0'
    );
\dest_hsdata_ff_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(22),
      Q => dest_hsdata_ff(22),
      R => '0'
    );
\dest_hsdata_ff_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(23),
      Q => dest_hsdata_ff(23),
      R => '0'
    );
\dest_hsdata_ff_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(24),
      Q => dest_hsdata_ff(24),
      R => '0'
    );
\dest_hsdata_ff_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(25),
      Q => dest_hsdata_ff(25),
      R => '0'
    );
\dest_hsdata_ff_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(26),
      Q => dest_hsdata_ff(26),
      R => '0'
    );
\dest_hsdata_ff_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(27),
      Q => dest_hsdata_ff(27),
      R => '0'
    );
\dest_hsdata_ff_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(28),
      Q => dest_hsdata_ff(28),
      R => '0'
    );
\dest_hsdata_ff_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(29),
      Q => dest_hsdata_ff(29),
      R => '0'
    );
\dest_hsdata_ff_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(2),
      Q => dest_hsdata_ff(2),
      R => '0'
    );
\dest_hsdata_ff_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(30),
      Q => dest_hsdata_ff(30),
      R => '0'
    );
\dest_hsdata_ff_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(31),
      Q => dest_hsdata_ff(31),
      R => '0'
    );
\dest_hsdata_ff_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(3),
      Q => dest_hsdata_ff(3),
      R => '0'
    );
\dest_hsdata_ff_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(4),
      Q => dest_hsdata_ff(4),
      R => '0'
    );
\dest_hsdata_ff_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(5),
      Q => dest_hsdata_ff(5),
      R => '0'
    );
\dest_hsdata_ff_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(6),
      Q => dest_hsdata_ff(6),
      R => '0'
    );
\dest_hsdata_ff_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(7),
      Q => dest_hsdata_ff(7),
      R => '0'
    );
\dest_hsdata_ff_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(8),
      Q => dest_hsdata_ff(8),
      R => '0'
    );
\dest_hsdata_ff_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => dest_hsdata_en,
      D => src_hsdata_ff(9),
      Q => dest_hsdata_ff(9),
      R => '0'
    );
dest_req_ext_ff_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => dest_req_nxt,
      I1 => dest_req_ff,
      O => dest_hsdata_en
    );
dest_req_ext_ff_reg: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => dest_hsdata_en,
      Q => dest_req,
      R => '0'
    );
dest_req_ff_reg: unisim.vcomponents.FDRE
     port map (
      C => dest_clk,
      CE => '1',
      D => dest_req_nxt,
      Q => dest_req_ff,
      R => '0'
    );
\src_hsdata_ff[31]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => src_sendd_ff,
      O => p_0_in
    );
\src_hsdata_ff_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(0),
      Q => src_hsdata_ff(0),
      R => '0'
    );
\src_hsdata_ff_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(10),
      Q => src_hsdata_ff(10),
      R => '0'
    );
\src_hsdata_ff_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(11),
      Q => src_hsdata_ff(11),
      R => '0'
    );
\src_hsdata_ff_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(12),
      Q => src_hsdata_ff(12),
      R => '0'
    );
\src_hsdata_ff_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(13),
      Q => src_hsdata_ff(13),
      R => '0'
    );
\src_hsdata_ff_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(14),
      Q => src_hsdata_ff(14),
      R => '0'
    );
\src_hsdata_ff_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(15),
      Q => src_hsdata_ff(15),
      R => '0'
    );
\src_hsdata_ff_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(16),
      Q => src_hsdata_ff(16),
      R => '0'
    );
\src_hsdata_ff_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(17),
      Q => src_hsdata_ff(17),
      R => '0'
    );
\src_hsdata_ff_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(18),
      Q => src_hsdata_ff(18),
      R => '0'
    );
\src_hsdata_ff_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(19),
      Q => src_hsdata_ff(19),
      R => '0'
    );
\src_hsdata_ff_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(1),
      Q => src_hsdata_ff(1),
      R => '0'
    );
\src_hsdata_ff_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(20),
      Q => src_hsdata_ff(20),
      R => '0'
    );
\src_hsdata_ff_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(21),
      Q => src_hsdata_ff(21),
      R => '0'
    );
\src_hsdata_ff_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(22),
      Q => src_hsdata_ff(22),
      R => '0'
    );
\src_hsdata_ff_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(23),
      Q => src_hsdata_ff(23),
      R => '0'
    );
\src_hsdata_ff_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(24),
      Q => src_hsdata_ff(24),
      R => '0'
    );
\src_hsdata_ff_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(25),
      Q => src_hsdata_ff(25),
      R => '0'
    );
\src_hsdata_ff_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(26),
      Q => src_hsdata_ff(26),
      R => '0'
    );
\src_hsdata_ff_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(27),
      Q => src_hsdata_ff(27),
      R => '0'
    );
\src_hsdata_ff_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(28),
      Q => src_hsdata_ff(28),
      R => '0'
    );
\src_hsdata_ff_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(29),
      Q => src_hsdata_ff(29),
      R => '0'
    );
\src_hsdata_ff_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(2),
      Q => src_hsdata_ff(2),
      R => '0'
    );
\src_hsdata_ff_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(30),
      Q => src_hsdata_ff(30),
      R => '0'
    );
\src_hsdata_ff_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(31),
      Q => src_hsdata_ff(31),
      R => '0'
    );
\src_hsdata_ff_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(3),
      Q => src_hsdata_ff(3),
      R => '0'
    );
\src_hsdata_ff_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(4),
      Q => src_hsdata_ff(4),
      R => '0'
    );
\src_hsdata_ff_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(5),
      Q => src_hsdata_ff(5),
      R => '0'
    );
\src_hsdata_ff_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(6),
      Q => src_hsdata_ff(6),
      R => '0'
    );
\src_hsdata_ff_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(7),
      Q => src_hsdata_ff(7),
      R => '0'
    );
\src_hsdata_ff_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(8),
      Q => src_hsdata_ff(8),
      R => '0'
    );
\src_hsdata_ff_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => p_0_in,
      D => src_in(9),
      Q => src_hsdata_ff(9),
      R => '0'
    );
src_sendd_ff_reg: unisim.vcomponents.FDRE
     port map (
      C => src_clk,
      CE => '1',
      D => src_send,
      Q => src_sendd_ff,
      R => '0'
    );
xpm_cdc_single_dest2src_inst: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__13\
     port map (
      dest_clk => src_clk,
      dest_out => src_rcv,
      src_clk => dest_clk,
      src_in => dest_req_ff
    );
xpm_cdc_single_src2dest_inst: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__12\
     port map (
      dest_clk => dest_clk,
      dest_out => dest_req_nxt,
      src_clk => src_clk,
      src_in => src_sendd_ff
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm is
  port (
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axis_tready : out STD_LOGIC_VECTOR ( 0 to 0 );
    p_0_in : out STD_LOGIC;
    \dest_hsdata_ff_reg[0]\ : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 14 downto 0 );
    \dest_hsdata_ff_reg[15]\ : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_ctrl_aclk : in STD_LOGIC;
    m_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dfe_aclk : in STD_LOGIC;
    s_axi_ctrl_aresetn_d : in STD_LOGIC;
    m_axis_tvalid : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm : entity is "dfe_reg_sync_transfer_xpm";
end dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm;

architecture STRUCTURE of dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm is
  signal ctrl2_tdata : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \^p_0_in\ : STD_LOGIC;
  signal \q_gain[10]_i_2__2_n_0\ : STD_LOGIC;
  signal \q_gain[13]_i_2__2_n_0\ : STD_LOGIC;
  signal \q_gain[15]_i_2__2_n_0\ : STD_LOGIC;
  signal \q_gain[4]_i_2__2_n_0\ : STD_LOGIC;
  signal \q_gain[5]_i_2__2_n_0\ : STD_LOGIC;
  signal \q_gain[8]_i_2__2_n_0\ : STD_LOGIC;
  signal \q_gain[9]_i_2__2_n_0\ : STD_LOGIC;
  signal \s_axis_tready_i_1__2_n_0\ : STD_LOGIC;
  signal src_rcv : STD_LOGIC;
  signal \src_send_i_1__2_n_0\ : STD_LOGIC;
  signal src_send_reg_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \i_gain[0]_i_1__2\ : label is "soft_lutpair59";
  attribute SOFT_HLUTNM of \i_gain[10]_i_1__2\ : label is "soft_lutpair55";
  attribute SOFT_HLUTNM of \i_gain[11]_i_1__2\ : label is "soft_lutpair62";
  attribute SOFT_HLUTNM of \i_gain[12]_i_1__2\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \i_gain[13]_i_1__2\ : label is "soft_lutpair60";
  attribute SOFT_HLUTNM of \i_gain[14]_i_1__2\ : label is "soft_lutpair62";
  attribute SOFT_HLUTNM of \i_gain[15]_i_1__1\ : label is "soft_lutpair61";
  attribute SOFT_HLUTNM of \i_gain[1]_i_1__2\ : label is "soft_lutpair59";
  attribute SOFT_HLUTNM of \i_gain[2]_i_1__2\ : label is "soft_lutpair60";
  attribute SOFT_HLUTNM of \i_gain[3]_i_1__2\ : label is "soft_lutpair61";
  attribute SOFT_HLUTNM of \i_gain[4]_i_1__2\ : label is "soft_lutpair58";
  attribute SOFT_HLUTNM of \i_gain[5]_i_1__2\ : label is "soft_lutpair57";
  attribute SOFT_HLUTNM of \i_gain[6]_i_1__2\ : label is "soft_lutpair63";
  attribute SOFT_HLUTNM of \i_gain[8]_i_1__2\ : label is "soft_lutpair63";
  attribute SOFT_HLUTNM of \i_gain[9]_i_1__2\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \q_gain[10]_i_1__2\ : label is "soft_lutpair55";
  attribute SOFT_HLUTNM of \q_gain[10]_i_2__2\ : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \q_gain[11]_i_1__2\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \q_gain[12]_i_1__2\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \q_gain[14]_i_1__2\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \q_gain[15]_i_1__2\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \q_gain[15]_i_2__2\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \q_gain[1]_i_1__2\ : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of \q_gain[2]_i_1__2\ : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of \q_gain[4]_i_1__2\ : label is "soft_lutpair58";
  attribute SOFT_HLUTNM of \q_gain[4]_i_2__2\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \q_gain[5]_i_1__2\ : label is "soft_lutpair57";
  attribute SOFT_HLUTNM of \q_gain[5]_i_2__2\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \q_gain[6]_i_1__2\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \q_gain[7]_i_1__2\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \q_gain[9]_i_1__2\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \q_gain[9]_i_2__2\ : label is "soft_lutpair48";
  attribute DEST_EXT_HSK : integer;
  attribute DEST_EXT_HSK of xpm_cdc_handshake_inst : label is 0;
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of xpm_cdc_handshake_inst : label is 2;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of xpm_cdc_handshake_inst : label is 0;
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of xpm_cdc_handshake_inst : label is 0;
  attribute SRC_SYNC_FF : integer;
  attribute SRC_SYNC_FF of xpm_cdc_handshake_inst : label is 2;
  attribute VERSION : integer;
  attribute VERSION of xpm_cdc_handshake_inst : label is 0;
  attribute WIDTH : integer;
  attribute WIDTH of xpm_cdc_handshake_inst : label is 32;
  attribute XPM_CDC : string;
  attribute XPM_CDC of xpm_cdc_handshake_inst : label is "HANDSHAKE";
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of xpm_cdc_handshake_inst : label is "TRUE";
begin
  p_0_in <= \^p_0_in\;
\i_gain[0]_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(0),
      I1 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[0]\
    );
\i_gain[10]_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(10),
      I1 => ctrl2_tdata(31),
      O => D(9)
    );
\i_gain[11]_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(11),
      I1 => ctrl2_tdata(31),
      O => D(10)
    );
\i_gain[12]_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(12),
      I1 => ctrl2_tdata(31),
      O => D(11)
    );
\i_gain[13]_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => ctrl2_tdata(31),
      I1 => ctrl2_tdata(13),
      O => D(12)
    );
\i_gain[14]_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(14),
      I1 => ctrl2_tdata(31),
      O => D(13)
    );
\i_gain[15]_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(15),
      I1 => ctrl2_tdata(31),
      O => D(14)
    );
\i_gain[1]_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(1),
      I1 => ctrl2_tdata(31),
      O => D(0)
    );
\i_gain[2]_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(2),
      I1 => ctrl2_tdata(31),
      O => D(1)
    );
\i_gain[3]_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(3),
      I1 => ctrl2_tdata(31),
      O => D(2)
    );
\i_gain[4]_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(4),
      I1 => ctrl2_tdata(31),
      O => D(3)
    );
\i_gain[5]_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(5),
      I1 => ctrl2_tdata(31),
      O => D(4)
    );
\i_gain[6]_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(6),
      I1 => ctrl2_tdata(31),
      O => D(5)
    );
\i_gain[7]_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(7),
      I1 => ctrl2_tdata(31),
      O => D(6)
    );
\i_gain[8]_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(8),
      I1 => ctrl2_tdata(31),
      O => D(7)
    );
\i_gain[9]_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(9),
      I1 => ctrl2_tdata(31),
      O => D(8)
    );
\q_gain[10]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(10),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[10]_i_2__2_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(9)
    );
\q_gain[10]_i_2__2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000010"
    )
        port map (
      I0 => ctrl2_tdata(8),
      I1 => ctrl2_tdata(6),
      I2 => \q_gain[8]_i_2__2_n_0\,
      I3 => ctrl2_tdata(7),
      I4 => ctrl2_tdata(9),
      O => \q_gain[10]_i_2__2_n_0\
    );
\q_gain[11]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(11),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[13]_i_2__2_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(10)
    );
\q_gain[12]_i_1__2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000066A6"
    )
        port map (
      I0 => ctrl2_tdata(12),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[13]_i_2__2_n_0\,
      I3 => ctrl2_tdata(11),
      I4 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(11)
    );
\q_gain[13]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BEBEBEBEBEEEBEBE"
    )
        port map (
      I0 => ctrl2_tdata(31),
      I1 => ctrl2_tdata(13),
      I2 => ctrl2_tdata(30),
      I3 => ctrl2_tdata(11),
      I4 => \q_gain[13]_i_2__2_n_0\,
      I5 => ctrl2_tdata(12),
      O => \dest_hsdata_ff_reg[15]\(12)
    );
\q_gain[13]_i_2__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000010"
    )
        port map (
      I0 => ctrl2_tdata(9),
      I1 => ctrl2_tdata(7),
      I2 => \q_gain[8]_i_2__2_n_0\,
      I3 => ctrl2_tdata(6),
      I4 => ctrl2_tdata(8),
      I5 => ctrl2_tdata(10),
      O => \q_gain[13]_i_2__2_n_0\
    );
\q_gain[14]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(14),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[15]_i_2__2_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(13)
    );
\q_gain[15]_i_1__2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000066A6"
    )
        port map (
      I0 => ctrl2_tdata(15),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[15]_i_2__2_n_0\,
      I3 => ctrl2_tdata(14),
      I4 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(14)
    );
\q_gain[15]_i_2__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => ctrl2_tdata(12),
      I1 => \q_gain[13]_i_2__2_n_0\,
      I2 => ctrl2_tdata(11),
      I3 => ctrl2_tdata(13),
      O => \q_gain[15]_i_2__2_n_0\
    );
\q_gain[1]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"006A"
    )
        port map (
      I0 => ctrl2_tdata(1),
      I1 => ctrl2_tdata(30),
      I2 => ctrl2_tdata(0),
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(0)
    );
\q_gain[2]_i_1__2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000666A"
    )
        port map (
      I0 => ctrl2_tdata(2),
      I1 => ctrl2_tdata(30),
      I2 => ctrl2_tdata(1),
      I3 => ctrl2_tdata(0),
      I4 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(1)
    );
\q_gain[3]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000006666666A"
    )
        port map (
      I0 => ctrl2_tdata(3),
      I1 => ctrl2_tdata(30),
      I2 => ctrl2_tdata(0),
      I3 => ctrl2_tdata(1),
      I4 => ctrl2_tdata(2),
      I5 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(2)
    );
\q_gain[4]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(4),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[4]_i_2__2_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(3)
    );
\q_gain[4]_i_2__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => ctrl2_tdata(2),
      I1 => ctrl2_tdata(1),
      I2 => ctrl2_tdata(0),
      I3 => ctrl2_tdata(3),
      O => \q_gain[4]_i_2__2_n_0\
    );
\q_gain[5]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(5),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[5]_i_2__2_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(4)
    );
\q_gain[5]_i_2__2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => ctrl2_tdata(3),
      I1 => ctrl2_tdata(0),
      I2 => ctrl2_tdata(1),
      I3 => ctrl2_tdata(2),
      I4 => ctrl2_tdata(4),
      O => \q_gain[5]_i_2__2_n_0\
    );
\q_gain[6]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(6),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[8]_i_2__2_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(5)
    );
\q_gain[7]_i_1__2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000066A6"
    )
        port map (
      I0 => ctrl2_tdata(7),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[8]_i_2__2_n_0\,
      I3 => ctrl2_tdata(6),
      I4 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(6)
    );
\q_gain[8]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000066666A66"
    )
        port map (
      I0 => ctrl2_tdata(8),
      I1 => ctrl2_tdata(30),
      I2 => ctrl2_tdata(6),
      I3 => \q_gain[8]_i_2__2_n_0\,
      I4 => ctrl2_tdata(7),
      I5 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(7)
    );
\q_gain[8]_i_2__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => ctrl2_tdata(4),
      I1 => ctrl2_tdata(2),
      I2 => ctrl2_tdata(1),
      I3 => ctrl2_tdata(0),
      I4 => ctrl2_tdata(3),
      I5 => ctrl2_tdata(5),
      O => \q_gain[8]_i_2__2_n_0\
    );
\q_gain[9]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(9),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[9]_i_2__2_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(8)
    );
\q_gain[9]_i_2__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => ctrl2_tdata(7),
      I1 => \q_gain[8]_i_2__2_n_0\,
      I2 => ctrl2_tdata(6),
      I3 => ctrl2_tdata(8),
      O => \q_gain[9]_i_2__2_n_0\
    );
\s_axis_tready_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0002"
    )
        port map (
      I0 => s_axi_ctrl_aresetn_d,
      I1 => src_rcv,
      I2 => src_send_reg_n_0,
      I3 => m_axis_tvalid(0),
      O => \s_axis_tready_i_1__2_n_0\
    );
s_axis_tready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \s_axis_tready_i_1__2_n_0\,
      Q => m_axis_tready(0),
      R => '0'
    );
src_send_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s_axi_ctrl_aresetn_d,
      O => \^p_0_in\
    );
\src_send_i_1__2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"0E"
    )
        port map (
      I0 => m_axis_tvalid(0),
      I1 => src_send_reg_n_0,
      I2 => src_rcv,
      O => \src_send_i_1__2_n_0\
    );
src_send_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \src_send_i_1__2_n_0\,
      Q => src_send_reg_n_0,
      R => \^p_0_in\
    );
xpm_cdc_handshake_inst: entity work.dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake
     port map (
      dest_ack => '0',
      dest_clk => dfe_aclk,
      dest_out(31 downto 0) => ctrl2_tdata(31 downto 0),
      dest_req => E(0),
      src_clk => s_axi_ctrl_aclk,
      src_in(31 downto 0) => m_axis_tdata(31 downto 0),
      src_rcv => src_rcv,
      src_send => src_send_reg_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__1\ is
  port (
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axis_tready : out STD_LOGIC_VECTOR ( 0 to 0 );
    p_1_in : out STD_LOGIC_VECTOR ( 15 downto 0 );
    D : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_ctrl_aclk : in STD_LOGIC;
    m_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dfe_aclk : in STD_LOGIC;
    p_0_in : in STD_LOGIC;
    s_axi_ctrl_aresetn_d : in STD_LOGIC;
    m_axis_tvalid : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__1\ : entity is "dfe_reg_sync_transfer_xpm";
end \dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__1\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__1\ is
  signal ctrl2_tdata : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \q_gain[10]_i_2_n_0\ : STD_LOGIC;
  signal \q_gain[13]_i_2_n_0\ : STD_LOGIC;
  signal \q_gain[15]_i_2_n_0\ : STD_LOGIC;
  signal \q_gain[4]_i_2_n_0\ : STD_LOGIC;
  signal \q_gain[5]_i_2_n_0\ : STD_LOGIC;
  signal \q_gain[8]_i_2_n_0\ : STD_LOGIC;
  signal \q_gain[9]_i_2_n_0\ : STD_LOGIC;
  signal s_axis_tready_i_1_n_0 : STD_LOGIC;
  signal src_rcv : STD_LOGIC;
  signal src_send_i_2_n_0 : STD_LOGIC;
  signal src_send_reg_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \i_gain[0]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \i_gain[10]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \i_gain[11]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \i_gain[12]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \i_gain[13]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \i_gain[14]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \i_gain[15]_i_2\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \i_gain[1]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \i_gain[2]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \i_gain[3]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \i_gain[4]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \i_gain[5]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \i_gain[6]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \i_gain[8]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \i_gain[9]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \q_gain[10]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \q_gain[10]_i_2\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \q_gain[11]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \q_gain[12]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \q_gain[14]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \q_gain[15]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \q_gain[15]_i_2\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \q_gain[1]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \q_gain[2]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \q_gain[4]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \q_gain[4]_i_2\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \q_gain[5]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \q_gain[5]_i_2\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \q_gain[6]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \q_gain[7]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \q_gain[9]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \q_gain[9]_i_2\ : label is "soft_lutpair0";
  attribute DEST_EXT_HSK : integer;
  attribute DEST_EXT_HSK of xpm_cdc_handshake_inst : label is 0;
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of xpm_cdc_handshake_inst : label is 2;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of xpm_cdc_handshake_inst : label is 0;
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of xpm_cdc_handshake_inst : label is 0;
  attribute SRC_SYNC_FF : integer;
  attribute SRC_SYNC_FF of xpm_cdc_handshake_inst : label is 2;
  attribute VERSION : integer;
  attribute VERSION of xpm_cdc_handshake_inst : label is 0;
  attribute WIDTH : integer;
  attribute WIDTH of xpm_cdc_handshake_inst : label is 32;
  attribute XPM_CDC : string;
  attribute XPM_CDC of xpm_cdc_handshake_inst : label is "HANDSHAKE";
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of xpm_cdc_handshake_inst : label is "TRUE";
begin
\i_gain[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(0),
      I1 => ctrl2_tdata(31),
      O => p_1_in(0)
    );
\i_gain[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(10),
      I1 => ctrl2_tdata(31),
      O => p_1_in(10)
    );
\i_gain[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(11),
      I1 => ctrl2_tdata(31),
      O => p_1_in(11)
    );
\i_gain[12]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(12),
      I1 => ctrl2_tdata(31),
      O => p_1_in(12)
    );
\i_gain[13]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => ctrl2_tdata(31),
      I1 => ctrl2_tdata(13),
      O => p_1_in(13)
    );
\i_gain[14]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(14),
      I1 => ctrl2_tdata(31),
      O => p_1_in(14)
    );
\i_gain[15]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(15),
      I1 => ctrl2_tdata(31),
      O => p_1_in(15)
    );
\i_gain[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(1),
      I1 => ctrl2_tdata(31),
      O => p_1_in(1)
    );
\i_gain[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(2),
      I1 => ctrl2_tdata(31),
      O => p_1_in(2)
    );
\i_gain[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(3),
      I1 => ctrl2_tdata(31),
      O => p_1_in(3)
    );
\i_gain[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(4),
      I1 => ctrl2_tdata(31),
      O => p_1_in(4)
    );
\i_gain[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(5),
      I1 => ctrl2_tdata(31),
      O => p_1_in(5)
    );
\i_gain[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(6),
      I1 => ctrl2_tdata(31),
      O => p_1_in(6)
    );
\i_gain[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(7),
      I1 => ctrl2_tdata(31),
      O => p_1_in(7)
    );
\i_gain[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(8),
      I1 => ctrl2_tdata(31),
      O => p_1_in(8)
    );
\i_gain[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(9),
      I1 => ctrl2_tdata(31),
      O => p_1_in(9)
    );
\q_gain[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(10),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[10]_i_2_n_0\,
      I3 => ctrl2_tdata(31),
      O => D(9)
    );
\q_gain[10]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000010"
    )
        port map (
      I0 => ctrl2_tdata(8),
      I1 => ctrl2_tdata(6),
      I2 => \q_gain[8]_i_2_n_0\,
      I3 => ctrl2_tdata(7),
      I4 => ctrl2_tdata(9),
      O => \q_gain[10]_i_2_n_0\
    );
\q_gain[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(11),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[13]_i_2_n_0\,
      I3 => ctrl2_tdata(31),
      O => D(10)
    );
\q_gain[12]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000066A6"
    )
        port map (
      I0 => ctrl2_tdata(12),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[13]_i_2_n_0\,
      I3 => ctrl2_tdata(11),
      I4 => ctrl2_tdata(31),
      O => D(11)
    );
\q_gain[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BEBEBEBEBEEEBEBE"
    )
        port map (
      I0 => ctrl2_tdata(31),
      I1 => ctrl2_tdata(13),
      I2 => ctrl2_tdata(30),
      I3 => ctrl2_tdata(11),
      I4 => \q_gain[13]_i_2_n_0\,
      I5 => ctrl2_tdata(12),
      O => D(12)
    );
\q_gain[13]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000010"
    )
        port map (
      I0 => ctrl2_tdata(9),
      I1 => ctrl2_tdata(7),
      I2 => \q_gain[8]_i_2_n_0\,
      I3 => ctrl2_tdata(6),
      I4 => ctrl2_tdata(8),
      I5 => ctrl2_tdata(10),
      O => \q_gain[13]_i_2_n_0\
    );
\q_gain[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(14),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[15]_i_2_n_0\,
      I3 => ctrl2_tdata(31),
      O => D(13)
    );
\q_gain[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000066A6"
    )
        port map (
      I0 => ctrl2_tdata(15),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[15]_i_2_n_0\,
      I3 => ctrl2_tdata(14),
      I4 => ctrl2_tdata(31),
      O => D(14)
    );
\q_gain[15]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => ctrl2_tdata(12),
      I1 => \q_gain[13]_i_2_n_0\,
      I2 => ctrl2_tdata(11),
      I3 => ctrl2_tdata(13),
      O => \q_gain[15]_i_2_n_0\
    );
\q_gain[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"006A"
    )
        port map (
      I0 => ctrl2_tdata(1),
      I1 => ctrl2_tdata(30),
      I2 => ctrl2_tdata(0),
      I3 => ctrl2_tdata(31),
      O => D(0)
    );
\q_gain[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000666A"
    )
        port map (
      I0 => ctrl2_tdata(2),
      I1 => ctrl2_tdata(30),
      I2 => ctrl2_tdata(1),
      I3 => ctrl2_tdata(0),
      I4 => ctrl2_tdata(31),
      O => D(1)
    );
\q_gain[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000006666666A"
    )
        port map (
      I0 => ctrl2_tdata(3),
      I1 => ctrl2_tdata(30),
      I2 => ctrl2_tdata(0),
      I3 => ctrl2_tdata(1),
      I4 => ctrl2_tdata(2),
      I5 => ctrl2_tdata(31),
      O => D(2)
    );
\q_gain[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(4),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[4]_i_2_n_0\,
      I3 => ctrl2_tdata(31),
      O => D(3)
    );
\q_gain[4]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => ctrl2_tdata(2),
      I1 => ctrl2_tdata(1),
      I2 => ctrl2_tdata(0),
      I3 => ctrl2_tdata(3),
      O => \q_gain[4]_i_2_n_0\
    );
\q_gain[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(5),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[5]_i_2_n_0\,
      I3 => ctrl2_tdata(31),
      O => D(4)
    );
\q_gain[5]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => ctrl2_tdata(3),
      I1 => ctrl2_tdata(0),
      I2 => ctrl2_tdata(1),
      I3 => ctrl2_tdata(2),
      I4 => ctrl2_tdata(4),
      O => \q_gain[5]_i_2_n_0\
    );
\q_gain[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(6),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[8]_i_2_n_0\,
      I3 => ctrl2_tdata(31),
      O => D(5)
    );
\q_gain[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000066A6"
    )
        port map (
      I0 => ctrl2_tdata(7),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[8]_i_2_n_0\,
      I3 => ctrl2_tdata(6),
      I4 => ctrl2_tdata(31),
      O => D(6)
    );
\q_gain[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000066666A66"
    )
        port map (
      I0 => ctrl2_tdata(8),
      I1 => ctrl2_tdata(30),
      I2 => ctrl2_tdata(6),
      I3 => \q_gain[8]_i_2_n_0\,
      I4 => ctrl2_tdata(7),
      I5 => ctrl2_tdata(31),
      O => D(7)
    );
\q_gain[8]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => ctrl2_tdata(4),
      I1 => ctrl2_tdata(2),
      I2 => ctrl2_tdata(1),
      I3 => ctrl2_tdata(0),
      I4 => ctrl2_tdata(3),
      I5 => ctrl2_tdata(5),
      O => \q_gain[8]_i_2_n_0\
    );
\q_gain[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(9),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[9]_i_2_n_0\,
      I3 => ctrl2_tdata(31),
      O => D(8)
    );
\q_gain[9]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => ctrl2_tdata(7),
      I1 => \q_gain[8]_i_2_n_0\,
      I2 => ctrl2_tdata(6),
      I3 => ctrl2_tdata(8),
      O => \q_gain[9]_i_2_n_0\
    );
s_axis_tready_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0002"
    )
        port map (
      I0 => s_axi_ctrl_aresetn_d,
      I1 => src_rcv,
      I2 => src_send_reg_n_0,
      I3 => m_axis_tvalid(0),
      O => s_axis_tready_i_1_n_0
    );
s_axis_tready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => s_axis_tready_i_1_n_0,
      Q => m_axis_tready(0),
      R => '0'
    );
src_send_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"0E"
    )
        port map (
      I0 => m_axis_tvalid(0),
      I1 => src_send_reg_n_0,
      I2 => src_rcv,
      O => src_send_i_2_n_0
    );
src_send_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => src_send_i_2_n_0,
      Q => src_send_reg_n_0,
      R => p_0_in
    );
xpm_cdc_handshake_inst: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__1\
     port map (
      dest_ack => '0',
      dest_clk => dfe_aclk,
      dest_out(31 downto 0) => ctrl2_tdata(31 downto 0),
      dest_req => E(0),
      src_clk => s_axi_ctrl_aclk,
      src_in(31 downto 0) => m_axis_tdata(31 downto 0),
      src_rcv => src_rcv,
      src_send => src_send_reg_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__2\ is
  port (
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axis_tready : out STD_LOGIC_VECTOR ( 0 to 0 );
    \dest_hsdata_ff_reg[0]\ : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 14 downto 0 );
    \dest_hsdata_ff_reg[15]\ : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_ctrl_aclk : in STD_LOGIC;
    m_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dfe_aclk : in STD_LOGIC;
    p_0_in : in STD_LOGIC;
    s_axi_ctrl_aresetn_d : in STD_LOGIC;
    m_axis_tvalid : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__2\ : entity is "dfe_reg_sync_transfer_xpm";
end \dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__2\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__2\ is
  signal ctrl2_tdata : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \q_gain[10]_i_2__0_n_0\ : STD_LOGIC;
  signal \q_gain[13]_i_2__0_n_0\ : STD_LOGIC;
  signal \q_gain[15]_i_2__0_n_0\ : STD_LOGIC;
  signal \q_gain[4]_i_2__0_n_0\ : STD_LOGIC;
  signal \q_gain[5]_i_2__0_n_0\ : STD_LOGIC;
  signal \q_gain[8]_i_2__0_n_0\ : STD_LOGIC;
  signal \q_gain[9]_i_2__0_n_0\ : STD_LOGIC;
  signal \s_axis_tready_i_1__0_n_0\ : STD_LOGIC;
  signal src_rcv : STD_LOGIC;
  signal \src_send_i_1__0_n_0\ : STD_LOGIC;
  signal src_send_reg_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \i_gain[0]_i_1__0\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \i_gain[10]_i_1__0\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \i_gain[11]_i_1__0\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \i_gain[12]_i_1__0\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \i_gain[13]_i_1__0\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \i_gain[14]_i_1__0\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \i_gain[15]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \i_gain[1]_i_1__0\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \i_gain[2]_i_1__0\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \i_gain[3]_i_1__0\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \i_gain[4]_i_1__0\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \i_gain[5]_i_1__0\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \i_gain[6]_i_1__0\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \i_gain[8]_i_1__0\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \i_gain[9]_i_1__0\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \q_gain[10]_i_1__0\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \q_gain[10]_i_2__0\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \q_gain[11]_i_1__0\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \q_gain[12]_i_1__0\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \q_gain[14]_i_1__0\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \q_gain[15]_i_1__0\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \q_gain[15]_i_2__0\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \q_gain[1]_i_1__0\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \q_gain[2]_i_1__0\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \q_gain[4]_i_1__0\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \q_gain[4]_i_2__0\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \q_gain[5]_i_1__0\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \q_gain[5]_i_2__0\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \q_gain[6]_i_1__0\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \q_gain[7]_i_1__0\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \q_gain[9]_i_1__0\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \q_gain[9]_i_2__0\ : label is "soft_lutpair16";
  attribute DEST_EXT_HSK : integer;
  attribute DEST_EXT_HSK of xpm_cdc_handshake_inst : label is 0;
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of xpm_cdc_handshake_inst : label is 2;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of xpm_cdc_handshake_inst : label is 0;
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of xpm_cdc_handshake_inst : label is 0;
  attribute SRC_SYNC_FF : integer;
  attribute SRC_SYNC_FF of xpm_cdc_handshake_inst : label is 2;
  attribute VERSION : integer;
  attribute VERSION of xpm_cdc_handshake_inst : label is 0;
  attribute WIDTH : integer;
  attribute WIDTH of xpm_cdc_handshake_inst : label is 32;
  attribute XPM_CDC : string;
  attribute XPM_CDC of xpm_cdc_handshake_inst : label is "HANDSHAKE";
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of xpm_cdc_handshake_inst : label is "TRUE";
begin
\i_gain[0]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(0),
      I1 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[0]\
    );
\i_gain[10]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(10),
      I1 => ctrl2_tdata(31),
      O => D(9)
    );
\i_gain[11]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(11),
      I1 => ctrl2_tdata(31),
      O => D(10)
    );
\i_gain[12]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(12),
      I1 => ctrl2_tdata(31),
      O => D(11)
    );
\i_gain[13]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => ctrl2_tdata(31),
      I1 => ctrl2_tdata(13),
      O => D(12)
    );
\i_gain[14]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(14),
      I1 => ctrl2_tdata(31),
      O => D(13)
    );
\i_gain[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(15),
      I1 => ctrl2_tdata(31),
      O => D(14)
    );
\i_gain[1]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(1),
      I1 => ctrl2_tdata(31),
      O => D(0)
    );
\i_gain[2]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(2),
      I1 => ctrl2_tdata(31),
      O => D(1)
    );
\i_gain[3]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(3),
      I1 => ctrl2_tdata(31),
      O => D(2)
    );
\i_gain[4]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(4),
      I1 => ctrl2_tdata(31),
      O => D(3)
    );
\i_gain[5]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(5),
      I1 => ctrl2_tdata(31),
      O => D(4)
    );
\i_gain[6]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(6),
      I1 => ctrl2_tdata(31),
      O => D(5)
    );
\i_gain[7]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(7),
      I1 => ctrl2_tdata(31),
      O => D(6)
    );
\i_gain[8]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(8),
      I1 => ctrl2_tdata(31),
      O => D(7)
    );
\i_gain[9]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(9),
      I1 => ctrl2_tdata(31),
      O => D(8)
    );
\q_gain[10]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(10),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[10]_i_2__0_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(9)
    );
\q_gain[10]_i_2__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000010"
    )
        port map (
      I0 => ctrl2_tdata(8),
      I1 => ctrl2_tdata(6),
      I2 => \q_gain[8]_i_2__0_n_0\,
      I3 => ctrl2_tdata(7),
      I4 => ctrl2_tdata(9),
      O => \q_gain[10]_i_2__0_n_0\
    );
\q_gain[11]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(11),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[13]_i_2__0_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(10)
    );
\q_gain[12]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000066A6"
    )
        port map (
      I0 => ctrl2_tdata(12),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[13]_i_2__0_n_0\,
      I3 => ctrl2_tdata(11),
      I4 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(11)
    );
\q_gain[13]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BEBEBEBEBEEEBEBE"
    )
        port map (
      I0 => ctrl2_tdata(31),
      I1 => ctrl2_tdata(13),
      I2 => ctrl2_tdata(30),
      I3 => ctrl2_tdata(11),
      I4 => \q_gain[13]_i_2__0_n_0\,
      I5 => ctrl2_tdata(12),
      O => \dest_hsdata_ff_reg[15]\(12)
    );
\q_gain[13]_i_2__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000010"
    )
        port map (
      I0 => ctrl2_tdata(9),
      I1 => ctrl2_tdata(7),
      I2 => \q_gain[8]_i_2__0_n_0\,
      I3 => ctrl2_tdata(6),
      I4 => ctrl2_tdata(8),
      I5 => ctrl2_tdata(10),
      O => \q_gain[13]_i_2__0_n_0\
    );
\q_gain[14]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(14),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[15]_i_2__0_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(13)
    );
\q_gain[15]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000066A6"
    )
        port map (
      I0 => ctrl2_tdata(15),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[15]_i_2__0_n_0\,
      I3 => ctrl2_tdata(14),
      I4 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(14)
    );
\q_gain[15]_i_2__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => ctrl2_tdata(12),
      I1 => \q_gain[13]_i_2__0_n_0\,
      I2 => ctrl2_tdata(11),
      I3 => ctrl2_tdata(13),
      O => \q_gain[15]_i_2__0_n_0\
    );
\q_gain[1]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"006A"
    )
        port map (
      I0 => ctrl2_tdata(1),
      I1 => ctrl2_tdata(30),
      I2 => ctrl2_tdata(0),
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(0)
    );
\q_gain[2]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000666A"
    )
        port map (
      I0 => ctrl2_tdata(2),
      I1 => ctrl2_tdata(30),
      I2 => ctrl2_tdata(1),
      I3 => ctrl2_tdata(0),
      I4 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(1)
    );
\q_gain[3]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000006666666A"
    )
        port map (
      I0 => ctrl2_tdata(3),
      I1 => ctrl2_tdata(30),
      I2 => ctrl2_tdata(0),
      I3 => ctrl2_tdata(1),
      I4 => ctrl2_tdata(2),
      I5 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(2)
    );
\q_gain[4]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(4),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[4]_i_2__0_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(3)
    );
\q_gain[4]_i_2__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => ctrl2_tdata(2),
      I1 => ctrl2_tdata(1),
      I2 => ctrl2_tdata(0),
      I3 => ctrl2_tdata(3),
      O => \q_gain[4]_i_2__0_n_0\
    );
\q_gain[5]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(5),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[5]_i_2__0_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(4)
    );
\q_gain[5]_i_2__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => ctrl2_tdata(3),
      I1 => ctrl2_tdata(0),
      I2 => ctrl2_tdata(1),
      I3 => ctrl2_tdata(2),
      I4 => ctrl2_tdata(4),
      O => \q_gain[5]_i_2__0_n_0\
    );
\q_gain[6]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(6),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[8]_i_2__0_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(5)
    );
\q_gain[7]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000066A6"
    )
        port map (
      I0 => ctrl2_tdata(7),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[8]_i_2__0_n_0\,
      I3 => ctrl2_tdata(6),
      I4 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(6)
    );
\q_gain[8]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000066666A66"
    )
        port map (
      I0 => ctrl2_tdata(8),
      I1 => ctrl2_tdata(30),
      I2 => ctrl2_tdata(6),
      I3 => \q_gain[8]_i_2__0_n_0\,
      I4 => ctrl2_tdata(7),
      I5 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(7)
    );
\q_gain[8]_i_2__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => ctrl2_tdata(4),
      I1 => ctrl2_tdata(2),
      I2 => ctrl2_tdata(1),
      I3 => ctrl2_tdata(0),
      I4 => ctrl2_tdata(3),
      I5 => ctrl2_tdata(5),
      O => \q_gain[8]_i_2__0_n_0\
    );
\q_gain[9]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(9),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[9]_i_2__0_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(8)
    );
\q_gain[9]_i_2__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => ctrl2_tdata(7),
      I1 => \q_gain[8]_i_2__0_n_0\,
      I2 => ctrl2_tdata(6),
      I3 => ctrl2_tdata(8),
      O => \q_gain[9]_i_2__0_n_0\
    );
\s_axis_tready_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0002"
    )
        port map (
      I0 => s_axi_ctrl_aresetn_d,
      I1 => src_rcv,
      I2 => src_send_reg_n_0,
      I3 => m_axis_tvalid(0),
      O => \s_axis_tready_i_1__0_n_0\
    );
s_axis_tready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \s_axis_tready_i_1__0_n_0\,
      Q => m_axis_tready(0),
      R => '0'
    );
\src_send_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"0E"
    )
        port map (
      I0 => m_axis_tvalid(0),
      I1 => src_send_reg_n_0,
      I2 => src_rcv,
      O => \src_send_i_1__0_n_0\
    );
src_send_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \src_send_i_1__0_n_0\,
      Q => src_send_reg_n_0,
      R => p_0_in
    );
xpm_cdc_handshake_inst: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__2\
     port map (
      dest_ack => '0',
      dest_clk => dfe_aclk,
      dest_out(31 downto 0) => ctrl2_tdata(31 downto 0),
      dest_req => E(0),
      src_clk => s_axi_ctrl_aclk,
      src_in(31 downto 0) => m_axis_tdata(31 downto 0),
      src_rcv => src_rcv,
      src_send => src_send_reg_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__3\ is
  port (
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axis_tready : out STD_LOGIC_VECTOR ( 0 to 0 );
    \dest_hsdata_ff_reg[0]\ : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 14 downto 0 );
    \dest_hsdata_ff_reg[15]\ : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_ctrl_aclk : in STD_LOGIC;
    m_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dfe_aclk : in STD_LOGIC;
    p_0_in : in STD_LOGIC;
    s_axi_ctrl_aresetn_d : in STD_LOGIC;
    m_axis_tvalid : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__3\ : entity is "dfe_reg_sync_transfer_xpm";
end \dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__3\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__3\ is
  signal ctrl2_tdata : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \q_gain[10]_i_2__1_n_0\ : STD_LOGIC;
  signal \q_gain[13]_i_2__1_n_0\ : STD_LOGIC;
  signal \q_gain[15]_i_2__1_n_0\ : STD_LOGIC;
  signal \q_gain[4]_i_2__1_n_0\ : STD_LOGIC;
  signal \q_gain[5]_i_2__1_n_0\ : STD_LOGIC;
  signal \q_gain[8]_i_2__1_n_0\ : STD_LOGIC;
  signal \q_gain[9]_i_2__1_n_0\ : STD_LOGIC;
  signal \s_axis_tready_i_1__1_n_0\ : STD_LOGIC;
  signal src_rcv : STD_LOGIC;
  signal \src_send_i_1__1_n_0\ : STD_LOGIC;
  signal src_send_reg_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \i_gain[0]_i_1__1\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \i_gain[10]_i_1__1\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \i_gain[11]_i_1__1\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \i_gain[12]_i_1__1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \i_gain[13]_i_1__1\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \i_gain[14]_i_1__1\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \i_gain[15]_i_1__0\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \i_gain[1]_i_1__1\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \i_gain[2]_i_1__1\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \i_gain[3]_i_1__1\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \i_gain[4]_i_1__1\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \i_gain[5]_i_1__1\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \i_gain[6]_i_1__1\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \i_gain[8]_i_1__1\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \i_gain[9]_i_1__1\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \q_gain[10]_i_1__1\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \q_gain[10]_i_2__1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \q_gain[11]_i_1__1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \q_gain[12]_i_1__1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \q_gain[14]_i_1__1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \q_gain[15]_i_1__1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \q_gain[15]_i_2__1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \q_gain[1]_i_1__1\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \q_gain[2]_i_1__1\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \q_gain[4]_i_1__1\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \q_gain[4]_i_2__1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \q_gain[5]_i_1__1\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \q_gain[5]_i_2__1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \q_gain[6]_i_1__1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \q_gain[7]_i_1__1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \q_gain[9]_i_1__1\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \q_gain[9]_i_2__1\ : label is "soft_lutpair32";
  attribute DEST_EXT_HSK : integer;
  attribute DEST_EXT_HSK of xpm_cdc_handshake_inst : label is 0;
  attribute DEST_SYNC_FF : integer;
  attribute DEST_SYNC_FF of xpm_cdc_handshake_inst : label is 2;
  attribute INIT_SYNC_FF : integer;
  attribute INIT_SYNC_FF of xpm_cdc_handshake_inst : label is 0;
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of xpm_cdc_handshake_inst : label is 0;
  attribute SRC_SYNC_FF : integer;
  attribute SRC_SYNC_FF of xpm_cdc_handshake_inst : label is 2;
  attribute VERSION : integer;
  attribute VERSION of xpm_cdc_handshake_inst : label is 0;
  attribute WIDTH : integer;
  attribute WIDTH of xpm_cdc_handshake_inst : label is 32;
  attribute XPM_CDC : string;
  attribute XPM_CDC of xpm_cdc_handshake_inst : label is "HANDSHAKE";
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of xpm_cdc_handshake_inst : label is "TRUE";
begin
\i_gain[0]_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(0),
      I1 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[0]\
    );
\i_gain[10]_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(10),
      I1 => ctrl2_tdata(31),
      O => D(9)
    );
\i_gain[11]_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(11),
      I1 => ctrl2_tdata(31),
      O => D(10)
    );
\i_gain[12]_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(12),
      I1 => ctrl2_tdata(31),
      O => D(11)
    );
\i_gain[13]_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => ctrl2_tdata(31),
      I1 => ctrl2_tdata(13),
      O => D(12)
    );
\i_gain[14]_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(14),
      I1 => ctrl2_tdata(31),
      O => D(13)
    );
\i_gain[15]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(15),
      I1 => ctrl2_tdata(31),
      O => D(14)
    );
\i_gain[1]_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(1),
      I1 => ctrl2_tdata(31),
      O => D(0)
    );
\i_gain[2]_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(2),
      I1 => ctrl2_tdata(31),
      O => D(1)
    );
\i_gain[3]_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(3),
      I1 => ctrl2_tdata(31),
      O => D(2)
    );
\i_gain[4]_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(4),
      I1 => ctrl2_tdata(31),
      O => D(3)
    );
\i_gain[5]_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(5),
      I1 => ctrl2_tdata(31),
      O => D(4)
    );
\i_gain[6]_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(6),
      I1 => ctrl2_tdata(31),
      O => D(5)
    );
\i_gain[7]_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(7),
      I1 => ctrl2_tdata(31),
      O => D(6)
    );
\i_gain[8]_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(8),
      I1 => ctrl2_tdata(31),
      O => D(7)
    );
\i_gain[9]_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ctrl2_tdata(9),
      I1 => ctrl2_tdata(31),
      O => D(8)
    );
\q_gain[10]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(10),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[10]_i_2__1_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(9)
    );
\q_gain[10]_i_2__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000010"
    )
        port map (
      I0 => ctrl2_tdata(8),
      I1 => ctrl2_tdata(6),
      I2 => \q_gain[8]_i_2__1_n_0\,
      I3 => ctrl2_tdata(7),
      I4 => ctrl2_tdata(9),
      O => \q_gain[10]_i_2__1_n_0\
    );
\q_gain[11]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(11),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[13]_i_2__1_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(10)
    );
\q_gain[12]_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000066A6"
    )
        port map (
      I0 => ctrl2_tdata(12),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[13]_i_2__1_n_0\,
      I3 => ctrl2_tdata(11),
      I4 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(11)
    );
\q_gain[13]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BEBEBEBEBEEEBEBE"
    )
        port map (
      I0 => ctrl2_tdata(31),
      I1 => ctrl2_tdata(13),
      I2 => ctrl2_tdata(30),
      I3 => ctrl2_tdata(11),
      I4 => \q_gain[13]_i_2__1_n_0\,
      I5 => ctrl2_tdata(12),
      O => \dest_hsdata_ff_reg[15]\(12)
    );
\q_gain[13]_i_2__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000010"
    )
        port map (
      I0 => ctrl2_tdata(9),
      I1 => ctrl2_tdata(7),
      I2 => \q_gain[8]_i_2__1_n_0\,
      I3 => ctrl2_tdata(6),
      I4 => ctrl2_tdata(8),
      I5 => ctrl2_tdata(10),
      O => \q_gain[13]_i_2__1_n_0\
    );
\q_gain[14]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(14),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[15]_i_2__1_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(13)
    );
\q_gain[15]_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000066A6"
    )
        port map (
      I0 => ctrl2_tdata(15),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[15]_i_2__1_n_0\,
      I3 => ctrl2_tdata(14),
      I4 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(14)
    );
\q_gain[15]_i_2__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => ctrl2_tdata(12),
      I1 => \q_gain[13]_i_2__1_n_0\,
      I2 => ctrl2_tdata(11),
      I3 => ctrl2_tdata(13),
      O => \q_gain[15]_i_2__1_n_0\
    );
\q_gain[1]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"006A"
    )
        port map (
      I0 => ctrl2_tdata(1),
      I1 => ctrl2_tdata(30),
      I2 => ctrl2_tdata(0),
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(0)
    );
\q_gain[2]_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000666A"
    )
        port map (
      I0 => ctrl2_tdata(2),
      I1 => ctrl2_tdata(30),
      I2 => ctrl2_tdata(1),
      I3 => ctrl2_tdata(0),
      I4 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(1)
    );
\q_gain[3]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000006666666A"
    )
        port map (
      I0 => ctrl2_tdata(3),
      I1 => ctrl2_tdata(30),
      I2 => ctrl2_tdata(0),
      I3 => ctrl2_tdata(1),
      I4 => ctrl2_tdata(2),
      I5 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(2)
    );
\q_gain[4]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(4),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[4]_i_2__1_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(3)
    );
\q_gain[4]_i_2__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => ctrl2_tdata(2),
      I1 => ctrl2_tdata(1),
      I2 => ctrl2_tdata(0),
      I3 => ctrl2_tdata(3),
      O => \q_gain[4]_i_2__1_n_0\
    );
\q_gain[5]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(5),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[5]_i_2__1_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(4)
    );
\q_gain[5]_i_2__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => ctrl2_tdata(3),
      I1 => ctrl2_tdata(0),
      I2 => ctrl2_tdata(1),
      I3 => ctrl2_tdata(2),
      I4 => ctrl2_tdata(4),
      O => \q_gain[5]_i_2__1_n_0\
    );
\q_gain[6]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(6),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[8]_i_2__1_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(5)
    );
\q_gain[7]_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000066A6"
    )
        port map (
      I0 => ctrl2_tdata(7),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[8]_i_2__1_n_0\,
      I3 => ctrl2_tdata(6),
      I4 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(6)
    );
\q_gain[8]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000066666A66"
    )
        port map (
      I0 => ctrl2_tdata(8),
      I1 => ctrl2_tdata(30),
      I2 => ctrl2_tdata(6),
      I3 => \q_gain[8]_i_2__1_n_0\,
      I4 => ctrl2_tdata(7),
      I5 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(7)
    );
\q_gain[8]_i_2__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => ctrl2_tdata(4),
      I1 => ctrl2_tdata(2),
      I2 => ctrl2_tdata(1),
      I3 => ctrl2_tdata(0),
      I4 => ctrl2_tdata(3),
      I5 => ctrl2_tdata(5),
      O => \q_gain[8]_i_2__1_n_0\
    );
\q_gain[9]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00A6"
    )
        port map (
      I0 => ctrl2_tdata(9),
      I1 => ctrl2_tdata(30),
      I2 => \q_gain[9]_i_2__1_n_0\,
      I3 => ctrl2_tdata(31),
      O => \dest_hsdata_ff_reg[15]\(8)
    );
\q_gain[9]_i_2__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => ctrl2_tdata(7),
      I1 => \q_gain[8]_i_2__1_n_0\,
      I2 => ctrl2_tdata(6),
      I3 => ctrl2_tdata(8),
      O => \q_gain[9]_i_2__1_n_0\
    );
\s_axis_tready_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0002"
    )
        port map (
      I0 => s_axi_ctrl_aresetn_d,
      I1 => src_rcv,
      I2 => src_send_reg_n_0,
      I3 => m_axis_tvalid(0),
      O => \s_axis_tready_i_1__1_n_0\
    );
s_axis_tready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \s_axis_tready_i_1__1_n_0\,
      Q => m_axis_tready(0),
      R => '0'
    );
\src_send_i_1__1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"0E"
    )
        port map (
      I0 => m_axis_tvalid(0),
      I1 => src_send_reg_n_0,
      I2 => src_rcv,
      O => \src_send_i_1__1_n_0\
    );
src_send_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => \src_send_i_1__1_n_0\,
      Q => src_send_reg_n_0,
      R => p_0_in
    );
xpm_cdc_handshake_inst: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__3\
     port map (
      dest_ack => '0',
      dest_clk => dfe_aclk,
      dest_out(31 downto 0) => ctrl2_tdata(31 downto 0),
      dest_req => E(0),
      src_clk => s_axi_ctrl_aclk,
      src_in(31 downto 0) => m_axis_tdata(31 downto 0),
      src_rcv => src_rcv,
      src_send => src_send_reg_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp is
  port (
    m_axis_dout_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_dout_tuser : out STD_LOGIC_VECTOR ( 7 downto 0 );
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axis_tready : out STD_LOGIC_VECTOR ( 0 to 0 );
    p_0_in : out STD_LOGIC;
    s_axi_ctrl_aclk : in STD_LOGIC;
    m_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dfe_aclk : in STD_LOGIC;
    s_axis_din_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_din_tuser : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axis_din_tlast : in STD_LOGIC;
    s_axis_din_tvalid : in STD_LOGIC;
    s_axi_ctrl_aresetn_d : in STD_LOGIC;
    m_axis_tvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    dfe_aresetn : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp : entity is "dfe_gain_ctrl_dp";
end dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp;

architecture STRUCTURE of dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp is
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal ctrl2_tvalid : STD_LOGIC;
  signal i_gain : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal i_gain_ctrl_sync_n_10 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_11 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_12 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_13 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_14 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_15 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_16 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_17 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_18 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_19 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_20 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_21 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_22 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_23 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_24 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_25 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_26 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_27 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_28 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_29 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_3 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_30 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_31 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_32 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_33 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_4 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_5 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_6 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_7 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_8 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_9 : STD_LOGIC;
  signal i_gain_stage_n_40 : STD_LOGIC;
  signal i_gain_stage_n_41 : STD_LOGIC;
  signal q_gain : STD_LOGIC_VECTOR ( 15 downto 1 );
  attribute C_ANTENNAS : integer;
  attribute C_ANTENNAS of i_gain_stage : label is 1;
  attribute C_HAS_GAIN : integer;
  attribute C_HAS_GAIN of i_gain_stage : label is 1;
  attribute C_OUTPUT_REG : integer;
  attribute C_OUTPUT_REG of i_gain_stage : label is 2;
  attribute C_PHASES : integer;
  attribute C_PHASES of i_gain_stage : label is 1;
begin
  SR(0) <= \^sr\(0);
\i_gain[15]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dfe_aresetn,
      O => \^sr\(0)
    );
i_gain_ctrl_sync: entity work.dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm
     port map (
      D(14) => i_gain_ctrl_sync_n_4,
      D(13) => i_gain_ctrl_sync_n_5,
      D(12) => i_gain_ctrl_sync_n_6,
      D(11) => i_gain_ctrl_sync_n_7,
      D(10) => i_gain_ctrl_sync_n_8,
      D(9) => i_gain_ctrl_sync_n_9,
      D(8) => i_gain_ctrl_sync_n_10,
      D(7) => i_gain_ctrl_sync_n_11,
      D(6) => i_gain_ctrl_sync_n_12,
      D(5) => i_gain_ctrl_sync_n_13,
      D(4) => i_gain_ctrl_sync_n_14,
      D(3) => i_gain_ctrl_sync_n_15,
      D(2) => i_gain_ctrl_sync_n_16,
      D(1) => i_gain_ctrl_sync_n_17,
      D(0) => i_gain_ctrl_sync_n_18,
      E(0) => ctrl2_tvalid,
      \dest_hsdata_ff_reg[0]\ => i_gain_ctrl_sync_n_3,
      \dest_hsdata_ff_reg[15]\(14) => i_gain_ctrl_sync_n_19,
      \dest_hsdata_ff_reg[15]\(13) => i_gain_ctrl_sync_n_20,
      \dest_hsdata_ff_reg[15]\(12) => i_gain_ctrl_sync_n_21,
      \dest_hsdata_ff_reg[15]\(11) => i_gain_ctrl_sync_n_22,
      \dest_hsdata_ff_reg[15]\(10) => i_gain_ctrl_sync_n_23,
      \dest_hsdata_ff_reg[15]\(9) => i_gain_ctrl_sync_n_24,
      \dest_hsdata_ff_reg[15]\(8) => i_gain_ctrl_sync_n_25,
      \dest_hsdata_ff_reg[15]\(7) => i_gain_ctrl_sync_n_26,
      \dest_hsdata_ff_reg[15]\(6) => i_gain_ctrl_sync_n_27,
      \dest_hsdata_ff_reg[15]\(5) => i_gain_ctrl_sync_n_28,
      \dest_hsdata_ff_reg[15]\(4) => i_gain_ctrl_sync_n_29,
      \dest_hsdata_ff_reg[15]\(3) => i_gain_ctrl_sync_n_30,
      \dest_hsdata_ff_reg[15]\(2) => i_gain_ctrl_sync_n_31,
      \dest_hsdata_ff_reg[15]\(1) => i_gain_ctrl_sync_n_32,
      \dest_hsdata_ff_reg[15]\(0) => i_gain_ctrl_sync_n_33,
      dfe_aclk => dfe_aclk,
      m_axis_tdata(31 downto 0) => m_axis_tdata(31 downto 0),
      m_axis_tready(0) => m_axis_tready(0),
      m_axis_tvalid(0) => m_axis_tvalid(0),
      p_0_in => p_0_in,
      s_axi_ctrl_aclk => s_axi_ctrl_aclk,
      s_axi_ctrl_aresetn_d => s_axi_ctrl_aresetn_d
    );
\i_gain_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_3,
      Q => i_gain(0),
      R => \^sr\(0)
    );
\i_gain_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_9,
      Q => i_gain(10),
      R => \^sr\(0)
    );
\i_gain_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_8,
      Q => i_gain(11),
      R => \^sr\(0)
    );
\i_gain_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_7,
      Q => i_gain(12),
      R => \^sr\(0)
    );
\i_gain_reg[13]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_6,
      Q => i_gain(13),
      S => \^sr\(0)
    );
\i_gain_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_5,
      Q => i_gain(14),
      R => \^sr\(0)
    );
\i_gain_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_4,
      Q => i_gain(15),
      R => \^sr\(0)
    );
\i_gain_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_18,
      Q => i_gain(1),
      R => \^sr\(0)
    );
\i_gain_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_17,
      Q => i_gain(2),
      R => \^sr\(0)
    );
\i_gain_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_16,
      Q => i_gain(3),
      R => \^sr\(0)
    );
\i_gain_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_15,
      Q => i_gain(4),
      R => \^sr\(0)
    );
\i_gain_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_14,
      Q => i_gain(5),
      R => \^sr\(0)
    );
\i_gain_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_13,
      Q => i_gain(6),
      R => \^sr\(0)
    );
\i_gain_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_12,
      Q => i_gain(7),
      R => \^sr\(0)
    );
\i_gain_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_11,
      Q => i_gain(8),
      R => \^sr\(0)
    );
\i_gain_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_10,
      Q => i_gain(9),
      R => \^sr\(0)
    );
i_gain_stage: entity work.dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap
     port map (
      aclk => dfe_aclk,
      i_gain(15 downto 0) => i_gain(15 downto 0),
      m_axis_dout_tdata(31 downto 0) => m_axis_dout_tdata(31 downto 0),
      m_axis_dout_tlast => i_gain_stage_n_40,
      m_axis_dout_tuser(7 downto 0) => m_axis_dout_tuser(7 downto 0),
      m_axis_dout_tvalid => i_gain_stage_n_41,
      q_gain(15 downto 1) => q_gain(15 downto 1),
      q_gain(0) => i_gain(0),
      s_axis_din_tdata(31 downto 0) => s_axis_din_tdata(31 downto 0),
      s_axis_din_tlast => s_axis_din_tlast,
      s_axis_din_tuser(7 downto 0) => s_axis_din_tuser(7 downto 0),
      s_axis_din_tvalid => s_axis_din_tvalid
    );
\q_gain_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_24,
      Q => q_gain(10),
      R => \^sr\(0)
    );
\q_gain_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_23,
      Q => q_gain(11),
      R => \^sr\(0)
    );
\q_gain_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_22,
      Q => q_gain(12),
      R => \^sr\(0)
    );
\q_gain_reg[13]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_21,
      Q => q_gain(13),
      S => \^sr\(0)
    );
\q_gain_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_20,
      Q => q_gain(14),
      R => \^sr\(0)
    );
\q_gain_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_19,
      Q => q_gain(15),
      R => \^sr\(0)
    );
\q_gain_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_33,
      Q => q_gain(1),
      R => \^sr\(0)
    );
\q_gain_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_32,
      Q => q_gain(2),
      R => \^sr\(0)
    );
\q_gain_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_31,
      Q => q_gain(3),
      R => \^sr\(0)
    );
\q_gain_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_30,
      Q => q_gain(4),
      R => \^sr\(0)
    );
\q_gain_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_29,
      Q => q_gain(5),
      R => \^sr\(0)
    );
\q_gain_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_28,
      Q => q_gain(6),
      R => \^sr\(0)
    );
\q_gain_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_27,
      Q => q_gain(7),
      R => \^sr\(0)
    );
\q_gain_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_26,
      Q => q_gain(8),
      R => \^sr\(0)
    );
\q_gain_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_25,
      Q => q_gain(9),
      R => \^sr\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__1\ is
  port (
    m_axis_dout_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_dout_tuser : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axis_dout_tlast : out STD_LOGIC;
    m_axis_dout_tvalid : out STD_LOGIC;
    m_axis_tready : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_ctrl_aclk : in STD_LOGIC;
    m_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dfe_aclk : in STD_LOGIC;
    s_axis_din_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_din_tuser : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axis_din_tlast : in STD_LOGIC;
    s_axis_din_tvalid : in STD_LOGIC;
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    p_0_in : in STD_LOGIC;
    s_axi_ctrl_aresetn_d : in STD_LOGIC;
    m_axis_tvalid : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__1\ : entity is "dfe_gain_ctrl_dp";
end \dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__1\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__1\ is
  signal ctrl2_tvalid : STD_LOGIC;
  signal i_gain : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal i_gain_ctrl_sync_n_18 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_19 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_20 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_21 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_22 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_23 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_24 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_25 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_26 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_27 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_28 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_29 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_30 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_31 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_32 : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal q_gain : STD_LOGIC_VECTOR ( 15 downto 1 );
  attribute C_ANTENNAS : integer;
  attribute C_ANTENNAS of i_gain_stage : label is 1;
  attribute C_HAS_GAIN : integer;
  attribute C_HAS_GAIN of i_gain_stage : label is 1;
  attribute C_OUTPUT_REG : integer;
  attribute C_OUTPUT_REG of i_gain_stage : label is 2;
  attribute C_PHASES : integer;
  attribute C_PHASES of i_gain_stage : label is 1;
begin
i_gain_ctrl_sync: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__1\
     port map (
      D(14) => i_gain_ctrl_sync_n_18,
      D(13) => i_gain_ctrl_sync_n_19,
      D(12) => i_gain_ctrl_sync_n_20,
      D(11) => i_gain_ctrl_sync_n_21,
      D(10) => i_gain_ctrl_sync_n_22,
      D(9) => i_gain_ctrl_sync_n_23,
      D(8) => i_gain_ctrl_sync_n_24,
      D(7) => i_gain_ctrl_sync_n_25,
      D(6) => i_gain_ctrl_sync_n_26,
      D(5) => i_gain_ctrl_sync_n_27,
      D(4) => i_gain_ctrl_sync_n_28,
      D(3) => i_gain_ctrl_sync_n_29,
      D(2) => i_gain_ctrl_sync_n_30,
      D(1) => i_gain_ctrl_sync_n_31,
      D(0) => i_gain_ctrl_sync_n_32,
      E(0) => ctrl2_tvalid,
      dfe_aclk => dfe_aclk,
      m_axis_tdata(31 downto 0) => m_axis_tdata(31 downto 0),
      m_axis_tready(0) => m_axis_tready(0),
      m_axis_tvalid(0) => m_axis_tvalid(0),
      p_0_in => p_0_in,
      p_1_in(15 downto 0) => p_1_in(15 downto 0),
      s_axi_ctrl_aclk => s_axi_ctrl_aclk,
      s_axi_ctrl_aresetn_d => s_axi_ctrl_aresetn_d
    );
\i_gain_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => p_1_in(0),
      Q => i_gain(0),
      R => SR(0)
    );
\i_gain_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => p_1_in(10),
      Q => i_gain(10),
      R => SR(0)
    );
\i_gain_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => p_1_in(11),
      Q => i_gain(11),
      R => SR(0)
    );
\i_gain_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => p_1_in(12),
      Q => i_gain(12),
      R => SR(0)
    );
\i_gain_reg[13]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => p_1_in(13),
      Q => i_gain(13),
      S => SR(0)
    );
\i_gain_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => p_1_in(14),
      Q => i_gain(14),
      R => SR(0)
    );
\i_gain_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => p_1_in(15),
      Q => i_gain(15),
      R => SR(0)
    );
\i_gain_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => p_1_in(1),
      Q => i_gain(1),
      R => SR(0)
    );
\i_gain_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => p_1_in(2),
      Q => i_gain(2),
      R => SR(0)
    );
\i_gain_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => p_1_in(3),
      Q => i_gain(3),
      R => SR(0)
    );
\i_gain_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => p_1_in(4),
      Q => i_gain(4),
      R => SR(0)
    );
\i_gain_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => p_1_in(5),
      Q => i_gain(5),
      R => SR(0)
    );
\i_gain_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => p_1_in(6),
      Q => i_gain(6),
      R => SR(0)
    );
\i_gain_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => p_1_in(7),
      Q => i_gain(7),
      R => SR(0)
    );
\i_gain_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => p_1_in(8),
      Q => i_gain(8),
      R => SR(0)
    );
\i_gain_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => p_1_in(9),
      Q => i_gain(9),
      R => SR(0)
    );
i_gain_stage: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__4\
     port map (
      aclk => dfe_aclk,
      i_gain(15 downto 0) => i_gain(15 downto 0),
      m_axis_dout_tdata(31 downto 0) => m_axis_dout_tdata(31 downto 0),
      m_axis_dout_tlast => m_axis_dout_tlast,
      m_axis_dout_tuser(7 downto 0) => m_axis_dout_tuser(7 downto 0),
      m_axis_dout_tvalid => m_axis_dout_tvalid,
      q_gain(15 downto 1) => q_gain(15 downto 1),
      q_gain(0) => i_gain(0),
      s_axis_din_tdata(31 downto 0) => s_axis_din_tdata(31 downto 0),
      s_axis_din_tlast => s_axis_din_tlast,
      s_axis_din_tuser(7 downto 0) => s_axis_din_tuser(7 downto 0),
      s_axis_din_tvalid => s_axis_din_tvalid
    );
\q_gain_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_23,
      Q => q_gain(10),
      R => SR(0)
    );
\q_gain_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_22,
      Q => q_gain(11),
      R => SR(0)
    );
\q_gain_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_21,
      Q => q_gain(12),
      R => SR(0)
    );
\q_gain_reg[13]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_20,
      Q => q_gain(13),
      S => SR(0)
    );
\q_gain_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_19,
      Q => q_gain(14),
      R => SR(0)
    );
\q_gain_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_18,
      Q => q_gain(15),
      R => SR(0)
    );
\q_gain_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_32,
      Q => q_gain(1),
      R => SR(0)
    );
\q_gain_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_31,
      Q => q_gain(2),
      R => SR(0)
    );
\q_gain_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_30,
      Q => q_gain(3),
      R => SR(0)
    );
\q_gain_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_29,
      Q => q_gain(4),
      R => SR(0)
    );
\q_gain_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_28,
      Q => q_gain(5),
      R => SR(0)
    );
\q_gain_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_27,
      Q => q_gain(6),
      R => SR(0)
    );
\q_gain_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_26,
      Q => q_gain(7),
      R => SR(0)
    );
\q_gain_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_25,
      Q => q_gain(8),
      R => SR(0)
    );
\q_gain_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_24,
      Q => q_gain(9),
      R => SR(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__2\ is
  port (
    m_axis_dout_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_dout_tuser : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axis_tready : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_ctrl_aclk : in STD_LOGIC;
    m_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dfe_aclk : in STD_LOGIC;
    s_axis_din_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_din_tuser : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axis_din_tlast : in STD_LOGIC;
    s_axis_din_tvalid : in STD_LOGIC;
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    p_0_in : in STD_LOGIC;
    s_axi_ctrl_aresetn_d : in STD_LOGIC;
    m_axis_tvalid : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__2\ : entity is "dfe_gain_ctrl_dp";
end \dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__2\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__2\ is
  signal ctrl2_tvalid : STD_LOGIC;
  signal i_gain : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal i_gain_ctrl_sync_n_10 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_11 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_12 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_13 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_14 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_15 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_16 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_17 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_18 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_19 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_2 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_20 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_21 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_22 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_23 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_24 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_25 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_26 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_27 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_28 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_29 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_3 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_30 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_31 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_32 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_4 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_5 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_6 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_7 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_8 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_9 : STD_LOGIC;
  signal i_gain_stage_n_40 : STD_LOGIC;
  signal i_gain_stage_n_41 : STD_LOGIC;
  signal q_gain : STD_LOGIC_VECTOR ( 15 downto 1 );
  attribute C_ANTENNAS : integer;
  attribute C_ANTENNAS of i_gain_stage : label is 1;
  attribute C_HAS_GAIN : integer;
  attribute C_HAS_GAIN of i_gain_stage : label is 1;
  attribute C_OUTPUT_REG : integer;
  attribute C_OUTPUT_REG of i_gain_stage : label is 2;
  attribute C_PHASES : integer;
  attribute C_PHASES of i_gain_stage : label is 1;
begin
i_gain_ctrl_sync: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__2\
     port map (
      D(14) => i_gain_ctrl_sync_n_3,
      D(13) => i_gain_ctrl_sync_n_4,
      D(12) => i_gain_ctrl_sync_n_5,
      D(11) => i_gain_ctrl_sync_n_6,
      D(10) => i_gain_ctrl_sync_n_7,
      D(9) => i_gain_ctrl_sync_n_8,
      D(8) => i_gain_ctrl_sync_n_9,
      D(7) => i_gain_ctrl_sync_n_10,
      D(6) => i_gain_ctrl_sync_n_11,
      D(5) => i_gain_ctrl_sync_n_12,
      D(4) => i_gain_ctrl_sync_n_13,
      D(3) => i_gain_ctrl_sync_n_14,
      D(2) => i_gain_ctrl_sync_n_15,
      D(1) => i_gain_ctrl_sync_n_16,
      D(0) => i_gain_ctrl_sync_n_17,
      E(0) => ctrl2_tvalid,
      \dest_hsdata_ff_reg[0]\ => i_gain_ctrl_sync_n_2,
      \dest_hsdata_ff_reg[15]\(14) => i_gain_ctrl_sync_n_18,
      \dest_hsdata_ff_reg[15]\(13) => i_gain_ctrl_sync_n_19,
      \dest_hsdata_ff_reg[15]\(12) => i_gain_ctrl_sync_n_20,
      \dest_hsdata_ff_reg[15]\(11) => i_gain_ctrl_sync_n_21,
      \dest_hsdata_ff_reg[15]\(10) => i_gain_ctrl_sync_n_22,
      \dest_hsdata_ff_reg[15]\(9) => i_gain_ctrl_sync_n_23,
      \dest_hsdata_ff_reg[15]\(8) => i_gain_ctrl_sync_n_24,
      \dest_hsdata_ff_reg[15]\(7) => i_gain_ctrl_sync_n_25,
      \dest_hsdata_ff_reg[15]\(6) => i_gain_ctrl_sync_n_26,
      \dest_hsdata_ff_reg[15]\(5) => i_gain_ctrl_sync_n_27,
      \dest_hsdata_ff_reg[15]\(4) => i_gain_ctrl_sync_n_28,
      \dest_hsdata_ff_reg[15]\(3) => i_gain_ctrl_sync_n_29,
      \dest_hsdata_ff_reg[15]\(2) => i_gain_ctrl_sync_n_30,
      \dest_hsdata_ff_reg[15]\(1) => i_gain_ctrl_sync_n_31,
      \dest_hsdata_ff_reg[15]\(0) => i_gain_ctrl_sync_n_32,
      dfe_aclk => dfe_aclk,
      m_axis_tdata(31 downto 0) => m_axis_tdata(31 downto 0),
      m_axis_tready(0) => m_axis_tready(0),
      m_axis_tvalid(0) => m_axis_tvalid(0),
      p_0_in => p_0_in,
      s_axi_ctrl_aclk => s_axi_ctrl_aclk,
      s_axi_ctrl_aresetn_d => s_axi_ctrl_aresetn_d
    );
\i_gain_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_2,
      Q => i_gain(0),
      R => SR(0)
    );
\i_gain_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_8,
      Q => i_gain(10),
      R => SR(0)
    );
\i_gain_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_7,
      Q => i_gain(11),
      R => SR(0)
    );
\i_gain_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_6,
      Q => i_gain(12),
      R => SR(0)
    );
\i_gain_reg[13]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_5,
      Q => i_gain(13),
      S => SR(0)
    );
\i_gain_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_4,
      Q => i_gain(14),
      R => SR(0)
    );
\i_gain_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_3,
      Q => i_gain(15),
      R => SR(0)
    );
\i_gain_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_17,
      Q => i_gain(1),
      R => SR(0)
    );
\i_gain_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_16,
      Q => i_gain(2),
      R => SR(0)
    );
\i_gain_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_15,
      Q => i_gain(3),
      R => SR(0)
    );
\i_gain_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_14,
      Q => i_gain(4),
      R => SR(0)
    );
\i_gain_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_13,
      Q => i_gain(5),
      R => SR(0)
    );
\i_gain_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_12,
      Q => i_gain(6),
      R => SR(0)
    );
\i_gain_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_11,
      Q => i_gain(7),
      R => SR(0)
    );
\i_gain_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_10,
      Q => i_gain(8),
      R => SR(0)
    );
\i_gain_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_9,
      Q => i_gain(9),
      R => SR(0)
    );
i_gain_stage: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__5\
     port map (
      aclk => dfe_aclk,
      i_gain(15 downto 0) => i_gain(15 downto 0),
      m_axis_dout_tdata(31 downto 0) => m_axis_dout_tdata(31 downto 0),
      m_axis_dout_tlast => i_gain_stage_n_40,
      m_axis_dout_tuser(7 downto 0) => m_axis_dout_tuser(7 downto 0),
      m_axis_dout_tvalid => i_gain_stage_n_41,
      q_gain(15 downto 1) => q_gain(15 downto 1),
      q_gain(0) => i_gain(0),
      s_axis_din_tdata(31 downto 0) => s_axis_din_tdata(31 downto 0),
      s_axis_din_tlast => s_axis_din_tlast,
      s_axis_din_tuser(7 downto 0) => s_axis_din_tuser(7 downto 0),
      s_axis_din_tvalid => s_axis_din_tvalid
    );
\q_gain_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_23,
      Q => q_gain(10),
      R => SR(0)
    );
\q_gain_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_22,
      Q => q_gain(11),
      R => SR(0)
    );
\q_gain_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_21,
      Q => q_gain(12),
      R => SR(0)
    );
\q_gain_reg[13]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_20,
      Q => q_gain(13),
      S => SR(0)
    );
\q_gain_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_19,
      Q => q_gain(14),
      R => SR(0)
    );
\q_gain_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_18,
      Q => q_gain(15),
      R => SR(0)
    );
\q_gain_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_32,
      Q => q_gain(1),
      R => SR(0)
    );
\q_gain_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_31,
      Q => q_gain(2),
      R => SR(0)
    );
\q_gain_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_30,
      Q => q_gain(3),
      R => SR(0)
    );
\q_gain_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_29,
      Q => q_gain(4),
      R => SR(0)
    );
\q_gain_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_28,
      Q => q_gain(5),
      R => SR(0)
    );
\q_gain_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_27,
      Q => q_gain(6),
      R => SR(0)
    );
\q_gain_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_26,
      Q => q_gain(7),
      R => SR(0)
    );
\q_gain_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_25,
      Q => q_gain(8),
      R => SR(0)
    );
\q_gain_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_24,
      Q => q_gain(9),
      R => SR(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__3\ is
  port (
    m_axis_dout_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_dout_tuser : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axis_tready : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_ctrl_aclk : in STD_LOGIC;
    m_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dfe_aclk : in STD_LOGIC;
    s_axis_din_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_din_tuser : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axis_din_tlast : in STD_LOGIC;
    s_axis_din_tvalid : in STD_LOGIC;
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    p_0_in : in STD_LOGIC;
    s_axi_ctrl_aresetn_d : in STD_LOGIC;
    m_axis_tvalid : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__3\ : entity is "dfe_gain_ctrl_dp";
end \dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__3\;

architecture STRUCTURE of \dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__3\ is
  signal ctrl2_tvalid : STD_LOGIC;
  signal i_gain : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal i_gain_ctrl_sync_n_10 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_11 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_12 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_13 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_14 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_15 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_16 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_17 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_18 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_19 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_2 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_20 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_21 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_22 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_23 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_24 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_25 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_26 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_27 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_28 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_29 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_3 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_30 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_31 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_32 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_4 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_5 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_6 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_7 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_8 : STD_LOGIC;
  signal i_gain_ctrl_sync_n_9 : STD_LOGIC;
  signal i_gain_stage_n_40 : STD_LOGIC;
  signal i_gain_stage_n_41 : STD_LOGIC;
  signal q_gain : STD_LOGIC_VECTOR ( 15 downto 1 );
  attribute C_ANTENNAS : integer;
  attribute C_ANTENNAS of i_gain_stage : label is 1;
  attribute C_HAS_GAIN : integer;
  attribute C_HAS_GAIN of i_gain_stage : label is 1;
  attribute C_OUTPUT_REG : integer;
  attribute C_OUTPUT_REG of i_gain_stage : label is 2;
  attribute C_PHASES : integer;
  attribute C_PHASES of i_gain_stage : label is 1;
begin
i_gain_ctrl_sync: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__3\
     port map (
      D(14) => i_gain_ctrl_sync_n_3,
      D(13) => i_gain_ctrl_sync_n_4,
      D(12) => i_gain_ctrl_sync_n_5,
      D(11) => i_gain_ctrl_sync_n_6,
      D(10) => i_gain_ctrl_sync_n_7,
      D(9) => i_gain_ctrl_sync_n_8,
      D(8) => i_gain_ctrl_sync_n_9,
      D(7) => i_gain_ctrl_sync_n_10,
      D(6) => i_gain_ctrl_sync_n_11,
      D(5) => i_gain_ctrl_sync_n_12,
      D(4) => i_gain_ctrl_sync_n_13,
      D(3) => i_gain_ctrl_sync_n_14,
      D(2) => i_gain_ctrl_sync_n_15,
      D(1) => i_gain_ctrl_sync_n_16,
      D(0) => i_gain_ctrl_sync_n_17,
      E(0) => ctrl2_tvalid,
      \dest_hsdata_ff_reg[0]\ => i_gain_ctrl_sync_n_2,
      \dest_hsdata_ff_reg[15]\(14) => i_gain_ctrl_sync_n_18,
      \dest_hsdata_ff_reg[15]\(13) => i_gain_ctrl_sync_n_19,
      \dest_hsdata_ff_reg[15]\(12) => i_gain_ctrl_sync_n_20,
      \dest_hsdata_ff_reg[15]\(11) => i_gain_ctrl_sync_n_21,
      \dest_hsdata_ff_reg[15]\(10) => i_gain_ctrl_sync_n_22,
      \dest_hsdata_ff_reg[15]\(9) => i_gain_ctrl_sync_n_23,
      \dest_hsdata_ff_reg[15]\(8) => i_gain_ctrl_sync_n_24,
      \dest_hsdata_ff_reg[15]\(7) => i_gain_ctrl_sync_n_25,
      \dest_hsdata_ff_reg[15]\(6) => i_gain_ctrl_sync_n_26,
      \dest_hsdata_ff_reg[15]\(5) => i_gain_ctrl_sync_n_27,
      \dest_hsdata_ff_reg[15]\(4) => i_gain_ctrl_sync_n_28,
      \dest_hsdata_ff_reg[15]\(3) => i_gain_ctrl_sync_n_29,
      \dest_hsdata_ff_reg[15]\(2) => i_gain_ctrl_sync_n_30,
      \dest_hsdata_ff_reg[15]\(1) => i_gain_ctrl_sync_n_31,
      \dest_hsdata_ff_reg[15]\(0) => i_gain_ctrl_sync_n_32,
      dfe_aclk => dfe_aclk,
      m_axis_tdata(31 downto 0) => m_axis_tdata(31 downto 0),
      m_axis_tready(0) => m_axis_tready(0),
      m_axis_tvalid(0) => m_axis_tvalid(0),
      p_0_in => p_0_in,
      s_axi_ctrl_aclk => s_axi_ctrl_aclk,
      s_axi_ctrl_aresetn_d => s_axi_ctrl_aresetn_d
    );
\i_gain_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_2,
      Q => i_gain(0),
      R => SR(0)
    );
\i_gain_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_8,
      Q => i_gain(10),
      R => SR(0)
    );
\i_gain_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_7,
      Q => i_gain(11),
      R => SR(0)
    );
\i_gain_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_6,
      Q => i_gain(12),
      R => SR(0)
    );
\i_gain_reg[13]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_5,
      Q => i_gain(13),
      S => SR(0)
    );
\i_gain_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_4,
      Q => i_gain(14),
      R => SR(0)
    );
\i_gain_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_3,
      Q => i_gain(15),
      R => SR(0)
    );
\i_gain_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_17,
      Q => i_gain(1),
      R => SR(0)
    );
\i_gain_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_16,
      Q => i_gain(2),
      R => SR(0)
    );
\i_gain_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_15,
      Q => i_gain(3),
      R => SR(0)
    );
\i_gain_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_14,
      Q => i_gain(4),
      R => SR(0)
    );
\i_gain_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_13,
      Q => i_gain(5),
      R => SR(0)
    );
\i_gain_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_12,
      Q => i_gain(6),
      R => SR(0)
    );
\i_gain_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_11,
      Q => i_gain(7),
      R => SR(0)
    );
\i_gain_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_10,
      Q => i_gain(8),
      R => SR(0)
    );
\i_gain_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_9,
      Q => i_gain(9),
      R => SR(0)
    );
i_gain_stage: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__6\
     port map (
      aclk => dfe_aclk,
      i_gain(15 downto 0) => i_gain(15 downto 0),
      m_axis_dout_tdata(31 downto 0) => m_axis_dout_tdata(31 downto 0),
      m_axis_dout_tlast => i_gain_stage_n_40,
      m_axis_dout_tuser(7 downto 0) => m_axis_dout_tuser(7 downto 0),
      m_axis_dout_tvalid => i_gain_stage_n_41,
      q_gain(15 downto 1) => q_gain(15 downto 1),
      q_gain(0) => i_gain(0),
      s_axis_din_tdata(31 downto 0) => s_axis_din_tdata(31 downto 0),
      s_axis_din_tlast => s_axis_din_tlast,
      s_axis_din_tuser(7 downto 0) => s_axis_din_tuser(7 downto 0),
      s_axis_din_tvalid => s_axis_din_tvalid
    );
\q_gain_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_23,
      Q => q_gain(10),
      R => SR(0)
    );
\q_gain_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_22,
      Q => q_gain(11),
      R => SR(0)
    );
\q_gain_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_21,
      Q => q_gain(12),
      R => SR(0)
    );
\q_gain_reg[13]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_20,
      Q => q_gain(13),
      S => SR(0)
    );
\q_gain_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_19,
      Q => q_gain(14),
      R => SR(0)
    );
\q_gain_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_18,
      Q => q_gain(15),
      R => SR(0)
    );
\q_gain_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_32,
      Q => q_gain(1),
      R => SR(0)
    );
\q_gain_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_31,
      Q => q_gain(2),
      R => SR(0)
    );
\q_gain_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_30,
      Q => q_gain(3),
      R => SR(0)
    );
\q_gain_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_29,
      Q => q_gain(4),
      R => SR(0)
    );
\q_gain_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_28,
      Q => q_gain(5),
      R => SR(0)
    );
\q_gain_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_27,
      Q => q_gain(6),
      R => SR(0)
    );
\q_gain_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_26,
      Q => q_gain(7),
      R => SR(0)
    );
\q_gain_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_25,
      Q => q_gain(8),
      R => SR(0)
    );
\q_gain_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => dfe_aclk,
      CE => ctrl2_tvalid,
      D => i_gain_ctrl_sync_n_24,
      Q => q_gain(9),
      R => SR(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl is
  port (
    s_axi_ctrl_awready : out STD_LOGIC;
    s_axi_ctrl_wready : out STD_LOGIC;
    s_axi_ctrl_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_ctrl_bvalid : out STD_LOGIC;
    s_axi_ctrl_arready : out STD_LOGIC;
    s_axi_ctrl_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_ctrl_rvalid : out STD_LOGIC;
    s_axi_ctrl_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axis_dout_tdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    m_axis_dout_tuser : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_dout_tlast : out STD_LOGIC;
    m_axis_dout_tvalid : out STD_LOGIC;
    s_axi_ctrl_aclk : in STD_LOGIC;
    s_axi_ctrl_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_ctrl_awvalid : in STD_LOGIC;
    s_axi_ctrl_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_ctrl_wvalid : in STD_LOGIC;
    s_axi_ctrl_bready : in STD_LOGIC;
    s_axi_ctrl_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_ctrl_arvalid : in STD_LOGIC;
    s_axi_ctrl_rready : in STD_LOGIC;
    dfe_aclk : in STD_LOGIC;
    s_axis_din_tdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    s_axis_din_tuser : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_din_tlast : in STD_LOGIC;
    s_axis_din_tvalid : in STD_LOGIC;
    s_axi_ctrl_aresetn : in STD_LOGIC;
    dfe_aresetn : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl : entity is "dfe_gain_ctrl";
end dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl;

architecture STRUCTURE of dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl is
  signal ctrl_tready_0 : STD_LOGIC;
  signal ctrl_tready_1 : STD_LOGIC;
  signal ctrl_tready_2 : STD_LOGIC;
  signal ctrl_tready_3 : STD_LOGIC;
  signal \g_ant[3].i_dfe_gain_ctrl_dp_n_40\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal s_axi_ctrl_aresetn_d : STD_LOGIC;
  signal wr_reg_tdata : STD_LOGIC_VECTOR ( 127 downto 0 );
  signal wr_reg_tvalid : STD_LOGIC_VECTOR ( 3 downto 0 );
begin
\g_ant[0].i_dfe_gain_ctrl_dp\: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__1\
     port map (
      SR(0) => \g_ant[3].i_dfe_gain_ctrl_dp_n_40\,
      dfe_aclk => dfe_aclk,
      m_axis_dout_tdata(31 downto 0) => m_axis_dout_tdata(31 downto 0),
      m_axis_dout_tlast => m_axis_dout_tlast,
      m_axis_dout_tuser(7 downto 0) => m_axis_dout_tuser(7 downto 0),
      m_axis_dout_tvalid => m_axis_dout_tvalid,
      m_axis_tdata(31 downto 0) => wr_reg_tdata(31 downto 0),
      m_axis_tready(0) => ctrl_tready_0,
      m_axis_tvalid(0) => wr_reg_tvalid(0),
      p_0_in => p_0_in,
      s_axi_ctrl_aclk => s_axi_ctrl_aclk,
      s_axi_ctrl_aresetn_d => s_axi_ctrl_aresetn_d,
      s_axis_din_tdata(31 downto 0) => s_axis_din_tdata(31 downto 0),
      s_axis_din_tlast => s_axis_din_tlast,
      s_axis_din_tuser(7 downto 0) => s_axis_din_tuser(7 downto 0),
      s_axis_din_tvalid => s_axis_din_tvalid
    );
\g_ant[1].i_dfe_gain_ctrl_dp\: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__2\
     port map (
      SR(0) => \g_ant[3].i_dfe_gain_ctrl_dp_n_40\,
      dfe_aclk => dfe_aclk,
      m_axis_dout_tdata(31 downto 0) => m_axis_dout_tdata(63 downto 32),
      m_axis_dout_tuser(7 downto 0) => m_axis_dout_tuser(15 downto 8),
      m_axis_tdata(31 downto 0) => wr_reg_tdata(63 downto 32),
      m_axis_tready(0) => ctrl_tready_1,
      m_axis_tvalid(0) => wr_reg_tvalid(1),
      p_0_in => p_0_in,
      s_axi_ctrl_aclk => s_axi_ctrl_aclk,
      s_axi_ctrl_aresetn_d => s_axi_ctrl_aresetn_d,
      s_axis_din_tdata(31 downto 0) => s_axis_din_tdata(63 downto 32),
      s_axis_din_tlast => s_axis_din_tlast,
      s_axis_din_tuser(7 downto 0) => s_axis_din_tuser(15 downto 8),
      s_axis_din_tvalid => s_axis_din_tvalid
    );
\g_ant[2].i_dfe_gain_ctrl_dp\: entity work.\dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__3\
     port map (
      SR(0) => \g_ant[3].i_dfe_gain_ctrl_dp_n_40\,
      dfe_aclk => dfe_aclk,
      m_axis_dout_tdata(31 downto 0) => m_axis_dout_tdata(95 downto 64),
      m_axis_dout_tuser(7 downto 0) => m_axis_dout_tuser(23 downto 16),
      m_axis_tdata(31 downto 0) => wr_reg_tdata(95 downto 64),
      m_axis_tready(0) => ctrl_tready_2,
      m_axis_tvalid(0) => wr_reg_tvalid(2),
      p_0_in => p_0_in,
      s_axi_ctrl_aclk => s_axi_ctrl_aclk,
      s_axi_ctrl_aresetn_d => s_axi_ctrl_aresetn_d,
      s_axis_din_tdata(31 downto 0) => s_axis_din_tdata(95 downto 64),
      s_axis_din_tlast => s_axis_din_tlast,
      s_axis_din_tuser(7 downto 0) => s_axis_din_tuser(23 downto 16),
      s_axis_din_tvalid => s_axis_din_tvalid
    );
\g_ant[3].i_dfe_gain_ctrl_dp\: entity work.dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp
     port map (
      SR(0) => \g_ant[3].i_dfe_gain_ctrl_dp_n_40\,
      dfe_aclk => dfe_aclk,
      dfe_aresetn => dfe_aresetn,
      m_axis_dout_tdata(31 downto 0) => m_axis_dout_tdata(127 downto 96),
      m_axis_dout_tuser(7 downto 0) => m_axis_dout_tuser(31 downto 24),
      m_axis_tdata(31 downto 0) => wr_reg_tdata(127 downto 96),
      m_axis_tready(0) => ctrl_tready_3,
      m_axis_tvalid(0) => wr_reg_tvalid(3),
      p_0_in => p_0_in,
      s_axi_ctrl_aclk => s_axi_ctrl_aclk,
      s_axi_ctrl_aresetn_d => s_axi_ctrl_aresetn_d,
      s_axis_din_tdata(31 downto 0) => s_axis_din_tdata(127 downto 96),
      s_axis_din_tlast => s_axis_din_tlast,
      s_axis_din_tuser(7 downto 0) => s_axis_din_tuser(31 downto 24),
      s_axis_din_tvalid => s_axis_din_tvalid
    );
i_dfe_ctrl_reg: entity work.dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg
     port map (
      m_axis_tdata(127 downto 0) => wr_reg_tdata(127 downto 0),
      m_axis_tready(3) => ctrl_tready_3,
      m_axis_tready(2) => ctrl_tready_2,
      m_axis_tready(1) => ctrl_tready_1,
      m_axis_tready(0) => ctrl_tready_0,
      m_axis_tvalid(3 downto 0) => wr_reg_tvalid(3 downto 0),
      s_axi_ctrl_aclk => s_axi_ctrl_aclk,
      s_axi_ctrl_araddr(31 downto 0) => s_axi_ctrl_araddr(31 downto 0),
      s_axi_ctrl_aresetn_d => s_axi_ctrl_aresetn_d,
      s_axi_ctrl_arready => s_axi_ctrl_arready,
      s_axi_ctrl_arvalid => s_axi_ctrl_arvalid,
      s_axi_ctrl_awaddr(31 downto 0) => s_axi_ctrl_awaddr(31 downto 0),
      s_axi_ctrl_awready => s_axi_ctrl_awready,
      s_axi_ctrl_awvalid => s_axi_ctrl_awvalid,
      s_axi_ctrl_bready => s_axi_ctrl_bready,
      s_axi_ctrl_bresp(1 downto 0) => s_axi_ctrl_bresp(1 downto 0),
      s_axi_ctrl_bvalid => s_axi_ctrl_bvalid,
      s_axi_ctrl_rdata(31 downto 0) => s_axi_ctrl_rdata(31 downto 0),
      s_axi_ctrl_rready => s_axi_ctrl_rready,
      s_axi_ctrl_rresp(1 downto 0) => s_axi_ctrl_rresp(1 downto 0),
      s_axi_ctrl_rvalid => s_axi_ctrl_rvalid,
      s_axi_ctrl_wdata(31 downto 0) => s_axi_ctrl_wdata(31 downto 0),
      s_axi_ctrl_wready => s_axi_ctrl_wready,
      s_axi_ctrl_wvalid => s_axi_ctrl_wvalid
    );
s_axi_ctrl_aresetn_d_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_ctrl_aclk,
      CE => '1',
      D => s_axi_ctrl_aresetn,
      Q => s_axi_ctrl_aresetn_d,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity dpd_jesd_dfe_gain_ctrl_0_0 is
  port (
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
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of dpd_jesd_dfe_gain_ctrl_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of dpd_jesd_dfe_gain_ctrl_0_0 : entity is "dpd_jesd_dfe_gain_ctrl_0_0,dfe_gain_ctrl,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of dpd_jesd_dfe_gain_ctrl_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of dpd_jesd_dfe_gain_ctrl_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of dpd_jesd_dfe_gain_ctrl_0_0 : entity is "dfe_gain_ctrl,Vivado 2019.2";
end dpd_jesd_dfe_gain_ctrl_0_0;

architecture STRUCTURE of dpd_jesd_dfe_gain_ctrl_0_0 is
  signal \<const1>\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of dfe_aclk : signal is "xilinx.com:signal:clock:1.0 dfe_aclk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of dfe_aclk : signal is "ASSOCIATED_BUSIF s_axis_din:m_axis_dout";
  attribute X_INTERFACE_INFO of dfe_aresetn : signal is "xilinx.com:signal:reset:1.0 dfe_aresetn RST";
  attribute X_INTERFACE_PARAMETER of dfe_aresetn : signal is "XIL_INTERFACENAME dfe_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_dout_tlast : signal is "xilinx.com:interface:axis:1.0 m_axis_dout TLAST";
  attribute X_INTERFACE_INFO of m_axis_dout_tready : signal is "xilinx.com:interface:axis:1.0 m_axis_dout TREADY";
  attribute X_INTERFACE_PARAMETER of m_axis_dout_tready : signal is "XIL_INTERFACENAME m_axis_dout, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 32, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 491520000, PHASE 0.0, CLK_DOMAIN dpd_jesd_clk_wiz_1_0_clk_122M, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_dout_tvalid : signal is "xilinx.com:interface:axis:1.0 m_axis_dout TVALID";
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
  attribute X_INTERFACE_INFO of s_axis_din_tlast : signal is "xilinx.com:interface:axis:1.0 s_axis_din TLAST";
  attribute X_INTERFACE_INFO of s_axis_din_tready : signal is "xilinx.com:interface:axis:1.0 s_axis_din TREADY";
  attribute X_INTERFACE_PARAMETER of s_axis_din_tready : signal is "XIL_INTERFACENAME s_axis_din, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 32, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 491520000, PHASE 0.0, CLK_DOMAIN dpd_jesd_clk_wiz_1_0_clk_122M, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axis_din_tvalid : signal is "xilinx.com:interface:axis:1.0 s_axis_din TVALID";
  attribute X_INTERFACE_INFO of m_axis_dout_tdata : signal is "xilinx.com:interface:axis:1.0 m_axis_dout TDATA";
  attribute X_INTERFACE_INFO of m_axis_dout_tuser : signal is "xilinx.com:interface:axis:1.0 m_axis_dout TUSER";
  attribute X_INTERFACE_INFO of s_axi_ctrl_araddr : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl ARADDR";
  attribute X_INTERFACE_INFO of s_axi_ctrl_awaddr : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl AWADDR";
  attribute X_INTERFACE_INFO of s_axi_ctrl_bresp : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl BRESP";
  attribute X_INTERFACE_INFO of s_axi_ctrl_rdata : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl RDATA";
  attribute X_INTERFACE_INFO of s_axi_ctrl_rresp : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl RRESP";
  attribute X_INTERFACE_PARAMETER of s_axi_ctrl_rresp : signal is "XIL_INTERFACENAME s_axi_ctrl, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 200000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 0, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN dpd_jesd_clk_wiz_0_0_clk_srst_out, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_ctrl_wdata : signal is "xilinx.com:interface:aximm:1.0 s_axi_ctrl WDATA";
  attribute X_INTERFACE_INFO of s_axis_din_tdata : signal is "xilinx.com:interface:axis:1.0 s_axis_din TDATA";
  attribute X_INTERFACE_INFO of s_axis_din_tuser : signal is "xilinx.com:interface:axis:1.0 s_axis_din TUSER";
begin
  s_axis_din_tready <= \<const1>\;
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
inst: entity work.dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl
     port map (
      dfe_aclk => dfe_aclk,
      dfe_aresetn => dfe_aresetn,
      m_axis_dout_tdata(127 downto 0) => m_axis_dout_tdata(127 downto 0),
      m_axis_dout_tlast => m_axis_dout_tlast,
      m_axis_dout_tuser(31 downto 0) => m_axis_dout_tuser(31 downto 0),
      m_axis_dout_tvalid => m_axis_dout_tvalid,
      s_axi_ctrl_aclk => s_axi_ctrl_aclk,
      s_axi_ctrl_araddr(31 downto 0) => s_axi_ctrl_araddr(31 downto 0),
      s_axi_ctrl_aresetn => s_axi_ctrl_aresetn,
      s_axi_ctrl_arready => s_axi_ctrl_arready,
      s_axi_ctrl_arvalid => s_axi_ctrl_arvalid,
      s_axi_ctrl_awaddr(31 downto 0) => s_axi_ctrl_awaddr(31 downto 0),
      s_axi_ctrl_awready => s_axi_ctrl_awready,
      s_axi_ctrl_awvalid => s_axi_ctrl_awvalid,
      s_axi_ctrl_bready => s_axi_ctrl_bready,
      s_axi_ctrl_bresp(1 downto 0) => s_axi_ctrl_bresp(1 downto 0),
      s_axi_ctrl_bvalid => s_axi_ctrl_bvalid,
      s_axi_ctrl_rdata(31 downto 0) => s_axi_ctrl_rdata(31 downto 0),
      s_axi_ctrl_rready => s_axi_ctrl_rready,
      s_axi_ctrl_rresp(1 downto 0) => s_axi_ctrl_rresp(1 downto 0),
      s_axi_ctrl_rvalid => s_axi_ctrl_rvalid,
      s_axi_ctrl_wdata(31 downto 0) => s_axi_ctrl_wdata(31 downto 0),
      s_axi_ctrl_wready => s_axi_ctrl_wready,
      s_axi_ctrl_wvalid => s_axi_ctrl_wvalid,
      s_axis_din_tdata(127 downto 0) => s_axis_din_tdata(127 downto 0),
      s_axis_din_tlast => s_axis_din_tlast,
      s_axis_din_tuser(31 downto 0) => s_axis_din_tuser(31 downto 0),
      s_axis_din_tvalid => s_axis_din_tvalid
    );
end STRUCTURE;
