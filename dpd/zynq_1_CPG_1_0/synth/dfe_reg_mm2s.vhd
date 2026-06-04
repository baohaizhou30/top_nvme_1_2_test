-- Stream Register - Memory Map to Stream
--
-- Description:
--
--   Provides an AXI-Lite to AXIS Stream Interface.
--
--   The block provides C_N_REGS registers which are C_M_AXIS_DATA_WIDTH in
--   width.
--
--   Each register, has an associated set of AXIS handshaking signals m_axis_tvalid(
--   i) and m_axis_tready(i).
--
--   Each register can operate in one of two modes depending on the value of stream_mode(i)
--
--      * stream_mode(i) = 0 : Register Mode - acts as memory mapped register
--      providing a continuous value. In this mode, m_axis_tvalid(i) will always be asserted and the
--      data value on the register repeated when m_axis_tready(i) is asserted.
--      No error can occur when software updates the register value but this
--      update may occur when m_axis_tready(i)=0 which violates the AXIS protocol.
--
--      * stream_mode(i) = 1 : Stream Mode - acts as AXIS stream with full handshaking.
--      In this mode m_axis_tvalid(i) is only asserted after the register is
--      written,and is deasserted when m_axis_tready(i)=0. If the handshake has
--      not completed when software next attmpts to write the register, then the
--      value will not be updated and a SLV_ERR response returned on the BRESP
--      signal as per the AXI Protocol. It is up for the software to
--      independently verify that is allowed to write (for example by memory
--      mapping FIFO status flags that can be read).
--
--    This behaviour provides a flexible block that can be used to interface to
--    both traditional register interfaes and directly to AXI Streams. A number
--    of different operation modes are described below:
--       * register
--         - stream_mode(i)=0
--         - m_axis_tvalid(i) is always enabled
--         - register can always be written.
--       * strobe
--          - stream_mode(i)=1, m_axis_tready(i) tied to 1 :
--          - m_axis_tvalid is strobed when register is written
--          - register can awlays be written
--       * stream
--         - stream_mode(i)=1
--         - register can only be written if complete
--
--     Valid/Ready signals can be combined to create wider registers. For
--     example AND valid together from several registers to create valid for a
--     wider register. Ready must be AND of this and ready from destination
--     stream.
--
--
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
use ieee.std_logic_misc.all;
use ieee.numeric_std.all;

library work;
use work.dfe_util_pkg.all;

entity dfe_reg_mm2s is

  generic (
    c_addr_width   : integer:=32;
    c_data_width   : integer:=32;
    c_n_regs       : integer:=4
    );

  port (
    aclk         : in  std_logic;
    aresetn      : in  std_logic;

    -- axi-lite write channels
    s_axi_awaddr  : in  std_logic_vector(c_addr_width-1 downto 0);
    s_axi_awvalid : in  std_logic;
    s_axi_awready : out std_logic;

    s_axi_wdata   : in  std_logic_vector(c_data_width-1 downto 0);
    s_axi_wvalid  : in  std_logic;
    s_axi_wready  : out std_logic;

    s_axi_bresp   : out  std_logic_vector(1 downto 0);
    s_axi_bvalid  : out  std_logic;
    s_axi_bready  : in   std_logic;

    -- register streams - separate stream for each register
    m_axis_tdata      : out std_logic_vector((c_n_regs*c_data_width)-1 downto 0);
    m_axis_tvalid     : out std_logic_vector(c_n_regs-1 downto 0);
    m_axis_tready     : in  std_logic_vector(c_n_regs-1 downto 0);

    -- stream mode input
    stream_mode       : in  std_logic_vector(c_n_regs-1 downto 0) := (others=>'0')

    );

end dfe_reg_mm2s;




architecture rtl of dfe_reg_mm2s is

  -- use SLVERR response
  constant c_use_slverr : boolean := false;
  
  -- response definitions
  subtype resp_t is std_logic_vector(1 downto 0);
  constant RESP_OKAY   : resp_t := "00";
  constant RESP_EXOKAY : resp_t := "01";
  constant RESP_SLVERR : resp_t := "10";
  constant RESP_DECERR : resp_t := "11";

  -- state type defintion
  subtype state_t is std_logic_vector(1 downto 0);
  constant ADDR_STATE   : state_t := "00";
  constant DECODE_STATE : state_t := "01";
  constant DATA_STATE   : state_t := "10";
  constant RESP_STATE   : state_t := "11";

  -- state machine state
  signal wstate : state_t;

  -- stored address
  signal addr            : std_logic_vector(c_addr_width-1 downto 0) := (others=>'0');

  -- register enables
  signal reg_enable      : std_logic_vector(c_n_regs-1 downto 0) := (others=>'0');
  signal reg_in_range    : std_logic := '0';

  -- internal copy of output signals
  signal s_axi_awready_i : std_logic;
  signal s_axi_wready_i  : std_logic;
  signal s_axi_bvalid_i  : std_logic;
  signal m_axis_tvalid_i     : std_logic_vector(c_n_regs-1 downto 0);

  -- address decode constants
  constant c_addr_lsb : integer := log2roundup(c_data_width/8);

  -- msb: force minimum to be c_addr_lsb, to deal with case when c_n_regs=1
  constant c_addr_msb : integer := max2(c_addr_lsb,log2roundup(c_n_regs)+c_addr_lsb-1);

  attribute keep_hierarchy : string;
  attribute keep_hierarchy of rtl : architecture is "yes";

  signal aresetn_d : std_logic := '0';
  
