//Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
//Date        : Fri Mar 27 10:35:05 2026
//Host        : DESKTOP-I7GOOLL running 64-bit major release  (build 9200)
//Command     : generate_target dpd_jesd_wrapper.bd
//Design      : dpd_jesd_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module dpd_jesd_wrapper
   (BRAM_PORTA_0_addr,
    BRAM_PORTA_0_clk,
    BRAM_PORTA_0_din,
    BRAM_PORTA_0_dout,
    BRAM_PORTA_0_en,
    BRAM_PORTA_0_rst,
    BRAM_PORTA_0_we,
    M_AXIS_MM2S_tdata,
    M_AXIS_MM2S_tkeep,
    M_AXIS_MM2S_tlast,
    M_AXIS_MM2S_tready,
    M_AXIS_MM2S_tvalid,
    S_AXIS_S2MM_tdata,
    S_AXIS_S2MM_tkeep,
    S_AXIS_S2MM_tlast,
    S_AXIS_S2MM_tready,
    S_AXIS_S2MM_tvalid,
    axi_s_araddr,
    axi_s_arburst,
    axi_s_arcache,
    axi_s_arid,
    axi_s_arlen,
    axi_s_arlock,
    axi_s_arprot,
    axi_s_arqos,
    axi_s_arready,
    axi_s_arsize,
    axi_s_aruser,
    axi_s_arvalid,
    axi_s_awaddr,
    axi_s_awburst,
    axi_s_awcache,
    axi_s_awid,
    axi_s_awlen,
    axi_s_awlock,
    axi_s_awprot,
    axi_s_awqos,
    axi_s_awready,
    axi_s_awsize,
    axi_s_awuser,
    axi_s_awvalid,
    axi_s_bid,
    axi_s_bready,
    axi_s_bresp,
    axi_s_bvalid,
    axi_s_rdata,
    axi_s_rid,
    axi_s_rlast,
    axi_s_rready,
    axi_s_rresp,
    axi_s_rvalid,
    axi_s_wdata,
    axi_s_wlast,
    axi_s_wready,
    axi_s_wstrb,
    axi_s_wvalid,
    c0_ddr4_act_n,
    c0_ddr4_adr,
    c0_ddr4_ba,
    c0_ddr4_bg,
    c0_ddr4_ck_c,
    c0_ddr4_ck_t,
    c0_ddr4_cke,
    c0_ddr4_cs_n,
    c0_ddr4_dm_n,
    c0_ddr4_dq,
    c0_ddr4_dqs_c,
    c0_ddr4_dqs_t,
    c0_ddr4_odt,
    c0_ddr4_reset_n,
    c0_sys_clk_n,
    c0_sys_clk_p,
    cfr_axis_tdata,
    cfr_axis_tlast,
    cfr_axis_tready,
    cfr_axis_tuser,
    cfr_axis_tvalid,
    clk_122M,
    clk_15M,
    clk_1x_out,
    clk_245M,
    clk_491M,
    cpll_refclk_0,
    ddr4_aresetn,
    ddr4_axi_araddr,
    ddr4_axi_arburst,
    ddr4_axi_arcache,
    ddr4_axi_arid,
    ddr4_axi_arlen,
    ddr4_axi_arlock,
    ddr4_axi_arprot,
    ddr4_axi_arqos,
    ddr4_axi_arready,
    ddr4_axi_arregion,
    ddr4_axi_arsize,
    ddr4_axi_arvalid,
    ddr4_axi_awaddr,
    ddr4_axi_awburst,
    ddr4_axi_awcache,
    ddr4_axi_awid,
    ddr4_axi_awlen,
    ddr4_axi_awlock,
    ddr4_axi_awprot,
    ddr4_axi_awqos,
    ddr4_axi_awready,
    ddr4_axi_awregion,
    ddr4_axi_awsize,
    ddr4_axi_awvalid,
    ddr4_axi_bid,
    ddr4_axi_bready,
    ddr4_axi_bresp,
    ddr4_axi_bvalid,
    ddr4_axi_rdata,
    ddr4_axi_rid,
    ddr4_axi_rlast,
    ddr4_axi_rready,
    ddr4_axi_rresp,
    ddr4_axi_rvalid,
    ddr4_axi_wdata,
    ddr4_axi_wlast,
    ddr4_axi_wready,
    ddr4_axi_wstrb,
    ddr4_axi_wvalid,
    ddr4_clk,
    emio_gpio_i,
    emio_gpio_o,
    emio_gpio_t,
    fb_ctrl,
    fre_modfy_flag,
    gt_powergood,
    init_calib_complete,
    jesd_rx_err,
    led_test_0,
    mb_debug_sys_rst,
    mb_reset,
    mm2s_reset_n,
    nvme0_axi_araddr,
    nvme0_axi_arburst,
    nvme0_axi_arcache,
    nvme0_axi_arid,
    nvme0_axi_arlen,
    nvme0_axi_arlock,
    nvme0_axi_arprot,
    nvme0_axi_arqos,
    nvme0_axi_arready,
    nvme0_axi_arregion,
    nvme0_axi_arsize,
    nvme0_axi_arvalid,
    nvme0_axi_awaddr,
    nvme0_axi_awburst,
    nvme0_axi_awcache,
    nvme0_axi_awid,
    nvme0_axi_awlen,
    nvme0_axi_awlock,
    nvme0_axi_awprot,
    nvme0_axi_awqos,
    nvme0_axi_awready,
    nvme0_axi_awregion,
    nvme0_axi_awsize,
    nvme0_axi_awvalid,
    nvme0_axi_bid,
    nvme0_axi_bready,
    nvme0_axi_bresp,
    nvme0_axi_bvalid,
    nvme0_axi_lite_araddr,
    nvme0_axi_lite_arprot,
    nvme0_axi_lite_arready,
    nvme0_axi_lite_arvalid,
    nvme0_axi_lite_awaddr,
    nvme0_axi_lite_awprot,
    nvme0_axi_lite_awready,
    nvme0_axi_lite_awvalid,
    nvme0_axi_lite_bready,
    nvme0_axi_lite_bresp,
    nvme0_axi_lite_bvalid,
    nvme0_axi_lite_clk,
    nvme0_axi_lite_rdata,
    nvme0_axi_lite_rready,
    nvme0_axi_lite_rresp,
    nvme0_axi_lite_rstn,
    nvme0_axi_lite_rvalid,
    nvme0_axi_lite_wdata,
    nvme0_axi_lite_wready,
    nvme0_axi_lite_wstrb,
    nvme0_axi_lite_wvalid,
    nvme0_axi_rdata,
    nvme0_axi_rid,
    nvme0_axi_rlast,
    nvme0_axi_rready,
    nvme0_axi_rresp,
    nvme0_axi_rvalid,
    nvme0_axi_wdata,
    nvme0_axi_wlast,
    nvme0_axi_wready,
    nvme0_axi_wstrb,
    nvme0_axi_wvalid,
    nvme0_clk,
    nvme0_irq,
    nvme0_srst,
    orx_0_flag,
    orx_1_ctrl,
    orx_1_enable,
    orx_1_select,
    orx_3_enable,
    orx_3_select,
    orx_axis_tdata,
    orx_axis_tready,
    orx_axis_tuser,
    orx_axis_tvalid,
    peripheral_reset,
    pwr_orx_data,
    pwr_sts_flag,
    pwr_sts_infor,
    pwr_tx_data,
    qpll0_refclk_0,
    qpll1_refclk_0,
    rd_data,
    rd_vld,
    refclk_122m,
    rst_sync,
    rx_core_clk,
    rx_meter_point,
    rx_power_trigger,
    rx_sum_square,
    rx_sum_square_vld,
    rx_sync,
    rx_tx_enable,
    rxn_in_0,
    rxoutclk,
    rxp_in_0,
    s2mm_reset_n,
    srx_cfg_user,
    srx_cfg_vld,
    sysref,
    sysrst,
    ten_gb_axi_araddr,
    ten_gb_axi_arburst,
    ten_gb_axi_arcache,
    ten_gb_axi_arid,
    ten_gb_axi_arlen,
    ten_gb_axi_arlock,
    ten_gb_axi_arprot,
    ten_gb_axi_arqos,
    ten_gb_axi_arready,
    ten_gb_axi_arregion,
    ten_gb_axi_arsize,
    ten_gb_axi_arvalid,
    ten_gb_axi_awaddr,
    ten_gb_axi_awburst,
    ten_gb_axi_awcache,
    ten_gb_axi_awid,
    ten_gb_axi_awlen,
    ten_gb_axi_awlock,
    ten_gb_axi_awprot,
    ten_gb_axi_awqos,
    ten_gb_axi_awready,
    ten_gb_axi_awregion,
    ten_gb_axi_awsize,
    ten_gb_axi_awvalid,
    ten_gb_axi_bid,
    ten_gb_axi_bready,
    ten_gb_axi_bresp,
    ten_gb_axi_bvalid,
    ten_gb_axi_rdata,
    ten_gb_axi_rid,
    ten_gb_axi_rlast,
    ten_gb_axi_rready,
    ten_gb_axi_rresp,
    ten_gb_axi_rvalid,
    ten_gb_axi_wdata,
    ten_gb_axi_wlast,
    ten_gb_axi_wready,
    ten_gb_axi_wstrb,
    ten_gb_axi_wvalid,
    tx_core_clk,
    tx_data,
    tx_orx_map,
    tx_sync_0,
    tx_valid,
    txn_out_0,
    txoutclk,
    txp_out_0,
    uart1_rxd,
    wr_rd_data,
    wr_rd_vld);
  output [14:0]BRAM_PORTA_0_addr;
  output BRAM_PORTA_0_clk;
  output [31:0]BRAM_PORTA_0_din;
  input [31:0]BRAM_PORTA_0_dout;
  output BRAM_PORTA_0_en;
  output BRAM_PORTA_0_rst;
  output [3:0]BRAM_PORTA_0_we;
  output [127:0]M_AXIS_MM2S_tdata;
  output [15:0]M_AXIS_MM2S_tkeep;
  output M_AXIS_MM2S_tlast;
  input M_AXIS_MM2S_tready;
  output M_AXIS_MM2S_tvalid;
  input [127:0]S_AXIS_S2MM_tdata;
  input [15:0]S_AXIS_S2MM_tkeep;
  input S_AXIS_S2MM_tlast;
  output S_AXIS_S2MM_tready;
  input S_AXIS_S2MM_tvalid;
  input [48:0]axi_s_araddr;
  input [1:0]axi_s_arburst;
  input [3:0]axi_s_arcache;
  input [5:0]axi_s_arid;
  input [7:0]axi_s_arlen;
  input axi_s_arlock;
  input [2:0]axi_s_arprot;
  input [3:0]axi_s_arqos;
  output axi_s_arready;
  input [2:0]axi_s_arsize;
  input axi_s_aruser;
  input axi_s_arvalid;
  input [48:0]axi_s_awaddr;
  input [1:0]axi_s_awburst;
  input [3:0]axi_s_awcache;
  input [5:0]axi_s_awid;
  input [7:0]axi_s_awlen;
  input axi_s_awlock;
  input [2:0]axi_s_awprot;
  input [3:0]axi_s_awqos;
  output axi_s_awready;
  input [2:0]axi_s_awsize;
  input axi_s_awuser;
  input axi_s_awvalid;
  output [5:0]axi_s_bid;
  input axi_s_bready;
  output [1:0]axi_s_bresp;
  output axi_s_bvalid;
  output [127:0]axi_s_rdata;
  output [5:0]axi_s_rid;
  output axi_s_rlast;
  input axi_s_rready;
  output [1:0]axi_s_rresp;
  output axi_s_rvalid;
  input [127:0]axi_s_wdata;
  input axi_s_wlast;
  output axi_s_wready;
  input [15:0]axi_s_wstrb;
  input axi_s_wvalid;
  output c0_ddr4_act_n;
  output [16:0]c0_ddr4_adr;
  output [1:0]c0_ddr4_ba;
  output [0:0]c0_ddr4_bg;
  output [0:0]c0_ddr4_ck_c;
  output [0:0]c0_ddr4_ck_t;
  output [0:0]c0_ddr4_cke;
  output [0:0]c0_ddr4_cs_n;
  inout [3:0]c0_ddr4_dm_n;
  inout [31:0]c0_ddr4_dq;
  inout [3:0]c0_ddr4_dqs_c;
  inout [3:0]c0_ddr4_dqs_t;
  output [0:0]c0_ddr4_odt;
  output c0_ddr4_reset_n;
  input c0_sys_clk_n;
  input c0_sys_clk_p;
  input [127:0]cfr_axis_tdata;
  input cfr_axis_tlast;
  output cfr_axis_tready;
  input [31:0]cfr_axis_tuser;
  input cfr_axis_tvalid;
  output clk_122M;
  output clk_15M;
  output clk_1x_out;
  output clk_245M;
  output clk_491M;
  input cpll_refclk_0;
  output [0:0]ddr4_aresetn;
  input [63:0]ddr4_axi_araddr;
  input [1:0]ddr4_axi_arburst;
  input [3:0]ddr4_axi_arcache;
  input [3:0]ddr4_axi_arid;
  input [7:0]ddr4_axi_arlen;
  input [0:0]ddr4_axi_arlock;
  input [2:0]ddr4_axi_arprot;
  input [3:0]ddr4_axi_arqos;
  output ddr4_axi_arready;
  input [3:0]ddr4_axi_arregion;
  input [2:0]ddr4_axi_arsize;
  input ddr4_axi_arvalid;
  input [63:0]ddr4_axi_awaddr;
  input [1:0]ddr4_axi_awburst;
  input [3:0]ddr4_axi_awcache;
  input [3:0]ddr4_axi_awid;
  input [7:0]ddr4_axi_awlen;
  input [0:0]ddr4_axi_awlock;
  input [2:0]ddr4_axi_awprot;
  input [3:0]ddr4_axi_awqos;
  output ddr4_axi_awready;
  input [3:0]ddr4_axi_awregion;
  input [2:0]ddr4_axi_awsize;
  input ddr4_axi_awvalid;
  output [3:0]ddr4_axi_bid;
  input ddr4_axi_bready;
  output [1:0]ddr4_axi_bresp;
  output ddr4_axi_bvalid;
  output [255:0]ddr4_axi_rdata;
  output [3:0]ddr4_axi_rid;
  output ddr4_axi_rlast;
  input ddr4_axi_rready;
  output [1:0]ddr4_axi_rresp;
  output ddr4_axi_rvalid;
  input [255:0]ddr4_axi_wdata;
  input ddr4_axi_wlast;
  output ddr4_axi_wready;
  input [31:0]ddr4_axi_wstrb;
  input ddr4_axi_wvalid;
  output ddr4_clk;
  input [49:0]emio_gpio_i;
  output [49:0]emio_gpio_o;
  output [49:0]emio_gpio_t;
  output [2:0]fb_ctrl;
  input fre_modfy_flag;
  output gt_powergood;
  output init_calib_complete;
  output [16:0]jesd_rx_err;
  output [1:0]led_test_0;
  input mb_debug_sys_rst;
  output mb_reset;
  output mm2s_reset_n;
  input [63:0]nvme0_axi_araddr;
  input [1:0]nvme0_axi_arburst;
  input [3:0]nvme0_axi_arcache;
  input [3:0]nvme0_axi_arid;
  input [7:0]nvme0_axi_arlen;
  input [0:0]nvme0_axi_arlock;
  input [2:0]nvme0_axi_arprot;
  input [3:0]nvme0_axi_arqos;
  output nvme0_axi_arready;
  input [3:0]nvme0_axi_arregion;
  input [2:0]nvme0_axi_arsize;
  input nvme0_axi_arvalid;
  input [63:0]nvme0_axi_awaddr;
  input [1:0]nvme0_axi_awburst;
  input [3:0]nvme0_axi_awcache;
  input [3:0]nvme0_axi_awid;
  input [7:0]nvme0_axi_awlen;
  input [0:0]nvme0_axi_awlock;
  input [2:0]nvme0_axi_awprot;
  input [3:0]nvme0_axi_awqos;
  output nvme0_axi_awready;
  input [3:0]nvme0_axi_awregion;
  input [2:0]nvme0_axi_awsize;
  input nvme0_axi_awvalid;
  output [3:0]nvme0_axi_bid;
  input nvme0_axi_bready;
  output [1:0]nvme0_axi_bresp;
  output nvme0_axi_bvalid;
  output [31:0]nvme0_axi_lite_araddr;
  output [2:0]nvme0_axi_lite_arprot;
  input nvme0_axi_lite_arready;
  output nvme0_axi_lite_arvalid;
  output [31:0]nvme0_axi_lite_awaddr;
  output [2:0]nvme0_axi_lite_awprot;
  input nvme0_axi_lite_awready;
  output nvme0_axi_lite_awvalid;
  output nvme0_axi_lite_bready;
  input [1:0]nvme0_axi_lite_bresp;
  input nvme0_axi_lite_bvalid;
  output nvme0_axi_lite_clk;
  input [31:0]nvme0_axi_lite_rdata;
  output nvme0_axi_lite_rready;
  input [1:0]nvme0_axi_lite_rresp;
  output [0:0]nvme0_axi_lite_rstn;
  input nvme0_axi_lite_rvalid;
  output [31:0]nvme0_axi_lite_wdata;
  input nvme0_axi_lite_wready;
  output [3:0]nvme0_axi_lite_wstrb;
  output nvme0_axi_lite_wvalid;
  output [255:0]nvme0_axi_rdata;
  output [3:0]nvme0_axi_rid;
  output nvme0_axi_rlast;
  input nvme0_axi_rready;
  output [1:0]nvme0_axi_rresp;
  output nvme0_axi_rvalid;
  input [255:0]nvme0_axi_wdata;
  input nvme0_axi_wlast;
  output nvme0_axi_wready;
  input [31:0]nvme0_axi_wstrb;
  input nvme0_axi_wvalid;
  output nvme0_clk;
  input [0:0]nvme0_irq;
  output [0:0]nvme0_srst;
  input orx_0_flag;
  output orx_1_ctrl;
  output orx_1_enable;
  output orx_1_select;
  output orx_3_enable;
  output orx_3_select;
  output [63:0]orx_axis_tdata;
  input orx_axis_tready;
  output [7:0]orx_axis_tuser;
  output orx_axis_tvalid;
  output [0:2]peripheral_reset;
  output [31:0]pwr_orx_data;
  output pwr_sts_flag;
  output [7:0]pwr_sts_infor;
  output [127:0]pwr_tx_data;
  input qpll0_refclk_0;
  input qpll1_refclk_0;
  input [31:0]rd_data;
  input rd_vld;
  input refclk_122m;
  input rst_sync;
  input rx_core_clk;
  input [15:0]rx_meter_point;
  input rx_power_trigger;
  output [63:0]rx_sum_square;
  output rx_sum_square_vld;
  output rx_sync;
  input [7:0]rx_tx_enable;
  input [3:0]rxn_in_0;
  output rxoutclk;
  input [3:0]rxp_in_0;
  output s2mm_reset_n;
  output [7:0]srx_cfg_user;
  output [15:0]srx_cfg_vld;
  input sysref;
  input sysrst;
  input [63:0]ten_gb_axi_araddr;
  input [1:0]ten_gb_axi_arburst;
  input [3:0]ten_gb_axi_arcache;
  input [3:0]ten_gb_axi_arid;
  input [7:0]ten_gb_axi_arlen;
  input [0:0]ten_gb_axi_arlock;
  input [2:0]ten_gb_axi_arprot;
  input [3:0]ten_gb_axi_arqos;
  output ten_gb_axi_arready;
  input [3:0]ten_gb_axi_arregion;
  input [2:0]ten_gb_axi_arsize;
  input ten_gb_axi_arvalid;
  input [63:0]ten_gb_axi_awaddr;
  input [1:0]ten_gb_axi_awburst;
  input [3:0]ten_gb_axi_awcache;
  input [3:0]ten_gb_axi_awid;
  input [7:0]ten_gb_axi_awlen;
  input [0:0]ten_gb_axi_awlock;
  input [2:0]ten_gb_axi_awprot;
  input [3:0]ten_gb_axi_awqos;
  output ten_gb_axi_awready;
  input [3:0]ten_gb_axi_awregion;
  input [2:0]ten_gb_axi_awsize;
  input ten_gb_axi_awvalid;
  output [3:0]ten_gb_axi_bid;
  input ten_gb_axi_bready;
  output [1:0]ten_gb_axi_bresp;
  output ten_gb_axi_bvalid;
  output [63:0]ten_gb_axi_rdata;
  output [3:0]ten_gb_axi_rid;
  output ten_gb_axi_rlast;
  input ten_gb_axi_rready;
  output [1:0]ten_gb_axi_rresp;
  output ten_gb_axi_rvalid;
  input [63:0]ten_gb_axi_wdata;
  input ten_gb_axi_wlast;
  output ten_gb_axi_wready;
  input [7:0]ten_gb_axi_wstrb;
  input ten_gb_axi_wvalid;
  input tx_core_clk;
  output [127:0]tx_data;
  input [7:0]tx_orx_map;
  input tx_sync_0;
  output tx_valid;
  output [3:0]txn_out_0;
  output txoutclk;
  output [3:0]txp_out_0;
  input uart1_rxd;
  output [42:0]wr_rd_data;
  output wr_rd_vld;

  wire [14:0]BRAM_PORTA_0_addr;
  wire BRAM_PORTA_0_clk;
  wire [31:0]BRAM_PORTA_0_din;
  wire [31:0]BRAM_PORTA_0_dout;
  wire BRAM_PORTA_0_en;
  wire BRAM_PORTA_0_rst;
  wire [3:0]BRAM_PORTA_0_we;
  wire [127:0]M_AXIS_MM2S_tdata;
  wire [15:0]M_AXIS_MM2S_tkeep;
  wire M_AXIS_MM2S_tlast;
  wire M_AXIS_MM2S_tready;
  wire M_AXIS_MM2S_tvalid;
  wire [127:0]S_AXIS_S2MM_tdata;
  wire [15:0]S_AXIS_S2MM_tkeep;
  wire S_AXIS_S2MM_tlast;
  wire S_AXIS_S2MM_tready;
  wire S_AXIS_S2MM_tvalid;
  wire [48:0]axi_s_araddr;
  wire [1:0]axi_s_arburst;
  wire [3:0]axi_s_arcache;
  wire [5:0]axi_s_arid;
  wire [7:0]axi_s_arlen;
  wire axi_s_arlock;
  wire [2:0]axi_s_arprot;
  wire [3:0]axi_s_arqos;
  wire axi_s_arready;
  wire [2:0]axi_s_arsize;
  wire axi_s_aruser;
  wire axi_s_arvalid;
  wire [48:0]axi_s_awaddr;
  wire [1:0]axi_s_awburst;
  wire [3:0]axi_s_awcache;
  wire [5:0]axi_s_awid;
  wire [7:0]axi_s_awlen;
  wire axi_s_awlock;
  wire [2:0]axi_s_awprot;
  wire [3:0]axi_s_awqos;
  wire axi_s_awready;
  wire [2:0]axi_s_awsize;
  wire axi_s_awuser;
  wire axi_s_awvalid;
  wire [5:0]axi_s_bid;
  wire axi_s_bready;
  wire [1:0]axi_s_bresp;
  wire axi_s_bvalid;
  wire [127:0]axi_s_rdata;
  wire [5:0]axi_s_rid;
  wire axi_s_rlast;
  wire axi_s_rready;
  wire [1:0]axi_s_rresp;
  wire axi_s_rvalid;
  wire [127:0]axi_s_wdata;
  wire axi_s_wlast;
  wire axi_s_wready;
  wire [15:0]axi_s_wstrb;
  wire axi_s_wvalid;
  wire c0_ddr4_act_n;
  wire [16:0]c0_ddr4_adr;
  wire [1:0]c0_ddr4_ba;
  wire [0:0]c0_ddr4_bg;
  wire [0:0]c0_ddr4_ck_c;
  wire [0:0]c0_ddr4_ck_t;
  wire [0:0]c0_ddr4_cke;
  wire [0:0]c0_ddr4_cs_n;
  wire [3:0]c0_ddr4_dm_n;
  wire [31:0]c0_ddr4_dq;
  wire [3:0]c0_ddr4_dqs_c;
  wire [3:0]c0_ddr4_dqs_t;
  wire [0:0]c0_ddr4_odt;
  wire c0_ddr4_reset_n;
  wire c0_sys_clk_n;
  wire c0_sys_clk_p;
  wire [127:0]cfr_axis_tdata;
  wire cfr_axis_tlast;
  wire cfr_axis_tready;
  wire [31:0]cfr_axis_tuser;
  wire cfr_axis_tvalid;
  wire clk_122M;
  wire clk_15M;
  wire clk_1x_out;
  wire clk_245M;
  wire clk_491M;
  wire cpll_refclk_0;
  wire [0:0]ddr4_aresetn;
  wire [63:0]ddr4_axi_araddr;
  wire [1:0]ddr4_axi_arburst;
  wire [3:0]ddr4_axi_arcache;
  wire [3:0]ddr4_axi_arid;
  wire [7:0]ddr4_axi_arlen;
  wire [0:0]ddr4_axi_arlock;
  wire [2:0]ddr4_axi_arprot;
  wire [3:0]ddr4_axi_arqos;
  wire ddr4_axi_arready;
  wire [3:0]ddr4_axi_arregion;
  wire [2:0]ddr4_axi_arsize;
  wire ddr4_axi_arvalid;
  wire [63:0]ddr4_axi_awaddr;
  wire [1:0]ddr4_axi_awburst;
  wire [3:0]ddr4_axi_awcache;
  wire [3:0]ddr4_axi_awid;
  wire [7:0]ddr4_axi_awlen;
  wire [0:0]ddr4_axi_awlock;
  wire [2:0]ddr4_axi_awprot;
  wire [3:0]ddr4_axi_awqos;
  wire ddr4_axi_awready;
  wire [3:0]ddr4_axi_awregion;
  wire [2:0]ddr4_axi_awsize;
  wire ddr4_axi_awvalid;
  wire [3:0]ddr4_axi_bid;
  wire ddr4_axi_bready;
  wire [1:0]ddr4_axi_bresp;
  wire ddr4_axi_bvalid;
  wire [255:0]ddr4_axi_rdata;
  wire [3:0]ddr4_axi_rid;
  wire ddr4_axi_rlast;
  wire ddr4_axi_rready;
  wire [1:0]ddr4_axi_rresp;
  wire ddr4_axi_rvalid;
  wire [255:0]ddr4_axi_wdata;
  wire ddr4_axi_wlast;
  wire ddr4_axi_wready;
  wire [31:0]ddr4_axi_wstrb;
  wire ddr4_axi_wvalid;
  wire ddr4_clk;
  wire [49:0]emio_gpio_i;
  wire [49:0]emio_gpio_o;
  wire [49:0]emio_gpio_t;
  wire [2:0]fb_ctrl;
  wire fre_modfy_flag;
  wire gt_powergood;
  wire init_calib_complete;
  wire [16:0]jesd_rx_err;
  wire [1:0]led_test_0;
  wire mb_debug_sys_rst;
  wire mb_reset;
  wire mm2s_reset_n;
  wire [63:0]nvme0_axi_araddr;
  wire [1:0]nvme0_axi_arburst;
  wire [3:0]nvme0_axi_arcache;
  wire [3:0]nvme0_axi_arid;
  wire [7:0]nvme0_axi_arlen;
  wire [0:0]nvme0_axi_arlock;
  wire [2:0]nvme0_axi_arprot;
  wire [3:0]nvme0_axi_arqos;
  wire nvme0_axi_arready;
  wire [3:0]nvme0_axi_arregion;
  wire [2:0]nvme0_axi_arsize;
  wire nvme0_axi_arvalid;
  wire [63:0]nvme0_axi_awaddr;
  wire [1:0]nvme0_axi_awburst;
  wire [3:0]nvme0_axi_awcache;
  wire [3:0]nvme0_axi_awid;
  wire [7:0]nvme0_axi_awlen;
  wire [0:0]nvme0_axi_awlock;
  wire [2:0]nvme0_axi_awprot;
  wire [3:0]nvme0_axi_awqos;
  wire nvme0_axi_awready;
  wire [3:0]nvme0_axi_awregion;
  wire [2:0]nvme0_axi_awsize;
  wire nvme0_axi_awvalid;
  wire [3:0]nvme0_axi_bid;
  wire nvme0_axi_bready;
  wire [1:0]nvme0_axi_bresp;
  wire nvme0_axi_bvalid;
  wire [31:0]nvme0_axi_lite_araddr;
  wire [2:0]nvme0_axi_lite_arprot;
  wire nvme0_axi_lite_arready;
  wire nvme0_axi_lite_arvalid;
  wire [31:0]nvme0_axi_lite_awaddr;
  wire [2:0]nvme0_axi_lite_awprot;
  wire nvme0_axi_lite_awready;
  wire nvme0_axi_lite_awvalid;
  wire nvme0_axi_lite_bready;
  wire [1:0]nvme0_axi_lite_bresp;
  wire nvme0_axi_lite_bvalid;
  wire nvme0_axi_lite_clk;
  wire [31:0]nvme0_axi_lite_rdata;
  wire nvme0_axi_lite_rready;
  wire [1:0]nvme0_axi_lite_rresp;
  wire [0:0]nvme0_axi_lite_rstn;
  wire nvme0_axi_lite_rvalid;
  wire [31:0]nvme0_axi_lite_wdata;
  wire nvme0_axi_lite_wready;
  wire [3:0]nvme0_axi_lite_wstrb;
  wire nvme0_axi_lite_wvalid;
  wire [255:0]nvme0_axi_rdata;
  wire [3:0]nvme0_axi_rid;
  wire nvme0_axi_rlast;
  wire nvme0_axi_rready;
  wire [1:0]nvme0_axi_rresp;
  wire nvme0_axi_rvalid;
  wire [255:0]nvme0_axi_wdata;
  wire nvme0_axi_wlast;
  wire nvme0_axi_wready;
  wire [31:0]nvme0_axi_wstrb;
  wire nvme0_axi_wvalid;
  wire nvme0_clk;
  wire [0:0]nvme0_irq;
  wire [0:0]nvme0_srst;
  wire orx_0_flag;
  wire orx_1_ctrl;
  wire orx_1_enable;
  wire orx_1_select;
  wire orx_3_enable;
  wire orx_3_select;
  wire [63:0]orx_axis_tdata;
  wire orx_axis_tready;
  wire [7:0]orx_axis_tuser;
  wire orx_axis_tvalid;
  wire [0:2]peripheral_reset;
  wire [31:0]pwr_orx_data;
  wire pwr_sts_flag;
  wire [7:0]pwr_sts_infor;
  wire [127:0]pwr_tx_data;
  wire qpll0_refclk_0;
  wire qpll1_refclk_0;
  wire [31:0]rd_data;
  wire rd_vld;
  wire refclk_122m;
  wire rst_sync;
  wire rx_core_clk;
  wire [15:0]rx_meter_point;
  wire rx_power_trigger;
  wire [63:0]rx_sum_square;
  wire rx_sum_square_vld;
  wire rx_sync;
  wire [7:0]rx_tx_enable;
  wire [3:0]rxn_in_0;
  wire rxoutclk;
  wire [3:0]rxp_in_0;
  wire s2mm_reset_n;
  wire [7:0]srx_cfg_user;
  wire [15:0]srx_cfg_vld;
  wire sysref;
  wire sysrst;
  wire [63:0]ten_gb_axi_araddr;
  wire [1:0]ten_gb_axi_arburst;
  wire [3:0]ten_gb_axi_arcache;
  wire [3:0]ten_gb_axi_arid;
  wire [7:0]ten_gb_axi_arlen;
  wire [0:0]ten_gb_axi_arlock;
  wire [2:0]ten_gb_axi_arprot;
  wire [3:0]ten_gb_axi_arqos;
  wire ten_gb_axi_arready;
  wire [3:0]ten_gb_axi_arregion;
  wire [2:0]ten_gb_axi_arsize;
  wire ten_gb_axi_arvalid;
  wire [63:0]ten_gb_axi_awaddr;
  wire [1:0]ten_gb_axi_awburst;
  wire [3:0]ten_gb_axi_awcache;
  wire [3:0]ten_gb_axi_awid;
  wire [7:0]ten_gb_axi_awlen;
  wire [0:0]ten_gb_axi_awlock;
  wire [2:0]ten_gb_axi_awprot;
  wire [3:0]ten_gb_axi_awqos;
  wire ten_gb_axi_awready;
  wire [3:0]ten_gb_axi_awregion;
  wire [2:0]ten_gb_axi_awsize;
  wire ten_gb_axi_awvalid;
  wire [3:0]ten_gb_axi_bid;
  wire ten_gb_axi_bready;
  wire [1:0]ten_gb_axi_bresp;
  wire ten_gb_axi_bvalid;
  wire [63:0]ten_gb_axi_rdata;
  wire [3:0]ten_gb_axi_rid;
  wire ten_gb_axi_rlast;
  wire ten_gb_axi_rready;
  wire [1:0]ten_gb_axi_rresp;
  wire ten_gb_axi_rvalid;
  wire [63:0]ten_gb_axi_wdata;
  wire ten_gb_axi_wlast;
  wire ten_gb_axi_wready;
  wire [7:0]ten_gb_axi_wstrb;
  wire ten_gb_axi_wvalid;
  wire tx_core_clk;
  wire [127:0]tx_data;
  wire [7:0]tx_orx_map;
  wire tx_sync_0;
  wire tx_valid;
  wire [3:0]txn_out_0;
  wire txoutclk;
  wire [3:0]txp_out_0;
  wire uart1_rxd;
  wire [42:0]wr_rd_data;
  wire wr_rd_vld;

  dpd_jesd dpd_jesd_i
       (.BRAM_PORTA_0_addr(BRAM_PORTA_0_addr),
        .BRAM_PORTA_0_clk(BRAM_PORTA_0_clk),
        .BRAM_PORTA_0_din(BRAM_PORTA_0_din),
        .BRAM_PORTA_0_dout(BRAM_PORTA_0_dout),
        .BRAM_PORTA_0_en(BRAM_PORTA_0_en),
        .BRAM_PORTA_0_rst(BRAM_PORTA_0_rst),
        .BRAM_PORTA_0_we(BRAM_PORTA_0_we),
        .M_AXIS_MM2S_tdata(M_AXIS_MM2S_tdata),
        .M_AXIS_MM2S_tkeep(M_AXIS_MM2S_tkeep),
        .M_AXIS_MM2S_tlast(M_AXIS_MM2S_tlast),
        .M_AXIS_MM2S_tready(M_AXIS_MM2S_tready),
        .M_AXIS_MM2S_tvalid(M_AXIS_MM2S_tvalid),
        .S_AXIS_S2MM_tdata(S_AXIS_S2MM_tdata),
        .S_AXIS_S2MM_tkeep(S_AXIS_S2MM_tkeep),
        .S_AXIS_S2MM_tlast(S_AXIS_S2MM_tlast),
        .S_AXIS_S2MM_tready(S_AXIS_S2MM_tready),
        .S_AXIS_S2MM_tvalid(S_AXIS_S2MM_tvalid),
        .axi_s_araddr(axi_s_araddr),
        .axi_s_arburst(axi_s_arburst),
        .axi_s_arcache(axi_s_arcache),
        .axi_s_arid(axi_s_arid),
        .axi_s_arlen(axi_s_arlen),
        .axi_s_arlock(axi_s_arlock),
        .axi_s_arprot(axi_s_arprot),
        .axi_s_arqos(axi_s_arqos),
        .axi_s_arready(axi_s_arready),
        .axi_s_arsize(axi_s_arsize),
        .axi_s_aruser(axi_s_aruser),
        .axi_s_arvalid(axi_s_arvalid),
        .axi_s_awaddr(axi_s_awaddr),
        .axi_s_awburst(axi_s_awburst),
        .axi_s_awcache(axi_s_awcache),
        .axi_s_awid(axi_s_awid),
        .axi_s_awlen(axi_s_awlen),
        .axi_s_awlock(axi_s_awlock),
        .axi_s_awprot(axi_s_awprot),
        .axi_s_awqos(axi_s_awqos),
        .axi_s_awready(axi_s_awready),
        .axi_s_awsize(axi_s_awsize),
        .axi_s_awuser(axi_s_awuser),
        .axi_s_awvalid(axi_s_awvalid),
        .axi_s_bid(axi_s_bid),
        .axi_s_bready(axi_s_bready),
        .axi_s_bresp(axi_s_bresp),
        .axi_s_bvalid(axi_s_bvalid),
        .axi_s_rdata(axi_s_rdata),
        .axi_s_rid(axi_s_rid),
        .axi_s_rlast(axi_s_rlast),
        .axi_s_rready(axi_s_rready),
        .axi_s_rresp(axi_s_rresp),
        .axi_s_rvalid(axi_s_rvalid),
        .axi_s_wdata(axi_s_wdata),
        .axi_s_wlast(axi_s_wlast),
        .axi_s_wready(axi_s_wready),
        .axi_s_wstrb(axi_s_wstrb),
        .axi_s_wvalid(axi_s_wvalid),
        .c0_ddr4_act_n(c0_ddr4_act_n),
        .c0_ddr4_adr(c0_ddr4_adr),
        .c0_ddr4_ba(c0_ddr4_ba),
        .c0_ddr4_bg(c0_ddr4_bg),
        .c0_ddr4_ck_c(c0_ddr4_ck_c),
        .c0_ddr4_ck_t(c0_ddr4_ck_t),
        .c0_ddr4_cke(c0_ddr4_cke),
        .c0_ddr4_cs_n(c0_ddr4_cs_n),
        .c0_ddr4_dm_n(c0_ddr4_dm_n),
        .c0_ddr4_dq(c0_ddr4_dq),
        .c0_ddr4_dqs_c(c0_ddr4_dqs_c),
        .c0_ddr4_dqs_t(c0_ddr4_dqs_t),
        .c0_ddr4_odt(c0_ddr4_odt),
        .c0_ddr4_reset_n(c0_ddr4_reset_n),
        .c0_sys_clk_n(c0_sys_clk_n),
        .c0_sys_clk_p(c0_sys_clk_p),
        .cfr_axis_tdata(cfr_axis_tdata),
        .cfr_axis_tlast(cfr_axis_tlast),
        .cfr_axis_tready(cfr_axis_tready),
        .cfr_axis_tuser(cfr_axis_tuser),
        .cfr_axis_tvalid(cfr_axis_tvalid),
        .clk_122M(clk_122M),
        .clk_15M(clk_15M),
        .clk_1x_out(clk_1x_out),
        .clk_245M(clk_245M),
        .clk_491M(clk_491M),
        .cpll_refclk_0(cpll_refclk_0),
        .ddr4_aresetn(ddr4_aresetn),
        .ddr4_axi_araddr(ddr4_axi_araddr),
        .ddr4_axi_arburst(ddr4_axi_arburst),
        .ddr4_axi_arcache(ddr4_axi_arcache),
        .ddr4_axi_arid(ddr4_axi_arid),
        .ddr4_axi_arlen(ddr4_axi_arlen),
        .ddr4_axi_arlock(ddr4_axi_arlock),
        .ddr4_axi_arprot(ddr4_axi_arprot),
        .ddr4_axi_arqos(ddr4_axi_arqos),
        .ddr4_axi_arready(ddr4_axi_arready),
        .ddr4_axi_arregion(ddr4_axi_arregion),
        .ddr4_axi_arsize(ddr4_axi_arsize),
        .ddr4_axi_arvalid(ddr4_axi_arvalid),
        .ddr4_axi_awaddr(ddr4_axi_awaddr),
        .ddr4_axi_awburst(ddr4_axi_awburst),
        .ddr4_axi_awcache(ddr4_axi_awcache),
        .ddr4_axi_awid(ddr4_axi_awid),
        .ddr4_axi_awlen(ddr4_axi_awlen),
        .ddr4_axi_awlock(ddr4_axi_awlock),
        .ddr4_axi_awprot(ddr4_axi_awprot),
        .ddr4_axi_awqos(ddr4_axi_awqos),
        .ddr4_axi_awready(ddr4_axi_awready),
        .ddr4_axi_awregion(ddr4_axi_awregion),
        .ddr4_axi_awsize(ddr4_axi_awsize),
        .ddr4_axi_awvalid(ddr4_axi_awvalid),
        .ddr4_axi_bid(ddr4_axi_bid),
        .ddr4_axi_bready(ddr4_axi_bready),
        .ddr4_axi_bresp(ddr4_axi_bresp),
        .ddr4_axi_bvalid(ddr4_axi_bvalid),
        .ddr4_axi_rdata(ddr4_axi_rdata),
        .ddr4_axi_rid(ddr4_axi_rid),
        .ddr4_axi_rlast(ddr4_axi_rlast),
        .ddr4_axi_rready(ddr4_axi_rready),
        .ddr4_axi_rresp(ddr4_axi_rresp),
        .ddr4_axi_rvalid(ddr4_axi_rvalid),
        .ddr4_axi_wdata(ddr4_axi_wdata),
        .ddr4_axi_wlast(ddr4_axi_wlast),
        .ddr4_axi_wready(ddr4_axi_wready),
        .ddr4_axi_wstrb(ddr4_axi_wstrb),
        .ddr4_axi_wvalid(ddr4_axi_wvalid),
        .ddr4_clk(ddr4_clk),
        .emio_gpio_i(emio_gpio_i),
        .emio_gpio_o(emio_gpio_o),
        .emio_gpio_t(emio_gpio_t),
        .fb_ctrl(fb_ctrl),
        .fre_modfy_flag(fre_modfy_flag),
        .gt_powergood(gt_powergood),
        .init_calib_complete(init_calib_complete),
        .jesd_rx_err(jesd_rx_err),
        .led_test_0(led_test_0),
        .mb_debug_sys_rst(mb_debug_sys_rst),
        .mb_reset(mb_reset),
        .mm2s_reset_n(mm2s_reset_n),
        .nvme0_axi_araddr(nvme0_axi_araddr),
        .nvme0_axi_arburst(nvme0_axi_arburst),
        .nvme0_axi_arcache(nvme0_axi_arcache),
        .nvme0_axi_arid(nvme0_axi_arid),
        .nvme0_axi_arlen(nvme0_axi_arlen),
        .nvme0_axi_arlock(nvme0_axi_arlock),
        .nvme0_axi_arprot(nvme0_axi_arprot),
        .nvme0_axi_arqos(nvme0_axi_arqos),
        .nvme0_axi_arready(nvme0_axi_arready),
        .nvme0_axi_arregion(nvme0_axi_arregion),
        .nvme0_axi_arsize(nvme0_axi_arsize),
        .nvme0_axi_arvalid(nvme0_axi_arvalid),
        .nvme0_axi_awaddr(nvme0_axi_awaddr),
        .nvme0_axi_awburst(nvme0_axi_awburst),
        .nvme0_axi_awcache(nvme0_axi_awcache),
        .nvme0_axi_awid(nvme0_axi_awid),
        .nvme0_axi_awlen(nvme0_axi_awlen),
        .nvme0_axi_awlock(nvme0_axi_awlock),
        .nvme0_axi_awprot(nvme0_axi_awprot),
        .nvme0_axi_awqos(nvme0_axi_awqos),
        .nvme0_axi_awready(nvme0_axi_awready),
        .nvme0_axi_awregion(nvme0_axi_awregion),
        .nvme0_axi_awsize(nvme0_axi_awsize),
        .nvme0_axi_awvalid(nvme0_axi_awvalid),
        .nvme0_axi_bid(nvme0_axi_bid),
        .nvme0_axi_bready(nvme0_axi_bready),
        .nvme0_axi_bresp(nvme0_axi_bresp),
        .nvme0_axi_bvalid(nvme0_axi_bvalid),
        .nvme0_axi_lite_araddr(nvme0_axi_lite_araddr),
        .nvme0_axi_lite_arprot(nvme0_axi_lite_arprot),
        .nvme0_axi_lite_arready(nvme0_axi_lite_arready),
        .nvme0_axi_lite_arvalid(nvme0_axi_lite_arvalid),
        .nvme0_axi_lite_awaddr(nvme0_axi_lite_awaddr),
        .nvme0_axi_lite_awprot(nvme0_axi_lite_awprot),
        .nvme0_axi_lite_awready(nvme0_axi_lite_awready),
        .nvme0_axi_lite_awvalid(nvme0_axi_lite_awvalid),
        .nvme0_axi_lite_bready(nvme0_axi_lite_bready),
        .nvme0_axi_lite_bresp(nvme0_axi_lite_bresp),
        .nvme0_axi_lite_bvalid(nvme0_axi_lite_bvalid),
        .nvme0_axi_lite_clk(nvme0_axi_lite_clk),
        .nvme0_axi_lite_rdata(nvme0_axi_lite_rdata),
        .nvme0_axi_lite_rready(nvme0_axi_lite_rready),
        .nvme0_axi_lite_rresp(nvme0_axi_lite_rresp),
        .nvme0_axi_lite_rstn(nvme0_axi_lite_rstn),
        .nvme0_axi_lite_rvalid(nvme0_axi_lite_rvalid),
        .nvme0_axi_lite_wdata(nvme0_axi_lite_wdata),
        .nvme0_axi_lite_wready(nvme0_axi_lite_wready),
        .nvme0_axi_lite_wstrb(nvme0_axi_lite_wstrb),
        .nvme0_axi_lite_wvalid(nvme0_axi_lite_wvalid),
        .nvme0_axi_rdata(nvme0_axi_rdata),
        .nvme0_axi_rid(nvme0_axi_rid),
        .nvme0_axi_rlast(nvme0_axi_rlast),
        .nvme0_axi_rready(nvme0_axi_rready),
        .nvme0_axi_rresp(nvme0_axi_rresp),
        .nvme0_axi_rvalid(nvme0_axi_rvalid),
        .nvme0_axi_wdata(nvme0_axi_wdata),
        .nvme0_axi_wlast(nvme0_axi_wlast),
        .nvme0_axi_wready(nvme0_axi_wready),
        .nvme0_axi_wstrb(nvme0_axi_wstrb),
        .nvme0_axi_wvalid(nvme0_axi_wvalid),
        .nvme0_clk(nvme0_clk),
        .nvme0_irq(nvme0_irq),
        .nvme0_srst(nvme0_srst),
        .orx_0_flag(orx_0_flag),
        .orx_1_ctrl(orx_1_ctrl),
        .orx_1_enable(orx_1_enable),
        .orx_1_select(orx_1_select),
        .orx_3_enable(orx_3_enable),
        .orx_3_select(orx_3_select),
        .orx_axis_tdata(orx_axis_tdata),
        .orx_axis_tready(orx_axis_tready),
        .orx_axis_tuser(orx_axis_tuser),
        .orx_axis_tvalid(orx_axis_tvalid),
        .peripheral_reset(peripheral_reset),
        .pwr_orx_data(pwr_orx_data),
        .pwr_sts_flag(pwr_sts_flag),
        .pwr_sts_infor(pwr_sts_infor),
        .pwr_tx_data(pwr_tx_data),
        .qpll0_refclk_0(qpll0_refclk_0),
        .qpll1_refclk_0(qpll1_refclk_0),
        .rd_data(rd_data),
        .rd_vld(rd_vld),
        .refclk_122m(refclk_122m),
        .rst_sync(rst_sync),
        .rx_core_clk(rx_core_clk),
        .rx_meter_point(rx_meter_point),
        .rx_power_trigger(rx_power_trigger),
        .rx_sum_square(rx_sum_square),
        .rx_sum_square_vld(rx_sum_square_vld),
        .rx_sync(rx_sync),
        .rx_tx_enable(rx_tx_enable),
        .rxn_in_0(rxn_in_0),
        .rxoutclk(rxoutclk),
        .rxp_in_0(rxp_in_0),
        .s2mm_reset_n(s2mm_reset_n),
        .srx_cfg_user(srx_cfg_user),
        .srx_cfg_vld(srx_cfg_vld),
        .sysref(sysref),
        .sysrst(sysrst),
        .ten_gb_axi_araddr(ten_gb_axi_araddr),
        .ten_gb_axi_arburst(ten_gb_axi_arburst),
        .ten_gb_axi_arcache(ten_gb_axi_arcache),
        .ten_gb_axi_arid(ten_gb_axi_arid),
        .ten_gb_axi_arlen(ten_gb_axi_arlen),
        .ten_gb_axi_arlock(ten_gb_axi_arlock),
        .ten_gb_axi_arprot(ten_gb_axi_arprot),
        .ten_gb_axi_arqos(ten_gb_axi_arqos),
        .ten_gb_axi_arready(ten_gb_axi_arready),
        .ten_gb_axi_arregion(ten_gb_axi_arregion),
        .ten_gb_axi_arsize(ten_gb_axi_arsize),
        .ten_gb_axi_arvalid(ten_gb_axi_arvalid),
        .ten_gb_axi_awaddr(ten_gb_axi_awaddr),
        .ten_gb_axi_awburst(ten_gb_axi_awburst),
        .ten_gb_axi_awcache(ten_gb_axi_awcache),
        .ten_gb_axi_awid(ten_gb_axi_awid),
        .ten_gb_axi_awlen(ten_gb_axi_awlen),
        .ten_gb_axi_awlock(ten_gb_axi_awlock),
        .ten_gb_axi_awprot(ten_gb_axi_awprot),
        .ten_gb_axi_awqos(ten_gb_axi_awqos),
        .ten_gb_axi_awready(ten_gb_axi_awready),
        .ten_gb_axi_awregion(ten_gb_axi_awregion),
        .ten_gb_axi_awsize(ten_gb_axi_awsize),
        .ten_gb_axi_awvalid(ten_gb_axi_awvalid),
        .ten_gb_axi_bid(ten_gb_axi_bid),
        .ten_gb_axi_bready(ten_gb_axi_bready),
        .ten_gb_axi_bresp(ten_gb_axi_bresp),
        .ten_gb_axi_bvalid(ten_gb_axi_bvalid),
        .ten_gb_axi_rdata(ten_gb_axi_rdata),
        .ten_gb_axi_rid(ten_gb_axi_rid),
        .ten_gb_axi_rlast(ten_gb_axi_rlast),
        .ten_gb_axi_rready(ten_gb_axi_rready),
        .ten_gb_axi_rresp(ten_gb_axi_rresp),
        .ten_gb_axi_rvalid(ten_gb_axi_rvalid),
        .ten_gb_axi_wdata(ten_gb_axi_wdata),
        .ten_gb_axi_wlast(ten_gb_axi_wlast),
        .ten_gb_axi_wready(ten_gb_axi_wready),
        .ten_gb_axi_wstrb(ten_gb_axi_wstrb),
        .ten_gb_axi_wvalid(ten_gb_axi_wvalid),
        .tx_core_clk(tx_core_clk),
        .tx_data(tx_data),
        .tx_orx_map(tx_orx_map),
        .tx_sync_0(tx_sync_0),
        .tx_valid(tx_valid),
        .txn_out_0(txn_out_0),
        .txoutclk(txoutclk),
        .txp_out_0(txp_out_0),
        .uart1_rxd(uart1_rxd),
        .wr_rd_data(wr_rd_data),
        .wr_rd_vld(wr_rd_vld));
endmodule
