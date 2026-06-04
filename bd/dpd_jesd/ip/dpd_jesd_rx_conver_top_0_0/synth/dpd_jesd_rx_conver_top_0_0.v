// (c) Copyright 1995-2026 Xilinx, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of Xilinx, Inc. and is protected under U.S. and
// international copyright and other intellectual property
// laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// Xilinx, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) Xilinx shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or Xilinx had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// Xilinx products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of Xilinx products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


// IP VLNV: xilinx.com:module_ref:rx_conver_top:1.0
// IP Revision: 1

(* X_CORE_INFO = "rx_conver_top,Vivado 2019.2" *)
(* CHECK_LICENSE_TYPE = "dpd_jesd_rx_conver_top_0_0,rx_conver_top,{}" *)
(* CORE_GENERATION_INFO = "dpd_jesd_rx_conver_top_0_0,rx_conver_top,{x_ipProduct=Vivado 2019.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=rx_conver_top,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *)
(* IP_DEFINITION_SOURCE = "module_ref" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module dpd_jesd_rx_conver_top_0_0 (
  rx_clk,
  tx_clk,
  resetn,
  rx_start_of_frame,
  rx_end_of_frame,
  rx_start_of_multiframe,
  rx_end_of_multiframe,
  rx_frame_error,
  lane_data,
  in_valid,
  tx_data,
  tx_valid,
  rx_tx_enable,
  rx_power_trigger,
  rx_meter_point,
  rx_sum_square_vld,
  rx_sum_square,
  rst_sync,
  jesd_rx_err
);

(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rx_clk, FREQ_HZ 368640000.000, PHASE 0.000, CLK_DOMAIN dpd_jesd_rx_core_clk, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 rx_clk CLK" *)
input wire rx_clk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME tx_clk, FREQ_HZ 245760000, PHASE 0.0, CLK_DOMAIN dpd_jesd_clk_wiz_1_0_clk_122M, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 tx_clk CLK" *)
input wire tx_clk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 resetn RST" *)
input wire resetn;
input wire [3 : 0] rx_start_of_frame;
input wire [3 : 0] rx_end_of_frame;
input wire [3 : 0] rx_start_of_multiframe;
input wire [3 : 0] rx_end_of_multiframe;
input wire [7 : 0] rx_frame_error;
input wire [63 : 0] lane_data;
input wire in_valid;
output wire [127 : 0] tx_data;
output wire tx_valid;
input wire [7 : 0] rx_tx_enable;
input wire rx_power_trigger;
input wire [15 : 0] rx_meter_point;
output wire rx_sum_square_vld;
output wire [63 : 0] rx_sum_square;
input wire rst_sync;
output wire [16 : 0] jesd_rx_err;

  rx_conver_top inst (
    .rx_clk(rx_clk),
    .tx_clk(tx_clk),
    .resetn(resetn),
    .rx_start_of_frame(rx_start_of_frame),
    .rx_end_of_frame(rx_end_of_frame),
    .rx_start_of_multiframe(rx_start_of_multiframe),
    .rx_end_of_multiframe(rx_end_of_multiframe),
    .rx_frame_error(rx_frame_error),
    .lane_data(lane_data),
    .in_valid(in_valid),
    .tx_data(tx_data),
    .tx_valid(tx_valid),
    .rx_tx_enable(rx_tx_enable),
    .rx_power_trigger(rx_power_trigger),
    .rx_meter_point(rx_meter_point),
    .rx_sum_square_vld(rx_sum_square_vld),
    .rx_sum_square(rx_sum_square),
    .rst_sync(rst_sync),
    .jesd_rx_err(jesd_rx_err)
  );
endmodule