begin


  -- write state machine
  --
  --
  p_wr_stream: process (aclk)

  begin

    if rising_edge(aclk) then


      -- Register Decode and Enable
      --
      -- enable register when it decodes correctly and when handshake is complete
      -- or about to complete or not in stream mode.
      reg_in_range <= '0';
      reg_enable   <= (others=>'0');
      for i in 0 to c_n_regs-1 loop
        if unsigned(addr(c_addr_msb downto c_addr_lsb))=i then
          reg_in_range <= '1';
          if (m_axis_tvalid_i(i)='0' or m_axis_tready(i)='1' or stream_mode(i)='0') then
            reg_enable(i) <= '1';
          end if;
        end if;
      end loop;

      -- Handshake Signals
      --
      -- The clearing of handshake signals is done here.
      -- The state machine guarantees that we always zero these for a cycle
      -- as we pass always pass through the ADDR_STATE and DATA_STATE.

      -- Complete Address handshake
      if s_axi_awvalid='1' and s_axi_awready_i='1' then
        s_axi_awready_i <= '0';
      end if;

      -- Complete Data handshake
      if s_axi_wvalid='1' and s_axi_wready_i='1' then
        s_axi_wready_i <= '0';
      end if;

      -- Complete Response handshake
      if s_axi_bvalid_i='1' and s_axi_bready='1' then
        s_axi_bvalid_i <= '0';
      end if;

      -- Complete Stream handshakes
      for i in 0 to c_n_regs-1 loop
        if stream_mode(i)='1' then
          -- complete handshake
          if m_axis_tvalid_i(i)='1' and m_axis_tready(i)='1' then
            m_axis_tvalid_i(i) <= '0';
          end if;
        else
          -- always valid in non-stream mode
          m_axis_tvalid_i(i) <= '1';
        end if;
      end loop;  -- i

      -- Determine next state and do actions depending on state transitions
      --
      --
      case wstate is
        

        when ADDR_STATE =>
          -- ADDR_STATE
          --
          -- Get Address and do address translation

          -- Is Address Valid ?
          if s_axi_awvalid='1' then
            
            -- move to DECODE state
            addr           <= s_axi_awaddr;
            wstate         <= DECODE_STATE;
            
          end if;


        when DECODE_STATE =>
          -- DECODE_STATE
          --
          -- allows register decode to occur based on stored address
          -- set data ready state
          wstate          <=DATA_STATE;
          s_axi_wready_i  <='1';

        when DATA_STATE =>
          -- DATA_STATE
          --
          -- State waiting for Data on Write Data Channel

          -- Advance State if Data is valid
          if s_axi_wvalid='1' then

          -- update register data
            for i in 0 to c_n_regs-1 loop
              if reg_enable(i)='1' then
                -- update data
                m_axis_tdata( ((i+1)*32)-1 downto (i*32))<=s_axi_wdata;
                
                -- Transfer to FIFO
                m_axis_tvalid_i(i) <= '1';
              end if;
            end loop;

            -- generate write response on b channel
            --
            -- report error if no register is selected
            -- this occurs if handshake still occuring on selected register

            s_axi_bvalid_i <='1';
            if unsigned(reg_enable)/=0 or reg_in_range='0' then
              s_axi_bresp  <= RESP_OKAY;
            else
              if c_use_slverr then
                s_axi_bresp  <= RESP_SLVERR;
              else
                s_axi_bresp  <= RESP_OKAY;                  
              end if;
            end if;
            
            -- next state
            --
            -- if doing transfer and m_axis_tready not asserted then go to CTRL state
            -- otherwise check s_axi_bready and either go back to ADDR state
            -- or RESP state

            if s_axi_bready='1' then
              wstate<=ADDR_STATE;
              s_axi_awready_i <= '1';
            else
              wstate<=RESP_STATE;
            end if;

          end if;


        when RESP_STATE =>
          -- RESP_STATE
          --
          -- Wait for response ready
          if s_axi_bready='1' then
            wstate         <=ADDR_STATE;
            s_axi_awready_i <= '1';
          end if;
          
        when others => null;

      end case;


      
      -- reset logic
      --
      --
      aresetn_d <= aresetn;

      -- reset on delayed reset
      if aresetn_d='0' then

        -- basic state
        wstate           <= ADDR_STATE;

        -- handshake signals
        s_axi_awready_i   <= '1';
        s_axi_wready_i    <= '0';
        s_axi_bvalid_i    <= '0';
        m_axis_tvalid_i   <= (others=>'0');

        -- response signals
        s_axi_bresp       <= RESP_OKAY;

        -- data output
        m_axis_tdata      <= (others=>'0');

        -- stored address
        reg_enable       <= (others=>'0');
        reg_in_range     <= '0';
        --addr             <= (others=>'0');

      end if;
        
      

      
    end if;
  end process;

  -- copy internal signals to outputs
  s_axi_awready <= s_axi_awready_i;
  s_axi_wready  <= s_axi_wready_i;
  s_axi_bvalid  <= s_axi_bvalid_i;
  m_axis_tvalid <= m_axis_tvalid_i;

end rtl;
