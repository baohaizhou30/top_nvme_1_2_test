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


// IP VLNV: xilinx.com:module_ref:orx_conver_top:1.0
// IP Revision: 1

(* X_CORE_INFO = "orx_conver_top,Vivado 2019.2" *)
(* CHECK_LICENSE_TYPE = "dpd_jesd_orx_conver_top_0_0,orx_conver_top,{}" *)
(* CORE_GENERATION_INFO = "dpd_jesd_orx_conver_top_0_0,orx_conver_top,{x_ipProduct=Vivado 2019.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=orx_conver_top,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *)
(* IP_DEFINITION_SOURCE = "module_ref" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module dpd_jesd_orx_conver_top_0_0 (
  rx_clk,
  conver_clk,
  tx_clk,
  resetn,
  lane_data,
  in_valid,
  rx_start_of_frame,
  rx_end_of_frame,
  rx_start_of_multiframe,
  rx_end_of_multiframe,
  rx_frame_error,
  recv_en,
  srx_cfg_vld,
  srx_cfg_user,
  axis_srx_tdata,
  axis_srx_tvalid,
  axis_srx_tready,
  axis_srx_tuser,
  srx_ctrl_tdata,
  srx_ctrl_tvalid,
  srx_ctrl_tready,
  fb_ctrl,
  orx_0_flag,
  tx_orx_map,
  fre_modfy_flag,
  orx_1_ctrl,
  orx_1_enable,
  orx_3_enable,
  orx_1_select,
  orx_3_select,
  rst_sync,
  pwr_sts_flag,
  pwr_sts_infor,
  pwr_orx_data
);

(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rx_clk, FREQ_HZ 368640000.000, PHASE 0.000, CLK_DOMAIN dpd_jesd_rx_core_clk, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 rx_clk CLK" *)
input wire rx_clk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME conver_clk, FREQ_HZ 245760000, PHASE 0.0, CLK_DOMAIN dpd_jesd_clk_wiz_1_0_clk_122M, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 conver_clk CLK" *)
input wire conver_clk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME tx_clk, FREQ_HZ 491520000, PHASE 0.0, CLK_DOMAIN dpd_jesd_clk_wiz_1_0_clk_122M, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 tx_clk CLK" *)
input wire tx_clk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 resetn RST" *)
input wire resetn;
input wire [63 : 0] lane_data;
input wire in_valid;
input wire [3 : 0] rx_start_of_frame;
input wire [3 : 0] rx_end_of_frame;
input wire [3 : 0] rx_start_of_multiframe;
input wire [3 : 0] rx_end_of_multiframe;
input wire [7 : 0] rx_frame_error;
input wire recv_en;
input wire [15 : 0] srx_cfg_vld;
input wire [7 : 0] srx_cfg_user;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 axis_srx TDATA" *)
output wire [63 : 0] axis_srx_tdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 axis_srx TVALID" *)
output wire axis_srx_tvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 axis_srx TREADY" *)
input wire axis_srx_tready;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME axis_srx, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 8, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 491520000, PHASE 0.000, LAYERED_METADATA undef, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 axis_srx TUSER" *)
output wire [7 : 0] axis_srx_tuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 srx_ctrl TDATA" *)
input wire [7 : 0] srx_ctrl_tdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 srx_ctrl TVALID" *)
input wire srx_ctrl_tvalid;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME srx_ctrl, TDATA_NUM_BYTES 1, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 100000000, PHASE 0.000, LAYERED_METADATA undef, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 srx_ctrl TREADY" *)
output wire srx_ctrl_tready;
output wire [2 : 0] fb_ctrl;
input wire orx_0_flag;
input wire [7 : 0] tx_orx_map;
input wire fre_modfy_flag;
output wire orx_1_ctrl;
output wire orx_1_enable;
output wire orx_3_enable;
output wire orx_1_select;
output wire orx_3_select;
input wire rst_sync;
output wire pwr_sts_flag;
output wire [7 : 0] pwr_sts_infor;
output wire [31 : 0] pwr_orx_data;

  orx_conver_top inst (
    .rx_clk(rx_clk),
    .conver_clk(conver_clk),
    .tx_clk(tx_clk),
    .resetn(resetn),
    .lane_data(lane_data),
    .in_valid(in_valid),
    .rx_start_of_frame(rx_start_of_frame),
    .rx_end_of_frame(rx_end_of_frame),
    .rx_start_of_multiframe(rx_start_of_multiframe),
    .rx_end_of_multiframe(rx_end_of_multiframe),
    .rx_frame_error(rx_frame_error),
    .recv_en(recv_en),
    .srx_cfg_vld(srx_cfg_vld),
    .srx_cfg_user(srx_cfg_user),
    .axis_srx_tdata(axis_srx_tdata),
    .axis_srx_tvalid(axis_srx_tvalid),
    .axis_srx_tready(axis_srx_tready),
    .axis_srx_tuser(axis_srx_tuser),
    .srx_ctrl_tdata(srx_ctrl_tdata),
    .srx_ctrl_tvalid(srx_ctrl_tvalid),
    .srx_ctrl_tready(srx_ctrl_tready),
    .fb_ctrl(fb_ctrl),
    .orx_0_flag(orx_0_flag),
    .tx_orx_map(tx_orx_map),
    .fre_modfy_flag(fre_modfy_flag),
    .orx_1_ctrl(orx_1_ctrl),
    .orx_1_enable(orx_1_enable),
    .orx_3_enable(orx_3_enable),
    .orx_1_select(orx_1_select),
    .orx_3_select(orx_3_select),
    .rst_sync(rst_sync),
    .pwr_sts_flag(pwr_sts_flag),
    .pwr_sts_infor(pwr_sts_infor),
    .pwr_orx_data(pwr_orx_data)
  );
endmodule
