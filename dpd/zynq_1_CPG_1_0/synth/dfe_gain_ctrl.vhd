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

entity dfe_gain_ctrl is
  generic (
    C_ANTENNAS               : integer := 1;
    C_PHASES                 : integer := 1
    );
  port (

    -- Clock, Reset
    s_axi_ctrl_aclk    : in  std_logic := '0';
    s_axi_ctrl_aresetn : in  std_logic := '0';

    -- Control AXI4-Lite Interface
    s_axi_ctrl_awaddr  : in  std_logic_vector(31 downto 0) := (others=>'0');
    s_axi_ctrl_awvalid : in  std_logic := '0';
    s_axi_ctrl_awready : out std_logic := '0';

    s_axi_ctrl_wdata   : in  std_logic_vector(31 downto 0) := (others=>'0');
    s_axi_ctrl_wvalid  : in  std_logic := '0';
    s_axi_ctrl_wready  : out std_logic := '0';

    s_axi_ctrl_bresp   : out  std_logic_vector(1 downto 0) := (others=>'0');
    s_axi_ctrl_bvalid  : out  std_logic := '0';
    s_axi_ctrl_bready  : in   std_logic := '0';

    s_axi_ctrl_araddr  : in  std_logic_vector(31 downto 0) := (others=>'0');
    s_axi_ctrl_arvalid : in  std_logic := '0';
    s_axi_ctrl_arready : out std_logic := '0';

    s_axi_ctrl_rdata   : out std_logic_vector(31 downto 0) := (others=>'0');
    s_axi_ctrl_rvalid  : out std_logic := '0';
    s_axi_ctrl_rready  : in  std_logic := '0';
    s_axi_ctrl_rresp   : out std_logic_vector(1 downto 0) := (others=>'0');

    -- Datapath clock, reset
    dfe_aclk              : in  std_logic;
    dfe_aresetn           : in  std_logic;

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
    m_axis_dout_tready    : in  std_logic                                                  := '1'

    );

end dfe_gain_ctrl;

architecture xilinx of dfe_gain_ctrl is

  -- interface mapping attributes
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of dfe_aclk: SIGNAL is "ASSOCIATED_BUSIF s_axis_din:m_axis_dout";

  -- Register Signals
  --
  --
  constant c_n_regs    : integer := C_ANTENNAS;
  constant c_reg_width : integer := 32;

  signal s_axi_ctrl_aresetn_d : std_logic := '0';

  signal wr_reg_tdata   : std_logic_vector((c_n_regs*c_reg_width)-1 downto 0)  := (others => '0');
  signal wr_reg_tvalid  : std_logic_vector(c_n_regs-1 downto 0)                := (others => '0');
  signal wr_reg_tready  : std_logic_vector(c_n_regs-1 downto 0)                := (others => '0');

  signal rd_reg_tdata   : std_logic_vector((c_n_regs*c_reg_width)-1 downto 0)  := (others => '0');
  signal rd_reg_tvalid  : std_logic_vector(c_n_regs-1 downto 0)                := (others => '0');
  signal rd_reg_tready  : std_logic_vector(c_n_regs-1 downto 0)                := (others => '0');

  signal wr_stream_mode : std_logic_vector(c_n_regs-1 downto 0)                := (others => '0');
  signal rd_stream_mode : std_logic_vector(c_n_regs-1 downto 0)                := (others => '0');

  signal ctrl_tready  : std_logic_vector(C_ANTENNAS-1 downto 0)    := (others=>'0');
  signal ctrl_tvalid  : std_logic_vector(C_ANTENNAS-1 downto 0)    := (others=>'0');
  signal ctrl_tdata   : std_logic_vector(C_ANTENNAS*32-1 downto 0) := (others=>'0');

  signal din_tvalid : std_logic_vector(C_ANTENNAS-1 downto 0)              := (others=>'0');
  signal din_tready : std_logic_vector(C_ANTENNAS-1 downto 0)              := (others=>'0');
  signal din_tlast  : std_logic_vector(C_ANTENNAS-1 downto 0)              := (others=>'0');
  signal din_tdata  : std_logic_vector(C_ANTENNAS*32*C_PHASES-1 downto 0)  := (others=>'0');
  signal din_tuser  : std_logic_vector(C_ANTENNAS*8-1 downto 0)            := (others=>'0');

  signal dout_tvalid : std_logic_vector(C_ANTENNAS-1 downto 0)             := (others=>'0');
  signal dout_tready : std_logic_vector(C_ANTENNAS-1 downto 0)             := (others=>'0');
  signal dout_tlast  : std_logic_vector(C_ANTENNAS-1 downto 0)             := (others=>'0');
  signal dout_tdata  : std_logic_vector(C_ANTENNAS*32*C_PHASES-1 downto 0) := (others=>'0');
  signal dout_tuser  : std_logic_vector(C_ANTENNAS*8-1 downto 0)           := (others=>'0');

