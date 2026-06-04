------------------------------------------------------------------------------------------------------------------------
-- $Header: /devl/xcs/repo/groups/sysgenip/src/comm/dfe/dpd/dpd_v6_0/fpga/build/zc706_hw_dev/gen_pcores/XPS_DPD_HW_Repository/DPD_IP_Lib/pcores/dpd_common_v1_0/hdl/vhdl/util_del_slv.vhd,v 1.2 2013/07/26 13:48:04 dlawrie Exp $
------------------------------------------------------------------------------------------------------------------------
--
--  (c) Copyright 2011-2012 Xilinx, Inc. All rights reserved.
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
--
--  Title: glb_preg_slv.vhd
--  Author: David Andrews
--  Date  : August 2008
--  Description: Generic pipeline register for std_logic_vector
--
-------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity util_del_slv is

	generic
	(
		WIDTH:          natural:=8;                         --Width
		LATENCY:        natural:=5                         --Latency
	);
	port
	(
		aclk:           in  std_logic;
		ce:             in  std_logic:='1';

		din:            in  std_logic_vector(WIDTH-1 downto 0);
		dout:           out std_logic_vector(WIDTH-1 downto 0)
	);

end entity;

------------------------------------------------------------------------------------------------------------------------
architecture xilinx of util_del_slv is

  attribute DowngradeIPIdentifiedWarnings: string;
  attribute DowngradeIPIdentifiedWarnings of xilinx : architecture is "yes";


begin

	assert LATENCY>=0
		report "ERROR:LATENCY must be >=0"
		severity failure;

	G0: if (LATENCY=0) generate
		dout<=din;
	end generate;

	G1: if (LATENCY>=1) generate
		type pipe is array(natural range <>) of std_logic_vector(WIDTH-1 downto 0);
		signal p:  pipe(LATENCY-1 downto 0):=(others=>(others=>'0'));
	begin
		dout<=p(LATENCY-1);

		reg_proc: process (aclk)
			variable q:  pipe(LATENCY downto 0);
		begin
			if rising_edge(aclk)  then
				if ce='1' then
					--This is equivalent to: p<=p(LATENCY-2 downto 0) & din;
					--But doesn't produce a null range warning when LATENCY=1
					q:=p & din;
					p<=q(p'range);
				end if;
			end if;
		end process;
	end generate;

end architecture;

