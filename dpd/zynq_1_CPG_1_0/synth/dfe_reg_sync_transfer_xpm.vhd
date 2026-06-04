--
--  (c) Copyright 2018 Xilinx, Inc. All rights reserved.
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

library xpm;
use xpm.vcomponents.all;

entity dfe_reg_sync_transfer_xpm is

  generic (
    c_data_width   : integer:=32
    );

  port (
    s_axis_aclk           : in  std_logic := '0';
    s_axis_aresetn        : in  std_logic := '1';
    s_axis_tdata          : in  std_logic_vector(C_DATA_WIDTH-1 downto 0) := (others=>'0');
    s_axis_tvalid         : in  std_logic := '0';
    s_axis_tready         : out std_logic := '0';

    m_axis_aclk           : in std_logic := '0';
    m_axis_aresetn        : in std_logic := '0';
    m_axis_tdata          : out std_logic_vector(C_DATA_WIDTH-1 downto 0) := (others=>'0');
    m_axis_tvalid         : out std_logic := '0';
    m_axis_tready         : in  std_logic := '0'

    );

end dfe_reg_sync_transfer_xpm;

architecture rtl of dfe_reg_sync_transfer_xpm is

  constant c_stages : integer:=2;

  signal src_send   : std_logic := '0';
  signal src_rcv    : std_logic := '0';
  signal dest_req   : std_logic := '0';
  signal dest_ack   : std_logic := '0';

begin

  xpm_cdc_handshake_inst: xpm_cdc_handshake
  generic map (

    -- Common module generics
    DEST_EXT_HSK   => 0, -- integer; 0=internal handshake, 1=external handshake
    DEST_SYNC_FF   => c_stages, -- integer; range: 2-10
    INIT_SYNC_FF   => 0, -- integer; 0=disable simulation init values, 1=enable simulation init values
    SIM_ASSERT_CHK => 0, -- integer; 0=disable simulation messages, 1=enable simulation messages
    SRC_SYNC_FF    => c_stages, -- integer; range: 2-10
    WIDTH          => c_data_width  -- integer; range: 1-1024
  )
  port map (

    src_clk  => s_axis_aclk,
    src_in   => s_axis_tdata,
    src_send => src_send,
    src_rcv  => src_rcv,
    dest_clk => m_axis_aclk,
    dest_req => m_axis_tvalid,
    dest_ack => dest_ack, -- optional; required when DEST_EXT_HSK = 1
    dest_out => m_axis_tdata
  );



  p_s_axis : process(s_axis_aclk)
  begin
    if rising_edge(s_axis_aclk) then
      if s_axis_aresetn = '0' then
        src_send <= '0';
        s_axis_tready <= '0';
      else
        if src_send = '0' and src_rcv = '0' then
          s_axis_tready <= '1';
          if s_axis_tvalid = '1' then
            src_send <= '1';
            s_axis_tready <= '0';
          end if;
        else
          s_axis_tready <= '0';
          if src_rcv = '1' then
            src_send <= '0';
          end if;
        end if;
      end if;
    end if;
  end process p_s_axis;


end architecture;