begin


  -- Reset pipe
  --
  --
  p_rst_pipe: process (s_axi_ctrl_aclk)
  begin
    if rising_edge(s_axi_ctrl_aclk) then
      s_axi_ctrl_aresetn_d<=s_axi_ctrl_aresetn;
    end if;
  end process;


  -- Control Registers
  --
  --

  i_dfe_ctrl_reg: entity work.dfe_reg
    generic map (
        c_addr_width => 32,
        c_data_width => 32,
        c_n_regs     => c_n_regs)
    port map (
        aclk           => s_axi_ctrl_aclk,
        aresetn        => s_axi_ctrl_aresetn_d,

        s_axi_awaddr   => s_axi_ctrl_awaddr,
        s_axi_awvalid  => s_axi_ctrl_awvalid,
        s_axi_awready  => s_axi_ctrl_awready,
        s_axi_wdata    => s_axi_ctrl_wdata,
        s_axi_wvalid   => s_axi_ctrl_wvalid,
        s_axi_wready   => s_axi_ctrl_wready,
        s_axi_bresp    => s_axi_ctrl_bresp,
        s_axi_bvalid   => s_axi_ctrl_bvalid,
        s_axi_bready   => s_axi_ctrl_bready,
        s_axi_araddr   => s_axi_ctrl_araddr,
        s_axi_arvalid  => s_axi_ctrl_arvalid,
        s_axi_arready  => s_axi_ctrl_arready,
        s_axi_rdata    => s_axi_ctrl_rdata,
        s_axi_rvalid   => s_axi_ctrl_rvalid,
        s_axi_rready   => s_axi_ctrl_rready,
        s_axi_rresp    => s_axi_ctrl_rresp,

        m_axis_tdata   => wr_reg_tdata,
        m_axis_tvalid  => wr_reg_tvalid,
        m_axis_tready  => wr_reg_tready,

        s_axis_tdata   => rd_reg_tdata,
        s_axis_tvalid  => rd_reg_tvalid,
        s_axis_tready  => rd_reg_tready,

        wr_stream_mode => wr_stream_mode,
        rd_stream_mode => rd_stream_mode);




  -- Generate Gain Block Datapath per antenna
  --
  --

  g_ant: for i in 0 to C_ANTENNAS-1 generate


    -- Write Registers
    --
    --

    -- write : current just immediate updates value - no synchronisaiton with
    -- actual data streams
    wr_stream_mode(i)               <= '1';
    wr_reg_tready(i)                <= ctrl_tready(i);

    ctrl_tvalid(i)                  <= wr_reg_tvalid(i);
    ctrl_tdata(i*32+31 downto i*32) <= wr_reg_tdata(i*32+31 downto i*32);

    -- Read Registers
    --
    --

    -- read : just read back last value written to control
    rd_stream_mode(i)      <= '0';
    rd_reg_tvalid(i)       <= '1';

    rd_reg_tdata(i*32+31)                <= ctrl_tdata(i*32+31);
    rd_reg_tdata(i*32+30)                <= ctrl_tdata(i*32+30);
    rd_reg_tdata(i*32+29 downto i*32+16) <= (others=>'0');
    rd_reg_tdata(i*32+15 downto i*32+0)  <= ctrl_tdata(i*32+15 downto i*32+0);



    -- Datapath
    --
    --

    i_dfe_gain_ctrl_dp: entity work.dfe_gain_ctrl_dp
      generic map (
        C_ANTENNAS => 1,
        C_PHASES   => C_PHASES
        )
      port map (

        ctrl_aclk           => s_axi_ctrl_aclk,
        ctrl_aresetn        => s_axi_ctrl_aresetn_d,

        ctrl_tvalid         => ctrl_tvalid(i),
        ctrl_tready         => ctrl_tready(i),
        ctrl_tdata          => ctrl_tdata(i*32+31 downto i*32),

        aclk                => dfe_aclk,
        aresetn             => dfe_aresetn,

        s_axis_din_tdata   => din_tdata( (i+1)*32*C_PHASES-1 downto i*32*C_PHASES ),
        s_axis_din_tvalid  => din_tvalid(i),
        s_axis_din_tlast   => din_tlast(i),
        s_axis_din_tuser   => din_tuser( (i+1)*8-1 downto i*8 ),
        s_axis_din_tready  => din_tready(i),

        m_axis_dout_tdata  => dout_tdata( (i+1)*32*C_PHASES-1 downto i*32*C_PHASES ),
        m_axis_dout_tvalid => dout_tvalid(i),
        m_axis_dout_tready => dout_tready(i),
        m_axis_dout_tuser  => dout_tuser( (i+1)*8-1 downto i*8 ),
        m_axis_dout_tlast  => dout_tlast(i)

        );

  end generate g_ant;


  -- map input
  --
  --
  din_tvalid        <= (others => s_axis_din_tvalid);
  s_axis_din_tready <= din_tready(0);
  din_tlast         <= (others => s_axis_din_tlast);
  din_tdata         <= s_axis_din_tdata;
  din_tuser         <= s_axis_din_tuser;

  -- map output
  --
  --
  m_axis_dout_tvalid <= dout_tvalid(0);
  dout_tready        <= (others=>m_axis_dout_tready);
  m_axis_dout_tlast  <= dout_tlast(0);
  m_axis_dout_tdata  <= dout_tdata;
  m_axis_dout_tuser  <= dout_tuser;


end xilinx;
