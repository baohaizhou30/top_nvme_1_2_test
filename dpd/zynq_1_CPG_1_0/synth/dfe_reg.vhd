--
--  (c) Copyright 2014 Xilinx, Inc. All rights reserved.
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


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity dfe_reg is
  
  generic (
    c_addr_width   : integer:=32;
    c_data_width   : integer:=32;
    c_n_regs       : integer:=4
    );

  port (
    aclk         : in  std_logic := '0';
    aresetn      : in  std_logic := '0';

    -- axi-lite write channels
    s_axi_awaddr  : in  std_logic_vector(c_addr_width-1 downto 0) := (others=>'0');
    s_axi_awvalid : in  std_logic := '0';
    s_axi_awready : out std_logic := '0';

    s_axi_wdata   : in  std_logic_vector(c_data_width-1 downto 0) := (others=>'0');
    s_axi_wvalid  : in  std_logic := '0';
    s_axi_wready  : out std_logic := '0';

    s_axi_bresp   : out  std_logic_vector(1 downto 0) := (others=>'0');
    s_axi_bvalid  : out  std_logic := '0';
    s_axi_bready  : in   std_logic := '0';
    
    -- axi-lite read channels
    s_axi_araddr  : in  std_logic_vector(c_addr_width-1 downto 0) := (others=>'0');
    s_axi_arvalid : in  std_logic := '0';
    s_axi_arready : out std_logic := '0';

    s_axi_rdata   : out std_logic_vector(31 downto 0) := (others=>'0');
    s_axi_rvalid  : out std_logic := '0';
    s_axi_rready  : in  std_logic := '0';
    s_axi_rresp   : out std_logic_vector(1 downto 0) := (others=>'0');

    -- write register streams - separate stream for each register
    m_axis_tdata      : out std_logic_vector((c_n_regs*c_data_width)-1 downto 0) := (others=>'0');
    m_axis_tvalid     : out std_logic_vector(c_n_regs-1 downto 0)                := (others=>'0');
    m_axis_tready     : in  std_logic_vector(c_n_regs-1 downto 0)                := (others=>'0');
    
    -- read register streams - separate stream for each register
    s_axis_tdata  : in  std_logic_vector((c_n_regs*c_data_width)-1 downto 0) := (others=>'0');
    s_axis_tvalid : in  std_logic_vector(c_n_regs-1 downto 0)                := (others=>'0');
    s_axis_tready : out std_logic_vector(c_n_regs-1 downto 0)                := (others=>'0');

    -- register disable inputs 
    wr_stream_mode: in  std_logic_vector(c_n_regs-1 downto 0) := (others=>'0');
    rd_stream_mode: in  std_logic_vector(c_n_regs-1 downto 0) := (others=>'0')

    
    );

end dfe_reg;




architecture rtl of dfe_reg is
    
begin

  -- MM2S (Write) Registers
  --
  --
  i_dfe_reg_mm2s: entity work.dfe_reg_mm2s
    generic map (
      c_addr_width           => c_addr_width,
      c_data_width           => c_data_width,
      c_n_regs               => c_n_regs
      )
    port map (
      aclk          => aclk,
      aresetn       => aresetn,
      s_axi_awaddr  => s_axi_awaddr,
      s_axi_awvalid => s_axi_awvalid,
      s_axi_awready => s_axi_awready,
      s_axi_wdata   => s_axi_wdata,
      s_axi_wvalid  => s_axi_wvalid,
      s_axi_wready  => s_axi_wready,
      s_axi_bresp   => s_axi_bresp,
      s_axi_bvalid  => s_axi_bvalid,
      s_axi_bready  => s_axi_bready,
      m_axis_tdata  => m_axis_tdata,
      m_axis_tvalid => m_axis_tvalid,
      m_axis_tready => m_axis_tready,
      stream_mode   => wr_stream_mode);

  -- S2MM (Read) Registers
  --
  --
  i_dfe_reg_s2mm:  entity work.dfe_reg_s2mm
    generic map (
      c_addr_width           => c_addr_width,
      c_data_width           => c_data_width,
      c_n_regs               => c_n_regs
      )
    port map (
      aclk          => aclk,
      aresetn       => aresetn,
      s_axi_araddr  => s_axi_araddr,
      s_axi_arvalid => s_axi_arvalid,
      s_axi_arready => s_axi_arready,
      s_axi_rdata   => s_axi_rdata,
      s_axi_rvalid  => s_axi_rvalid,
      s_axi_rready  => s_axi_rready,
      s_axi_rresp   => s_axi_rresp,
      s_axis_tdata  => s_axis_tdata,
      s_axis_tvalid => s_axis_tvalid,
      s_axis_tready => s_axis_tready,
      stream_mode   => rd_stream_mode);

end rtl;
