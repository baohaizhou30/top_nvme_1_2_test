--  (c) Copyright 2010-2017 Xilinx, Inc. All rights reserved.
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
-------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_signed.all;

-- summary:
--
-- return zout = xin * gain + yin 
-- rounding: +0.5*lsb.

entity iq_scale_add is
  port (
    aclk:           in   std_logic;

    -- gain (real   3q13)
    i_gain:         in   std_logic_vector(15 downto 0) := (others=>'0');
    q_gain:         in   std_logic_vector(15 downto 0) := (others=>'0');
    -- xin (complex 2q14)
    xin_iq:         in   std_logic_vector(31 downto 0) := (others=>'0');
    -- yin (complex 2q14)
    yin_iq:         in   std_logic_vector(31 downto 0) := (others=>'0');
    -- zout (complex 2q14)
    zout_iq:        out  std_logic_vector(31 downto 0) := (others=>'0')
    );
end entity;

architecture rtl of iq_scale_add is

  signal ain_i_d0:     signed(17 downto 0):=(others=>'0');
  signal ain_q_d0:     signed(17 downto 0):=(others=>'0');  
  signal xin_i_d0:     signed(17 downto 0):=(others=>'0');
  signal xin_q_d0:     signed(17 downto 0):=(others=>'0');
  signal yin_i_d0:     signed(47 downto 0):=(others=>'0');
  signal yin_q_d0:     signed(47 downto 0):=(others=>'0');

  signal ain_i_d1:     signed(17 downto 0):=(others=>'0');
  signal ain_q_d1:     signed(17 downto 0):=(others=>'0');  
  signal xin_i_d1:     signed(17 downto 0):=(others=>'0');
  signal xin_q_d1:     signed(17 downto 0):=(others=>'0');
  signal yin_i_d1:     signed(47 downto 0):=(others=>'0');
  signal yin_q_d1:     signed(47 downto 0):=(others=>'0');

  signal mult_i_d2:    signed(35 downto 0):=(others=>'0');
  signal mult_q_d2:    signed(35 downto 0):=(others=>'0');  
  signal yin_i_d2:     signed(47 downto 0):=(others=>'0');
  signal yin_q_d2:     signed(47 downto 0):=(others=>'0');

  signal sum_i_d3:     signed(47 downto 0):=(others=>'0');
  signal sum_q_d3:     signed(47 downto 0):=(others=>'0');

  signal sum_i_d4:     signed(47 downto 0):=(others=>'0');
  signal sum_q_d4:     signed(47 downto 0):=(others=>'0');

  signal half_lsb:     std_logic_vector(12 downto 0):="1000000000000";

  ------------------------------------------------------------------------------------------------------------------------
  attribute keep_hierarchy: string;
  attribute keep_hierarchy of rtl: architecture is "yes";

  --Don't pull into DSP48s
  attribute keep: string;
  attribute keep of ain_i_d0: signal is "yes";
  attribute keep of ain_q_d0: signal is "yes";

begin

  -- generate ain_i, ain_q
  -- (16 bits 3q13) to (18 bits 5q13)
  ain_i_d0   <=conv_signed(conv_integer(i_gain),18);
  ain_q_d0   <=conv_signed(conv_integer(q_gain),18);

  -- generate xin_i, xin_q
  -- (16 bits 3q13) to (18 bits 4q14)
  xin_i_d0 <= conv_signed(conv_integer(xin_iq(15 downto 0)),18);
  xin_q_d0 <= conv_signed(conv_integer(xin_iq(31 downto 16)),18);

  -- generate yin_i, yin_q
  -- (16 bits 3q13) to (48 bits 21q27). Add in 0.5*lsb
  yin_i_d0(47 downto 13) <= conv_signed(conv_integer(yin_iq(15 downto  0)),35);
  yin_i_d0(12 downto 0)  <= signed(half_lsb);         -- rounding bits
  
  yin_q_d0(47 downto 13) <= conv_signed(conv_integer(yin_iq(31 downto 16)),35);
  yin_q_d0(12 downto 0)  <= signed(half_lsb);         -- rounding bits
  
    
  -- main processing pipeline
  process (aclk)
  begin
    if rising_edge(aclk) then

        -- I pipeline
        --
        --
        
        -- stage 1
        ain_i_d1  <=ain_i_d0;
        xin_i_d1  <=xin_i_d0;
        yin_i_d1  <=yin_i_d0;
        
        -- stage 2
        mult_i_d2 <=ain_i_d1*xin_i_d1;
        yin_i_d2  <=yin_i_d1;
        
        -- stage 3
        sum_i_d3  <=conv_signed(mult_i_d2,48)+yin_i_d2;

        -- stage 4
        sum_i_d4  <= sum_i_d3;


        -- Q pipeline
        --
        --
        
        -- stage 1
        ain_q_d1  <=ain_q_d0;
        xin_q_d1  <=xin_q_d0;
        yin_q_d1  <=yin_q_d0;
        
        -- stage 2
        mult_q_d2 <=ain_q_d1*xin_q_d1;
        yin_q_d2  <=yin_q_d1;
        
        -- stage 3
        sum_q_d3  <=conv_signed(mult_q_d2,48)+yin_q_d2;

        -- stage 4
        sum_q_d4  <= sum_q_d3;

    end if;
  end process;

  -- convert sum to output
  -- 21q27 converted to 2q14
  zout_iq(15 downto  0) <= std_logic_vector(sum_i_d4(28 downto 13));
  zout_iq(31 downto 16) <= std_logic_vector(sum_q_d4(28 downto 13));
  


end architecture;
