--  (c) Copyright 2013 Xilinx, Inc. All rights reserved.
--
--  This file contains confidential and proprietary information
--  of Xilinx, Inc. and is protected under U.S. and
--  international copyright and other intellectual property
--  laws.
--
--  DISCLAIMER
--  This disclaimer is not a license and does not grant any
--  rights to the materials distributed herewith. Except as
--  otherwise provided in a valid license issued to you by
--  Xilinx, and to the maximum extent permitted by applicable
--  law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
--  WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
--  AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
--  BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
--  INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
--  (2) Xilinx shall not be liable (whether in contract or tort,
--  including negligence, or under any other theory of
--  liability) for any loss or damage of any kind or nature
--  related to, arising under or in connection with these
--  materials, including for any direct, or any indirect,
--  special, incidental, or consequential loss or damage
--  (including loss of data, profits, goodwill, or any type of
--  loss or damage suffered as a result of any action brought
--  by a third party) even if such damage or loss was
--  reasonably foreseeable or Xilinx had been advised of the
--  possibility of the same.
--
--  CRITICAL APPLICATIONS
--  Xilinx products are not designed or intended to be fail-
--  safe, or for use in any application requiring fail-safe
--  performance, such as life-support or safety devices or
--  systems, Class III medical devices, nuclear facilities,
--  applications related to the deployment of airbags, or any
--  other applications that could lead to death, personal
--  injury, or severe property or environmental damage
--  (individually and collectively, "Critical
--  Applications"). Customer assumes the sole risk and
--  liability of any use of Xilinx products in Critical
--  Applications, subject only to applicable laws and
--  regulations governing limitations on product liability.
--
--  THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
--  PART OF THIS FILE AT ALL TIMES.
--------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity iq_scale_add_wrap is

  generic (
    C_ANTENNAS    : integer := 1;
    C_PHASES      : integer := 1;
    C_HAS_GAIN    : integer := 1;
    C_OUTPUT_REG  : integer := 2
    );

  port (
    aclk              : in std_logic;

    -- control register inputs
    i_gain              : in std_logic_vector(15 downto 0)  := X"0000";
    q_gain              : in std_logic_vector(15 downto 0)  := X"0000";

    -- data input
    s_axis_din_tdata  : in  std_logic_vector(C_ANTENNAS*C_PHASES*2*16-1 downto 0) := (others=>'0');
    s_axis_din_tuser  : in  std_logic_vector(C_ANTENNAS*8-1 downto 0)             := (others=>'0');
    s_axis_din_tlast  : in  std_logic                                             := '0';
    s_axis_din_tvalid : in  std_logic                                             := '0';

    -- data output
    m_axis_dout_tdata : out std_logic_vector(C_ANTENNAS*C_PHASES*2*16-1 downto 0) := (others=>'0');
    m_axis_dout_tuser : out std_logic_vector(C_ANTENNAS*8-1 downto 0)             := (others=>'0');
    m_axis_dout_tlast : out std_logic                                             := '0';
    m_axis_dout_tvalid: out std_logic                                             := '0'
    
    );

end iq_scale_add_wrap;

architecture rtl of iq_scale_add_wrap is

  constant C_IQ_SCALE_LATENCY : integer := 4;
  
  signal scale_tdata    : std_logic_vector(C_ANTENNAS*C_PHASES*2*16-1 downto 0) := (others=>'0');

  attribute keep_hierarchy : string;
  attribute keep_hierarchy of rtl : architecture is "yes";

begin


  -- Generate Gain
  --
  --
  g_gain : if C_HAS_GAIN/=0 generate

    -- Generate Logic per Phase
    --
    --
    g_iq_scale: for i in 0 to C_ANTENNAS*C_PHASES-1 generate

    begin

      -- Generate Complex Multiply per antenna*phase
      --
      --

      -- IQ mulitply
      i_iq_scale : entity work.iq_scale_add
        port map (
          aclk       => aclk,
          i_gain     => i_gain,
          q_gain     => q_gain,
          xin_iq     => s_axis_din_tdata(i*32+31 downto i*32),
          -- yin_iq maps to zero offset
          zout_iq    => scale_tdata(i*32+31 downto i*32)
          );

    end generate;

    -- pipeline
    i_tdata_pipe: entity work.util_del_slv
      generic map (
          WIDTH   => scale_tdata'length,
          LATENCY => C_OUTPUT_REG)
      port map (
          aclk => aclk,
          din  => scale_tdata,
          dout => m_axis_dout_tdata);

    i_tuser_pipe: entity work.util_del_slv
      generic map (
          WIDTH   => s_axis_din_tuser'length,
          LATENCY => C_IQ_SCALE_LATENCY + C_OUTPUT_REG)
      port map (
          aclk => aclk,
          din  => s_axis_din_tuser,
          dout => m_axis_dout_tuser);

    i_tlast_pipe: entity work.util_del_slv
      generic map (
          WIDTH   => 1,
          LATENCY => C_IQ_SCALE_LATENCY + C_OUTPUT_REG)
      port map (
          aclk    => aclk,
          din(0)  => s_axis_din_tlast,
          dout(0) => m_axis_dout_tlast);
    
    i_tvalid_pipe: entity work.util_del_slv
      generic map (
          WIDTH   => 1,
          LATENCY => C_IQ_SCALE_LATENCY + C_OUTPUT_REG)
      port map (
          aclk    => aclk,
          din(0)  => s_axis_din_tvalid,
          dout(0) => m_axis_dout_tvalid);


    
    
  end generate;


  -- No Gain Block
  g_no_gain : if C_HAS_GAIN=0 generate
    m_axis_dout_tdata  <= s_axis_din_tdata;
    m_axis_dout_tuser  <= s_axis_din_tuser;
    m_axis_dout_tlast  <= s_axis_din_tlast;
    m_axis_dout_tvalid <= s_axis_din_tvalid;
  end generate;

end rtl;
