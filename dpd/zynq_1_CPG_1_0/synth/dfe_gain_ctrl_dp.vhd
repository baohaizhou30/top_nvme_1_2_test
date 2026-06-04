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

entity dfe_gain_ctrl_dp is
  generic (
    C_ANTENNAS               : integer := 1;
    C_PHASES                 : integer := 1;
    C_OUTPUT_REG             : integer := 2
    );
  port (


    -- Gain Control Interface
    ctrl_aclk         : in  std_logic;
    ctrl_aresetn      : in  std_logic;

    ctrl_tvalid       : in  std_logic := '0';
    ctrl_tready       : out std_logic := '0';
    ctrl_tdata        : in  std_logic_vector(31 downto 0) := X"00002000";

    -- Datapath clock, reset
    aclk              : in  std_logic;
    aresetn           : in  std_logic;


    -- DIN
    s_axis_din_tdata      : in  std_logic_vector(C_ANTENNAS*C_PHASES*32-1 downto 0)        := (others => '0');
    s_axis_din_tvalid     : in  std_logic                                                  := '1';
    s_axis_din_tlast      : in  std_logic                                                  := '0';
    s_axis_din_tuser      : in  std_logic_vector(C_ANTENNAS*8-1 downto 0)                  := (others => '0');
    s_axis_din_tready     : out std_logic                                                  := '1';

    -- DOUT
    m_axis_dout_tdata     : out std_logic_vector(C_ANTENNAS*C_PHASES*32-1 downto 0)        := (others => '0');
    m_axis_dout_tvalid    : out std_logic                                                  := '1';
    m_axis_dout_tlast     : out std_logic                                                  := '0';
    m_axis_dout_tuser     : out std_logic_vector(C_ANTENNAS*8-1 downto 0)                  := (others => '0');
    m_axis_dout_tready    : in  std_logic                                                  := '1';

    -- Monitor Interfaces
    mon_din_tdata      : out std_logic_vector(C_ANTENNAS*C_PHASES*32-1 downto 0)    := (others => '0');
    mon_din_tuser      : out std_logic_vector(C_ANTENNAS*8-1 downto 0)              := (others => '0');
    mon_din_tlast      : out std_logic                                              := '0';

    mon_dout_tdata     : out std_logic_vector(C_ANTENNAS*C_PHASES*32-1 downto 0)    := (others => '0');
    mon_dout_tuser     : out std_logic_vector(C_ANTENNAS*8-1 downto 0)              := (others => '0');
    mon_dout_tlast     : out std_logic                                              := '0'

    );

end dfe_gain_ctrl_dp;

architecture xilinx of dfe_gain_ctrl_dp is

  -- signals
  signal i_gain                 : std_logic_vector(15 downto 0) := X"2000";
  signal q_gain                 : std_logic_vector(15 downto 0) := X"2000";

  signal ctrl2_tready : std_logic := '0';
  signal ctrl2_tvalid : std_logic := '0';
  signal ctrl2_tdata  : std_logic_vector(31 downto 0) := (others=>'0');

  signal m_axis_dout_tdata_i  : std_logic_vector(  C_ANTENNAS*C_PHASES*2*16-1 downto 0) := (others=>'0');
  signal m_axis_dout_tuser_i  : std_logic_vector(  C_ANTENNAS*8-1 downto 0)             := (others=>'0');
  signal m_axis_dout_tlast_i  : std_logic                                               := '0';
  signal m_axis_dout_tvalid_i : std_logic                                               := '0';

  -- attributes
  attribute keep_hierarchy : string;
  attribute keep_hierarchy of i_gain_stage   : label is "yes";

begin



  -- Control clock crossing
  --
  --

  i_gain_ctrl_sync: entity work.dfe_reg_sync_transfer_xpm
    generic map (
        c_data_width => ctrl_tdata'length)
    port map (
        s_axis_aclk    => ctrl_aclk,
        s_axis_aresetn => ctrl_aresetn,

        s_axis_tdata   => ctrl_tdata,
        s_axis_tvalid  => ctrl_tvalid,
        s_axis_tready  => ctrl_tready,

        m_axis_aclk    => aclk,
        m_axis_aresetn => aresetn,

        m_axis_tdata   => ctrl2_tdata,
        m_axis_tvalid  => ctrl2_tvalid,
        m_axis_tready  => ctrl2_tready);




  -- Control Input
  --
  --

  -- Always accept control
  ctrl2_tready <= '1';

  p_ctrl: process (aclk)
  begin
    if rising_edge(aclk) then
      if aresetn='0' then
        i_gain      <= X"2000";
        q_gain      <= X"2000";
       else

         if ctrl2_tvalid='1' then
           -- bit 31 still acts as bypass (as in dfe_stage_ctl)
           -- but just set scaling factor to unity rather than have seperate mux
           --
           -- bit 30 now acts as spectral inversion by creating conjugate (
           -- negating Q)
           --
           -- bits 15:0 contain gain
           if ctrl2_tdata(31)='0' then
             i_gain      <= ctrl2_tdata(15 downto 0);
             if ctrl2_tdata(30)='0' then
               q_gain    <= ctrl2_tdata(15 downto 0);
             else
               q_gain    <= std_logic_vector(-signed(ctrl2_tdata(15 downto 0)));
             end if;
           else
             i_gain      <= X"2000";
             q_gain      <= X"2000";
           end if;
         end if;

      end if;
    end if;
  end process;


  -- Gain stage
  --
  --

  i_gain_stage: entity work.iq_scale_add_wrap
    generic map (
      C_ANTENNAS   => C_ANTENNAS,
      C_PHASES     => C_PHASES,
      C_HAS_GAIN   => 1,
      C_OUTPUT_REG => C_OUTPUT_REG)
    port map (
      aclk               => aclk,

      i_gain             => i_gain,
      q_gain             => q_gain,

      s_axis_din_tdata   => s_axis_din_tdata,
      s_axis_din_tuser   => s_axis_din_tuser,
      s_axis_din_tlast   => s_axis_din_tlast,
      s_axis_din_tvalid  => s_axis_din_tvalid,

      m_axis_dout_tdata => m_axis_dout_tdata_i,
      m_axis_dout_tuser => m_axis_dout_tuser_i,
      m_axis_dout_tlast => m_axis_dout_tlast_i,
      m_axis_dout_tvalid=> m_axis_dout_tvalid_i

      );

  -- Output connections
  --
  --
  m_axis_dout_tdata   <= m_axis_dout_tdata_i;
  m_axis_dout_tuser   <= m_axis_dout_tuser_i;
  m_axis_dout_tlast   <= m_axis_dout_tlast_i;
  m_axis_dout_tvalid  <= m_axis_dout_tvalid_i;


end xilinx;
