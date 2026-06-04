//Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
//Date        : Fri Mar 27 10:35:05 2026
//Host        : DESKTOP-I7GOOLL running 64-bit major release  (build 9200)
//Command     : generate_target dpd_jesd.bd
//Design      : dpd_jesd
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module clk_rst_imp_1VPNNH4
   (aux_reset_in,
    clk_122M,
    clk_15M,
    clk_1x_out,
    clk_245M,
    clk_491M,
    clk_in1,
    interconnect_aresetn,
    interconnect_aresetn1,
    mb_debug_sys_rst,
    mb_reset,
    nvme0_axi_lite_clk,
    nvme0_axi_lite_rstn,
    nvme0_clk,
    nvme0_srst,
    peripheral_aresetn,
    peripheral_aresetn1,
    peripheral_aresetn2,
    peripheral_reset,
    refclk_122m,
    sysrst);
  input aux_reset_in;
  output clk_122M;
  output clk_15M;
  output clk_1x_out;
  output clk_245M;
  output clk_491M;
  input clk_in1;
  output [0:0]interconnect_aresetn;
  output [0:0]interconnect_aresetn1;
  input mb_debug_sys_rst;
  output mb_reset;
  output nvme0_axi_lite_clk;
  output [0:0]nvme0_axi_lite_rstn;
  output nvme0_clk;
  output [0:0]nvme0_srst;
  output [0:0]peripheral_aresetn;
  output [0:0]peripheral_aresetn1;
  output [0:0]peripheral_aresetn2;
  output [0:2]peripheral_reset;
  input refclk_122m;
  input sysrst;

  wire clk_in1_0_1;
  wire clk_wiz_0_clk_1x_out;
  wire clk_wiz_0_clk_out4;
  wire clk_wiz_0_clk_out5;
  wire clk_wiz_0_clk_srst_out;
  wire clk_wiz_0_locked;
  wire clk_wiz_1_clk_122M;
  wire clk_wiz_1_clk_15M;
  wire clk_wiz_1_clk_245M;
  wire clk_wiz_1_clk_491M;
  wire mb_debug_sys_rst_0_1;
  wire proc_sys_reset_0_mb_reset;
  wire [0:0]proc_sys_reset_0_peripheral_aresetn;
  wire [0:0]proc_sys_reset_0_peripheral_reset;
  wire [0:2]proc_sys_reset_0_peripheral_reset1;
  wire [0:0]proc_sys_reset_1_interconnect_aresetn;
  wire [0:0]proc_sys_reset_1_peripheral_aresetn;
  wire [0:0]proc_sys_reset_2_peripheral_aresetn;
  wire [0:0]proc_sys_reset_3_peripheral_reset;
  wire reset_0_1;
  wire [0:0]rst_clk_rst_200M_peripheral_aresetn;
  wire zynq_ultra_ps_e_0_pl_clk0;
  wire zynq_ultra_ps_e_0_pl_resetn0;

  assign clk_122M = clk_wiz_1_clk_122M;
  assign clk_15M = clk_wiz_1_clk_15M;
  assign clk_1x_out = clk_wiz_0_clk_1x_out;
  assign clk_245M = clk_wiz_1_clk_245M;
  assign clk_491M = clk_wiz_1_clk_491M;
  assign clk_in1_0_1 = refclk_122m;
  assign interconnect_aresetn[0] = proc_sys_reset_0_peripheral_reset;
  assign interconnect_aresetn1[0] = proc_sys_reset_1_interconnect_aresetn;
  assign mb_debug_sys_rst_0_1 = mb_debug_sys_rst;
  assign mb_reset = proc_sys_reset_0_mb_reset;
  assign nvme0_axi_lite_clk = clk_wiz_0_clk_out4;
  assign nvme0_axi_lite_rstn[0] = proc_sys_reset_2_peripheral_aresetn;
  assign nvme0_clk = clk_wiz_0_clk_out5;
  assign nvme0_srst[0] = proc_sys_reset_3_peripheral_reset;
  assign peripheral_aresetn[0] = proc_sys_reset_0_peripheral_aresetn;
  assign peripheral_aresetn1[0] = proc_sys_reset_1_peripheral_aresetn;
  assign peripheral_aresetn2[0] = rst_clk_rst_200M_peripheral_aresetn;
  assign peripheral_reset[0:2] = proc_sys_reset_0_peripheral_reset1;
  assign reset_0_1 = sysrst;
  assign zynq_ultra_ps_e_0_pl_clk0 = clk_in1;
  assign zynq_ultra_ps_e_0_pl_resetn0 = aux_reset_in;
  dpd_jesd_clk_wiz_0_0 clk_wiz_0
       (.clk_1x_out(clk_wiz_0_clk_1x_out),
        .clk_in1(zynq_ultra_ps_e_0_pl_clk0),
        .clk_out4(clk_wiz_0_clk_out4),
        .clk_out5(clk_wiz_0_clk_out5),
        .clk_srst_out(clk_wiz_0_clk_srst_out),
        .locked(clk_wiz_0_locked),
        .reset(reset_0_1));
  dpd_jesd_clk_wiz_1_0 clk_wiz_1
       (.clk_122M(clk_wiz_1_clk_122M),
        .clk_15M(clk_wiz_1_clk_15M),
        .clk_245M(clk_wiz_1_clk_245M),
        .clk_491M(clk_wiz_1_clk_491M),
        .clk_in1(clk_in1_0_1),
        .reset(reset_0_1));
  dpd_jesd_proc_sys_reset_0_0 proc_sys_reset_0
       (.aux_reset_in(zynq_ultra_ps_e_0_pl_resetn0),
        .dcm_locked(clk_wiz_0_locked),
        .ext_reset_in(reset_0_1),
        .interconnect_aresetn(proc_sys_reset_0_peripheral_reset),
        .mb_debug_sys_rst(mb_debug_sys_rst_0_1),
        .mb_reset(proc_sys_reset_0_mb_reset),
        .peripheral_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .peripheral_reset(proc_sys_reset_0_peripheral_reset1),
        .slowest_sync_clk(clk_wiz_0_clk_srst_out));
  dpd_jesd_proc_sys_reset_0_1 proc_sys_reset_1
       (.aux_reset_in(zynq_ultra_ps_e_0_pl_resetn0),
        .dcm_locked(1'b1),
        .ext_reset_in(reset_0_1),
        .interconnect_aresetn(proc_sys_reset_1_interconnect_aresetn),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(proc_sys_reset_1_peripheral_aresetn),
        .slowest_sync_clk(clk_wiz_1_clk_245M));
  dpd_jesd_proc_sys_reset_2_0 proc_sys_reset_2
       (.aux_reset_in(zynq_ultra_ps_e_0_pl_resetn0),
        .dcm_locked(clk_wiz_0_locked),
        .ext_reset_in(reset_0_1),
        .mb_debug_sys_rst(mb_debug_sys_rst_0_1),
        .peripheral_aresetn(proc_sys_reset_2_peripheral_aresetn),
        .slowest_sync_clk(clk_wiz_0_clk_out4));
  dpd_jesd_proc_sys_reset_2_1 proc_sys_reset_3
       (.aux_reset_in(zynq_ultra_ps_e_0_pl_resetn0),
        .dcm_locked(clk_wiz_0_locked),
        .ext_reset_in(reset_0_1),
        .mb_debug_sys_rst(mb_debug_sys_rst_0_1),
        .peripheral_reset(proc_sys_reset_3_peripheral_reset),
        .slowest_sync_clk(clk_wiz_0_clk_out5));
  dpd_jesd_rst_clk_rst_200M_0 rst_clk_rst_200M
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(1'b0),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(rst_clk_rst_200M_peripheral_aresetn),
        .slowest_sync_clk(clk_wiz_0_clk_1x_out));
endmodule

module ddr_subsystem_imp_5FFIA4
   (C0_SYS_CLK_0_clk_n,
    C0_SYS_CLK_0_clk_p,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid,
    aresetn,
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
    clk_1x_out,
    ddr4_araddr,
    ddr4_arburst,
    ddr4_arcache,
    ddr4_aresetn,
    ddr4_arid,
    ddr4_arlen,
    ddr4_arlock,
    ddr4_arprot,
    ddr4_arqos,
    ddr4_arready,
    ddr4_arregion,
    ddr4_arsize,
    ddr4_arvalid,
    ddr4_awaddr,
    ddr4_awburst,
    ddr4_awcache,
    ddr4_awid,
    ddr4_awlen,
    ddr4_awlock,
    ddr4_awprot,
    ddr4_awqos,
    ddr4_awready,
    ddr4_awregion,
    ddr4_awsize,
    ddr4_awvalid,
    ddr4_bid,
    ddr4_bready,
    ddr4_bresp,
    ddr4_bvalid,
    ddr4_clk,
    ddr4_rdata,
    ddr4_rid,
    ddr4_rlast,
    ddr4_rready,
    ddr4_rresp,
    ddr4_rvalid,
    ddr4_wdata,
    ddr4_wlast,
    ddr4_wready,
    ddr4_wstrb,
    ddr4_wvalid,
    init_calib_complete,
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
    sys_rst_0,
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
    ten_gb_axi_wvalid);
  input C0_SYS_CLK_0_clk_n;
  input C0_SYS_CLK_0_clk_p;
  input [39:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [39:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;
  input aresetn;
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
  input clk_1x_out;
  input [63:0]ddr4_araddr;
  input [1:0]ddr4_arburst;
  input [3:0]ddr4_arcache;
  output [0:0]ddr4_aresetn;
  input [3:0]ddr4_arid;
  input [7:0]ddr4_arlen;
  input [0:0]ddr4_arlock;
  input [2:0]ddr4_arprot;
  input [3:0]ddr4_arqos;
  output ddr4_arready;
  input [3:0]ddr4_arregion;
  input [2:0]ddr4_arsize;
  input ddr4_arvalid;
  input [63:0]ddr4_awaddr;
  input [1:0]ddr4_awburst;
  input [3:0]ddr4_awcache;
  input [3:0]ddr4_awid;
  input [7:0]ddr4_awlen;
  input [0:0]ddr4_awlock;
  input [2:0]ddr4_awprot;
  input [3:0]ddr4_awqos;
  output ddr4_awready;
  input [3:0]ddr4_awregion;
  input [2:0]ddr4_awsize;
  input ddr4_awvalid;
  output [3:0]ddr4_bid;
  input ddr4_bready;
  output [1:0]ddr4_bresp;
  output ddr4_bvalid;
  output ddr4_clk;
  output [255:0]ddr4_rdata;
  output [3:0]ddr4_rid;
  output ddr4_rlast;
  input ddr4_rready;
  output [1:0]ddr4_rresp;
  output ddr4_rvalid;
  input [255:0]ddr4_wdata;
  input ddr4_wlast;
  output ddr4_wready;
  input [31:0]ddr4_wstrb;
  input ddr4_wvalid;
  output init_calib_complete;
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
  input sys_rst_0;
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

  wire Conn1_CLK_N;
  wire Conn1_CLK_P;
  wire [63:0]Conn2_ARADDR;
  wire [1:0]Conn2_ARBURST;
  wire [3:0]Conn2_ARCACHE;
  wire [3:0]Conn2_ARID;
  wire [7:0]Conn2_ARLEN;
  wire [0:0]Conn2_ARLOCK;
  wire [2:0]Conn2_ARPROT;
  wire [3:0]Conn2_ARQOS;
  wire Conn2_ARREADY;
  wire [3:0]Conn2_ARREGION;
  wire [2:0]Conn2_ARSIZE;
  wire Conn2_ARVALID;
  wire [63:0]Conn2_AWADDR;
  wire [1:0]Conn2_AWBURST;
  wire [3:0]Conn2_AWCACHE;
  wire [3:0]Conn2_AWID;
  wire [7:0]Conn2_AWLEN;
  wire [0:0]Conn2_AWLOCK;
  wire [2:0]Conn2_AWPROT;
  wire [3:0]Conn2_AWQOS;
  wire Conn2_AWREADY;
  wire [3:0]Conn2_AWREGION;
  wire [2:0]Conn2_AWSIZE;
  wire Conn2_AWVALID;
  wire [3:0]Conn2_BID;
  wire Conn2_BREADY;
  wire [1:0]Conn2_BRESP;
  wire Conn2_BVALID;
  wire [63:0]Conn2_RDATA;
  wire [3:0]Conn2_RID;
  wire Conn2_RLAST;
  wire Conn2_RREADY;
  wire [1:0]Conn2_RRESP;
  wire Conn2_RVALID;
  wire [63:0]Conn2_WDATA;
  wire Conn2_WLAST;
  wire Conn2_WREADY;
  wire [7:0]Conn2_WSTRB;
  wire Conn2_WVALID;
  wire [63:0]S00_AXI_0_1_ARADDR;
  wire [1:0]S00_AXI_0_1_ARBURST;
  wire [3:0]S00_AXI_0_1_ARCACHE;
  wire [3:0]S00_AXI_0_1_ARID;
  wire [7:0]S00_AXI_0_1_ARLEN;
  wire [0:0]S00_AXI_0_1_ARLOCK;
  wire [2:0]S00_AXI_0_1_ARPROT;
  wire [3:0]S00_AXI_0_1_ARQOS;
  wire S00_AXI_0_1_ARREADY;
  wire [3:0]S00_AXI_0_1_ARREGION;
  wire [2:0]S00_AXI_0_1_ARSIZE;
  wire S00_AXI_0_1_ARVALID;
  wire [63:0]S00_AXI_0_1_AWADDR;
  wire [1:0]S00_AXI_0_1_AWBURST;
  wire [3:0]S00_AXI_0_1_AWCACHE;
  wire [3:0]S00_AXI_0_1_AWID;
  wire [7:0]S00_AXI_0_1_AWLEN;
  wire [0:0]S00_AXI_0_1_AWLOCK;
  wire [2:0]S00_AXI_0_1_AWPROT;
  wire [3:0]S00_AXI_0_1_AWQOS;
  wire S00_AXI_0_1_AWREADY;
  wire [3:0]S00_AXI_0_1_AWREGION;
  wire [2:0]S00_AXI_0_1_AWSIZE;
  wire S00_AXI_0_1_AWVALID;
  wire [3:0]S00_AXI_0_1_BID;
  wire S00_AXI_0_1_BREADY;
  wire [1:0]S00_AXI_0_1_BRESP;
  wire S00_AXI_0_1_BVALID;
  wire [255:0]S00_AXI_0_1_RDATA;
  wire [3:0]S00_AXI_0_1_RID;
  wire S00_AXI_0_1_RLAST;
  wire S00_AXI_0_1_RREADY;
  wire [1:0]S00_AXI_0_1_RRESP;
  wire S00_AXI_0_1_RVALID;
  wire [255:0]S00_AXI_0_1_WDATA;
  wire S00_AXI_0_1_WLAST;
  wire S00_AXI_0_1_WREADY;
  wire [31:0]S00_AXI_0_1_WSTRB;
  wire S00_AXI_0_1_WVALID;
  wire [63:0]S01_AXI_0_1_ARADDR;
  wire [1:0]S01_AXI_0_1_ARBURST;
  wire [3:0]S01_AXI_0_1_ARCACHE;
  wire [3:0]S01_AXI_0_1_ARID;
  wire [7:0]S01_AXI_0_1_ARLEN;
  wire [0:0]S01_AXI_0_1_ARLOCK;
  wire [2:0]S01_AXI_0_1_ARPROT;
  wire [3:0]S01_AXI_0_1_ARQOS;
  wire S01_AXI_0_1_ARREADY;
  wire [3:0]S01_AXI_0_1_ARREGION;
  wire [2:0]S01_AXI_0_1_ARSIZE;
  wire S01_AXI_0_1_ARVALID;
  wire [63:0]S01_AXI_0_1_AWADDR;
  wire [1:0]S01_AXI_0_1_AWBURST;
  wire [3:0]S01_AXI_0_1_AWCACHE;
  wire [3:0]S01_AXI_0_1_AWID;
  wire [7:0]S01_AXI_0_1_AWLEN;
  wire [0:0]S01_AXI_0_1_AWLOCK;
  wire [2:0]S01_AXI_0_1_AWPROT;
  wire [3:0]S01_AXI_0_1_AWQOS;
  wire S01_AXI_0_1_AWREADY;
  wire [3:0]S01_AXI_0_1_AWREGION;
  wire [2:0]S01_AXI_0_1_AWSIZE;
  wire S01_AXI_0_1_AWVALID;
  wire [3:0]S01_AXI_0_1_BID;
  wire S01_AXI_0_1_BREADY;
  wire [1:0]S01_AXI_0_1_BRESP;
  wire S01_AXI_0_1_BVALID;
  wire [255:0]S01_AXI_0_1_RDATA;
  wire [3:0]S01_AXI_0_1_RID;
  wire S01_AXI_0_1_RLAST;
  wire S01_AXI_0_1_RREADY;
  wire [1:0]S01_AXI_0_1_RRESP;
  wire S01_AXI_0_1_RVALID;
  wire [255:0]S01_AXI_0_1_WDATA;
  wire S01_AXI_0_1_WLAST;
  wire S01_AXI_0_1_WREADY;
  wire [31:0]S01_AXI_0_1_WSTRB;
  wire S01_AXI_0_1_WVALID;
  wire [39:0]axi_dwidth_converter_0_M_AXI_ARADDR;
  wire [1:0]axi_dwidth_converter_0_M_AXI_ARBURST;
  wire [3:0]axi_dwidth_converter_0_M_AXI_ARCACHE;
  wire [7:0]axi_dwidth_converter_0_M_AXI_ARLEN;
  wire [0:0]axi_dwidth_converter_0_M_AXI_ARLOCK;
  wire [2:0]axi_dwidth_converter_0_M_AXI_ARPROT;
  wire [3:0]axi_dwidth_converter_0_M_AXI_ARQOS;
  wire axi_dwidth_converter_0_M_AXI_ARREADY;
  wire [3:0]axi_dwidth_converter_0_M_AXI_ARREGION;
  wire [2:0]axi_dwidth_converter_0_M_AXI_ARSIZE;
  wire axi_dwidth_converter_0_M_AXI_ARVALID;
  wire [39:0]axi_dwidth_converter_0_M_AXI_AWADDR;
  wire [1:0]axi_dwidth_converter_0_M_AXI_AWBURST;
  wire [3:0]axi_dwidth_converter_0_M_AXI_AWCACHE;
  wire [7:0]axi_dwidth_converter_0_M_AXI_AWLEN;
  wire [0:0]axi_dwidth_converter_0_M_AXI_AWLOCK;
  wire [2:0]axi_dwidth_converter_0_M_AXI_AWPROT;
  wire [3:0]axi_dwidth_converter_0_M_AXI_AWQOS;
  wire axi_dwidth_converter_0_M_AXI_AWREADY;
  wire [3:0]axi_dwidth_converter_0_M_AXI_AWREGION;
  wire [2:0]axi_dwidth_converter_0_M_AXI_AWSIZE;
  wire axi_dwidth_converter_0_M_AXI_AWVALID;
  wire axi_dwidth_converter_0_M_AXI_BREADY;
  wire [1:0]axi_dwidth_converter_0_M_AXI_BRESP;
  wire axi_dwidth_converter_0_M_AXI_BVALID;
  wire [255:0]axi_dwidth_converter_0_M_AXI_RDATA;
  wire axi_dwidth_converter_0_M_AXI_RLAST;
  wire axi_dwidth_converter_0_M_AXI_RREADY;
  wire [1:0]axi_dwidth_converter_0_M_AXI_RRESP;
  wire axi_dwidth_converter_0_M_AXI_RVALID;
  wire [255:0]axi_dwidth_converter_0_M_AXI_WDATA;
  wire axi_dwidth_converter_0_M_AXI_WLAST;
  wire axi_dwidth_converter_0_M_AXI_WREADY;
  wire [31:0]axi_dwidth_converter_0_M_AXI_WSTRB;
  wire axi_dwidth_converter_0_M_AXI_WVALID;
  wire [63:0]axi_dwidth_converter_1_M_AXI_ARADDR;
  wire [1:0]axi_dwidth_converter_1_M_AXI_ARBURST;
  wire [3:0]axi_dwidth_converter_1_M_AXI_ARCACHE;
  wire [7:0]axi_dwidth_converter_1_M_AXI_ARLEN;
  wire [0:0]axi_dwidth_converter_1_M_AXI_ARLOCK;
  wire [2:0]axi_dwidth_converter_1_M_AXI_ARPROT;
  wire [3:0]axi_dwidth_converter_1_M_AXI_ARQOS;
  wire axi_dwidth_converter_1_M_AXI_ARREADY;
  wire [3:0]axi_dwidth_converter_1_M_AXI_ARREGION;
  wire [2:0]axi_dwidth_converter_1_M_AXI_ARSIZE;
  wire axi_dwidth_converter_1_M_AXI_ARVALID;
  wire [63:0]axi_dwidth_converter_1_M_AXI_AWADDR;
  wire [1:0]axi_dwidth_converter_1_M_AXI_AWBURST;
  wire [3:0]axi_dwidth_converter_1_M_AXI_AWCACHE;
  wire [7:0]axi_dwidth_converter_1_M_AXI_AWLEN;
  wire [0:0]axi_dwidth_converter_1_M_AXI_AWLOCK;
  wire [2:0]axi_dwidth_converter_1_M_AXI_AWPROT;
  wire [3:0]axi_dwidth_converter_1_M_AXI_AWQOS;
  wire axi_dwidth_converter_1_M_AXI_AWREADY;
  wire [3:0]axi_dwidth_converter_1_M_AXI_AWREGION;
  wire [2:0]axi_dwidth_converter_1_M_AXI_AWSIZE;
  wire axi_dwidth_converter_1_M_AXI_AWVALID;
  wire axi_dwidth_converter_1_M_AXI_BREADY;
  wire [1:0]axi_dwidth_converter_1_M_AXI_BRESP;
  wire axi_dwidth_converter_1_M_AXI_BVALID;
  wire [255:0]axi_dwidth_converter_1_M_AXI_RDATA;
  wire axi_dwidth_converter_1_M_AXI_RLAST;
  wire axi_dwidth_converter_1_M_AXI_RREADY;
  wire [1:0]axi_dwidth_converter_1_M_AXI_RRESP;
  wire axi_dwidth_converter_1_M_AXI_RVALID;
  wire [255:0]axi_dwidth_converter_1_M_AXI_WDATA;
  wire axi_dwidth_converter_1_M_AXI_WLAST;
  wire axi_dwidth_converter_1_M_AXI_WREADY;
  wire [31:0]axi_dwidth_converter_1_M_AXI_WSTRB;
  wire axi_dwidth_converter_1_M_AXI_WVALID;
  wire [30:0]axi_interconnect_0_M00_AXI_ARADDR;
  wire [1:0]axi_interconnect_0_M00_AXI_ARBURST;
  wire [3:0]axi_interconnect_0_M00_AXI_ARCACHE;
  wire [5:0]axi_interconnect_0_M00_AXI_ARID;
  wire [7:0]axi_interconnect_0_M00_AXI_ARLEN;
  wire [0:0]axi_interconnect_0_M00_AXI_ARLOCK;
  wire [2:0]axi_interconnect_0_M00_AXI_ARPROT;
  wire [3:0]axi_interconnect_0_M00_AXI_ARQOS;
  wire axi_interconnect_0_M00_AXI_ARREADY;
  wire [2:0]axi_interconnect_0_M00_AXI_ARSIZE;
  wire axi_interconnect_0_M00_AXI_ARVALID;
  wire [30:0]axi_interconnect_0_M00_AXI_AWADDR;
  wire [1:0]axi_interconnect_0_M00_AXI_AWBURST;
  wire [3:0]axi_interconnect_0_M00_AXI_AWCACHE;
  wire [5:0]axi_interconnect_0_M00_AXI_AWID;
  wire [7:0]axi_interconnect_0_M00_AXI_AWLEN;
  wire [0:0]axi_interconnect_0_M00_AXI_AWLOCK;
  wire [2:0]axi_interconnect_0_M00_AXI_AWPROT;
  wire [3:0]axi_interconnect_0_M00_AXI_AWQOS;
  wire axi_interconnect_0_M00_AXI_AWREADY;
  wire [2:0]axi_interconnect_0_M00_AXI_AWSIZE;
  wire axi_interconnect_0_M00_AXI_AWVALID;
  wire [7:0]axi_interconnect_0_M00_AXI_BID;
  wire axi_interconnect_0_M00_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M00_AXI_BRESP;
  wire axi_interconnect_0_M00_AXI_BVALID;
  wire [255:0]axi_interconnect_0_M00_AXI_RDATA;
  wire [7:0]axi_interconnect_0_M00_AXI_RID;
  wire axi_interconnect_0_M00_AXI_RLAST;
  wire axi_interconnect_0_M00_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M00_AXI_RRESP;
  wire axi_interconnect_0_M00_AXI_RVALID;
  wire [255:0]axi_interconnect_0_M00_AXI_WDATA;
  wire axi_interconnect_0_M00_AXI_WLAST;
  wire axi_interconnect_0_M00_AXI_WREADY;
  wire [31:0]axi_interconnect_0_M00_AXI_WSTRB;
  wire axi_interconnect_0_M00_AXI_WVALID;
  wire [39:0]axi_interconnect_0_M04_AXI_ARADDR;
  wire [2:0]axi_interconnect_0_M04_AXI_ARPROT;
  wire axi_interconnect_0_M04_AXI_ARREADY;
  wire axi_interconnect_0_M04_AXI_ARVALID;
  wire [39:0]axi_interconnect_0_M04_AXI_AWADDR;
  wire [2:0]axi_interconnect_0_M04_AXI_AWPROT;
  wire axi_interconnect_0_M04_AXI_AWREADY;
  wire axi_interconnect_0_M04_AXI_AWVALID;
  wire axi_interconnect_0_M04_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M04_AXI_BRESP;
  wire axi_interconnect_0_M04_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M04_AXI_RDATA;
  wire axi_interconnect_0_M04_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M04_AXI_RRESP;
  wire axi_interconnect_0_M04_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M04_AXI_WDATA;
  wire axi_interconnect_0_M04_AXI_WREADY;
  wire [3:0]axi_interconnect_0_M04_AXI_WSTRB;
  wire axi_interconnect_0_M04_AXI_WVALID;
  wire [39:0]axi_protocol_convert_0_M_AXI_ARADDR;
  wire [1:0]axi_protocol_convert_0_M_AXI_ARBURST;
  wire [3:0]axi_protocol_convert_0_M_AXI_ARCACHE;
  wire [7:0]axi_protocol_convert_0_M_AXI_ARLEN;
  wire [0:0]axi_protocol_convert_0_M_AXI_ARLOCK;
  wire [2:0]axi_protocol_convert_0_M_AXI_ARPROT;
  wire [3:0]axi_protocol_convert_0_M_AXI_ARQOS;
  wire axi_protocol_convert_0_M_AXI_ARREADY;
  wire [3:0]axi_protocol_convert_0_M_AXI_ARREGION;
  wire [2:0]axi_protocol_convert_0_M_AXI_ARSIZE;
  wire axi_protocol_convert_0_M_AXI_ARVALID;
  wire [39:0]axi_protocol_convert_0_M_AXI_AWADDR;
  wire [1:0]axi_protocol_convert_0_M_AXI_AWBURST;
  wire [3:0]axi_protocol_convert_0_M_AXI_AWCACHE;
  wire [7:0]axi_protocol_convert_0_M_AXI_AWLEN;
  wire [0:0]axi_protocol_convert_0_M_AXI_AWLOCK;
  wire [2:0]axi_protocol_convert_0_M_AXI_AWPROT;
  wire [3:0]axi_protocol_convert_0_M_AXI_AWQOS;
  wire axi_protocol_convert_0_M_AXI_AWREADY;
  wire [3:0]axi_protocol_convert_0_M_AXI_AWREGION;
  wire [2:0]axi_protocol_convert_0_M_AXI_AWSIZE;
  wire axi_protocol_convert_0_M_AXI_AWVALID;
  wire axi_protocol_convert_0_M_AXI_BREADY;
  wire [1:0]axi_protocol_convert_0_M_AXI_BRESP;
  wire axi_protocol_convert_0_M_AXI_BVALID;
  wire [31:0]axi_protocol_convert_0_M_AXI_RDATA;
  wire axi_protocol_convert_0_M_AXI_RLAST;
  wire axi_protocol_convert_0_M_AXI_RREADY;
  wire [1:0]axi_protocol_convert_0_M_AXI_RRESP;
  wire axi_protocol_convert_0_M_AXI_RVALID;
  wire [31:0]axi_protocol_convert_0_M_AXI_WDATA;
  wire axi_protocol_convert_0_M_AXI_WLAST;
  wire axi_protocol_convert_0_M_AXI_WREADY;
  wire [3:0]axi_protocol_convert_0_M_AXI_WSTRB;
  wire axi_protocol_convert_0_M_AXI_WVALID;
  wire clk_wiz_0_clk_1x_out;
  wire ddr4_0_C0_DDR4_ACT_N;
  wire [16:0]ddr4_0_C0_DDR4_ADR;
  wire [1:0]ddr4_0_C0_DDR4_BA;
  wire [0:0]ddr4_0_C0_DDR4_BG;
  wire [0:0]ddr4_0_C0_DDR4_CKE;
  wire [0:0]ddr4_0_C0_DDR4_CK_C;
  wire [0:0]ddr4_0_C0_DDR4_CK_T;
  wire [0:0]ddr4_0_C0_DDR4_CS_N;
  wire [3:0]ddr4_0_C0_DDR4_DM_N;
  wire [31:0]ddr4_0_C0_DDR4_DQ;
  wire [3:0]ddr4_0_C0_DDR4_DQS_C;
  wire [3:0]ddr4_0_C0_DDR4_DQS_T;
  wire [0:0]ddr4_0_C0_DDR4_ODT;
  wire ddr4_0_C0_DDR4_RESET_N;
  wire ddr4_0_c0_ddr4_ui_clk;
  wire ddr4_0_c0_ddr4_ui_clk_sync_rst;
  wire ddr4_0_c0_init_calib_complete;
  wire proc_sys_reset_0_peripheral_reset;
  wire sys_rst_0_1;
  wire [0:0]util_vector_logic_0_Res;

  assign Conn1_CLK_N = C0_SYS_CLK_0_clk_n;
  assign Conn1_CLK_P = C0_SYS_CLK_0_clk_p;
  assign Conn2_ARADDR = ten_gb_axi_araddr[63:0];
  assign Conn2_ARBURST = ten_gb_axi_arburst[1:0];
  assign Conn2_ARCACHE = ten_gb_axi_arcache[3:0];
  assign Conn2_ARID = ten_gb_axi_arid[3:0];
  assign Conn2_ARLEN = ten_gb_axi_arlen[7:0];
  assign Conn2_ARLOCK = ten_gb_axi_arlock[0];
  assign Conn2_ARPROT = ten_gb_axi_arprot[2:0];
  assign Conn2_ARQOS = ten_gb_axi_arqos[3:0];
  assign Conn2_ARREGION = ten_gb_axi_arregion[3:0];
  assign Conn2_ARSIZE = ten_gb_axi_arsize[2:0];
  assign Conn2_ARVALID = ten_gb_axi_arvalid;
  assign Conn2_AWADDR = ten_gb_axi_awaddr[63:0];
  assign Conn2_AWBURST = ten_gb_axi_awburst[1:0];
  assign Conn2_AWCACHE = ten_gb_axi_awcache[3:0];
  assign Conn2_AWID = ten_gb_axi_awid[3:0];
  assign Conn2_AWLEN = ten_gb_axi_awlen[7:0];
  assign Conn2_AWLOCK = ten_gb_axi_awlock[0];
  assign Conn2_AWPROT = ten_gb_axi_awprot[2:0];
  assign Conn2_AWQOS = ten_gb_axi_awqos[3:0];
  assign Conn2_AWREGION = ten_gb_axi_awregion[3:0];
  assign Conn2_AWSIZE = ten_gb_axi_awsize[2:0];
  assign Conn2_AWVALID = ten_gb_axi_awvalid;
  assign Conn2_BREADY = ten_gb_axi_bready;
  assign Conn2_RREADY = ten_gb_axi_rready;
  assign Conn2_WDATA = ten_gb_axi_wdata[63:0];
  assign Conn2_WLAST = ten_gb_axi_wlast;
  assign Conn2_WSTRB = ten_gb_axi_wstrb[7:0];
  assign Conn2_WVALID = ten_gb_axi_wvalid;
  assign S00_AXI_0_1_ARADDR = ddr4_araddr[63:0];
  assign S00_AXI_0_1_ARBURST = ddr4_arburst[1:0];
  assign S00_AXI_0_1_ARCACHE = ddr4_arcache[3:0];
  assign S00_AXI_0_1_ARID = ddr4_arid[3:0];
  assign S00_AXI_0_1_ARLEN = ddr4_arlen[7:0];
  assign S00_AXI_0_1_ARLOCK = ddr4_arlock[0];
  assign S00_AXI_0_1_ARPROT = ddr4_arprot[2:0];
  assign S00_AXI_0_1_ARQOS = ddr4_arqos[3:0];
  assign S00_AXI_0_1_ARREGION = ddr4_arregion[3:0];
  assign S00_AXI_0_1_ARSIZE = ddr4_arsize[2:0];
  assign S00_AXI_0_1_ARVALID = ddr4_arvalid;
  assign S00_AXI_0_1_AWADDR = ddr4_awaddr[63:0];
  assign S00_AXI_0_1_AWBURST = ddr4_awburst[1:0];
  assign S00_AXI_0_1_AWCACHE = ddr4_awcache[3:0];
  assign S00_AXI_0_1_AWID = ddr4_awid[3:0];
  assign S00_AXI_0_1_AWLEN = ddr4_awlen[7:0];
  assign S00_AXI_0_1_AWLOCK = ddr4_awlock[0];
  assign S00_AXI_0_1_AWPROT = ddr4_awprot[2:0];
  assign S00_AXI_0_1_AWQOS = ddr4_awqos[3:0];
  assign S00_AXI_0_1_AWREGION = ddr4_awregion[3:0];
  assign S00_AXI_0_1_AWSIZE = ddr4_awsize[2:0];
  assign S00_AXI_0_1_AWVALID = ddr4_awvalid;
  assign S00_AXI_0_1_BREADY = ddr4_bready;
  assign S00_AXI_0_1_RREADY = ddr4_rready;
  assign S00_AXI_0_1_WDATA = ddr4_wdata[255:0];
  assign S00_AXI_0_1_WLAST = ddr4_wlast;
  assign S00_AXI_0_1_WSTRB = ddr4_wstrb[31:0];
  assign S00_AXI_0_1_WVALID = ddr4_wvalid;
  assign S01_AXI_0_1_ARADDR = nvme0_axi_araddr[63:0];
  assign S01_AXI_0_1_ARBURST = nvme0_axi_arburst[1:0];
  assign S01_AXI_0_1_ARCACHE = nvme0_axi_arcache[3:0];
  assign S01_AXI_0_1_ARID = nvme0_axi_arid[3:0];
  assign S01_AXI_0_1_ARLEN = nvme0_axi_arlen[7:0];
  assign S01_AXI_0_1_ARLOCK = nvme0_axi_arlock[0];
  assign S01_AXI_0_1_ARPROT = nvme0_axi_arprot[2:0];
  assign S01_AXI_0_1_ARQOS = nvme0_axi_arqos[3:0];
  assign S01_AXI_0_1_ARREGION = nvme0_axi_arregion[3:0];
  assign S01_AXI_0_1_ARSIZE = nvme0_axi_arsize[2:0];
  assign S01_AXI_0_1_ARVALID = nvme0_axi_arvalid;
  assign S01_AXI_0_1_AWADDR = nvme0_axi_awaddr[63:0];
  assign S01_AXI_0_1_AWBURST = nvme0_axi_awburst[1:0];
  assign S01_AXI_0_1_AWCACHE = nvme0_axi_awcache[3:0];
  assign S01_AXI_0_1_AWID = nvme0_axi_awid[3:0];
  assign S01_AXI_0_1_AWLEN = nvme0_axi_awlen[7:0];
  assign S01_AXI_0_1_AWLOCK = nvme0_axi_awlock[0];
  assign S01_AXI_0_1_AWPROT = nvme0_axi_awprot[2:0];
  assign S01_AXI_0_1_AWQOS = nvme0_axi_awqos[3:0];
  assign S01_AXI_0_1_AWREGION = nvme0_axi_awregion[3:0];
  assign S01_AXI_0_1_AWSIZE = nvme0_axi_awsize[2:0];
  assign S01_AXI_0_1_AWVALID = nvme0_axi_awvalid;
  assign S01_AXI_0_1_BREADY = nvme0_axi_bready;
  assign S01_AXI_0_1_RREADY = nvme0_axi_rready;
  assign S01_AXI_0_1_WDATA = nvme0_axi_wdata[255:0];
  assign S01_AXI_0_1_WLAST = nvme0_axi_wlast;
  assign S01_AXI_0_1_WSTRB = nvme0_axi_wstrb[31:0];
  assign S01_AXI_0_1_WVALID = nvme0_axi_wvalid;
  assign S_AXI_arready = axi_interconnect_0_M04_AXI_ARREADY;
  assign S_AXI_awready = axi_interconnect_0_M04_AXI_AWREADY;
  assign S_AXI_bresp[1:0] = axi_interconnect_0_M04_AXI_BRESP;
  assign S_AXI_bvalid = axi_interconnect_0_M04_AXI_BVALID;
  assign S_AXI_rdata[31:0] = axi_interconnect_0_M04_AXI_RDATA;
  assign S_AXI_rresp[1:0] = axi_interconnect_0_M04_AXI_RRESP;
  assign S_AXI_rvalid = axi_interconnect_0_M04_AXI_RVALID;
  assign S_AXI_wready = axi_interconnect_0_M04_AXI_WREADY;
  assign axi_interconnect_0_M04_AXI_ARADDR = S_AXI_araddr[39:0];
  assign axi_interconnect_0_M04_AXI_ARPROT = S_AXI_arprot[2:0];
  assign axi_interconnect_0_M04_AXI_ARVALID = S_AXI_arvalid;
  assign axi_interconnect_0_M04_AXI_AWADDR = S_AXI_awaddr[39:0];
  assign axi_interconnect_0_M04_AXI_AWPROT = S_AXI_awprot[2:0];
  assign axi_interconnect_0_M04_AXI_AWVALID = S_AXI_awvalid;
  assign axi_interconnect_0_M04_AXI_BREADY = S_AXI_bready;
  assign axi_interconnect_0_M04_AXI_RREADY = S_AXI_rready;
  assign axi_interconnect_0_M04_AXI_WDATA = S_AXI_wdata[31:0];
  assign axi_interconnect_0_M04_AXI_WSTRB = S_AXI_wstrb[3:0];
  assign axi_interconnect_0_M04_AXI_WVALID = S_AXI_wvalid;
  assign c0_ddr4_act_n = ddr4_0_C0_DDR4_ACT_N;
  assign c0_ddr4_adr[16:0] = ddr4_0_C0_DDR4_ADR;
  assign c0_ddr4_ba[1:0] = ddr4_0_C0_DDR4_BA;
  assign c0_ddr4_bg[0] = ddr4_0_C0_DDR4_BG;
  assign c0_ddr4_ck_c[0] = ddr4_0_C0_DDR4_CK_C;
  assign c0_ddr4_ck_t[0] = ddr4_0_C0_DDR4_CK_T;
  assign c0_ddr4_cke[0] = ddr4_0_C0_DDR4_CKE;
  assign c0_ddr4_cs_n[0] = ddr4_0_C0_DDR4_CS_N;
  assign c0_ddr4_odt[0] = ddr4_0_C0_DDR4_ODT;
  assign c0_ddr4_reset_n = ddr4_0_C0_DDR4_RESET_N;
  assign clk_wiz_0_clk_1x_out = clk_1x_out;
  assign ddr4_aresetn[0] = util_vector_logic_0_Res;
  assign ddr4_arready = S00_AXI_0_1_ARREADY;
  assign ddr4_awready = S00_AXI_0_1_AWREADY;
  assign ddr4_bid[3:0] = S00_AXI_0_1_BID;
  assign ddr4_bresp[1:0] = S00_AXI_0_1_BRESP;
  assign ddr4_bvalid = S00_AXI_0_1_BVALID;
  assign ddr4_clk = ddr4_0_c0_ddr4_ui_clk;
  assign ddr4_rdata[255:0] = S00_AXI_0_1_RDATA;
  assign ddr4_rid[3:0] = S00_AXI_0_1_RID;
  assign ddr4_rlast = S00_AXI_0_1_RLAST;
  assign ddr4_rresp[1:0] = S00_AXI_0_1_RRESP;
  assign ddr4_rvalid = S00_AXI_0_1_RVALID;
  assign ddr4_wready = S00_AXI_0_1_WREADY;
  assign init_calib_complete = ddr4_0_c0_init_calib_complete;
  assign nvme0_axi_arready = S01_AXI_0_1_ARREADY;
  assign nvme0_axi_awready = S01_AXI_0_1_AWREADY;
  assign nvme0_axi_bid[3:0] = S01_AXI_0_1_BID;
  assign nvme0_axi_bresp[1:0] = S01_AXI_0_1_BRESP;
  assign nvme0_axi_bvalid = S01_AXI_0_1_BVALID;
  assign nvme0_axi_rdata[255:0] = S01_AXI_0_1_RDATA;
  assign nvme0_axi_rid[3:0] = S01_AXI_0_1_RID;
  assign nvme0_axi_rlast = S01_AXI_0_1_RLAST;
  assign nvme0_axi_rresp[1:0] = S01_AXI_0_1_RRESP;
  assign nvme0_axi_rvalid = S01_AXI_0_1_RVALID;
  assign nvme0_axi_wready = S01_AXI_0_1_WREADY;
  assign proc_sys_reset_0_peripheral_reset = aresetn;
  assign sys_rst_0_1 = sys_rst_0;
  assign ten_gb_axi_arready = Conn2_ARREADY;
  assign ten_gb_axi_awready = Conn2_AWREADY;
  assign ten_gb_axi_bid[3:0] = Conn2_BID;
  assign ten_gb_axi_bresp[1:0] = Conn2_BRESP;
  assign ten_gb_axi_bvalid = Conn2_BVALID;
  assign ten_gb_axi_rdata[63:0] = Conn2_RDATA;
  assign ten_gb_axi_rid[3:0] = Conn2_RID;
  assign ten_gb_axi_rlast = Conn2_RLAST;
  assign ten_gb_axi_rresp[1:0] = Conn2_RRESP;
  assign ten_gb_axi_rvalid = Conn2_RVALID;
  assign ten_gb_axi_wready = Conn2_WREADY;
  dpd_jesd_axi_dwidth_converter_0_0 axi_dwidth_converter_0
       (.m_axi_araddr(axi_dwidth_converter_0_M_AXI_ARADDR),
        .m_axi_arburst(axi_dwidth_converter_0_M_AXI_ARBURST),
        .m_axi_arcache(axi_dwidth_converter_0_M_AXI_ARCACHE),
        .m_axi_arlen(axi_dwidth_converter_0_M_AXI_ARLEN),
        .m_axi_arlock(axi_dwidth_converter_0_M_AXI_ARLOCK),
        .m_axi_arprot(axi_dwidth_converter_0_M_AXI_ARPROT),
        .m_axi_arqos(axi_dwidth_converter_0_M_AXI_ARQOS),
        .m_axi_arready(axi_dwidth_converter_0_M_AXI_ARREADY),
        .m_axi_arregion(axi_dwidth_converter_0_M_AXI_ARREGION),
        .m_axi_arsize(axi_dwidth_converter_0_M_AXI_ARSIZE),
        .m_axi_arvalid(axi_dwidth_converter_0_M_AXI_ARVALID),
        .m_axi_awaddr(axi_dwidth_converter_0_M_AXI_AWADDR),
        .m_axi_awburst(axi_dwidth_converter_0_M_AXI_AWBURST),
        .m_axi_awcache(axi_dwidth_converter_0_M_AXI_AWCACHE),
        .m_axi_awlen(axi_dwidth_converter_0_M_AXI_AWLEN),
        .m_axi_awlock(axi_dwidth_converter_0_M_AXI_AWLOCK),
        .m_axi_awprot(axi_dwidth_converter_0_M_AXI_AWPROT),
        .m_axi_awqos(axi_dwidth_converter_0_M_AXI_AWQOS),
        .m_axi_awready(axi_dwidth_converter_0_M_AXI_AWREADY),
        .m_axi_awregion(axi_dwidth_converter_0_M_AXI_AWREGION),
        .m_axi_awsize(axi_dwidth_converter_0_M_AXI_AWSIZE),
        .m_axi_awvalid(axi_dwidth_converter_0_M_AXI_AWVALID),
        .m_axi_bready(axi_dwidth_converter_0_M_AXI_BREADY),
        .m_axi_bresp(axi_dwidth_converter_0_M_AXI_BRESP),
        .m_axi_bvalid(axi_dwidth_converter_0_M_AXI_BVALID),
        .m_axi_rdata(axi_dwidth_converter_0_M_AXI_RDATA),
        .m_axi_rlast(axi_dwidth_converter_0_M_AXI_RLAST),
        .m_axi_rready(axi_dwidth_converter_0_M_AXI_RREADY),
        .m_axi_rresp(axi_dwidth_converter_0_M_AXI_RRESP),
        .m_axi_rvalid(axi_dwidth_converter_0_M_AXI_RVALID),
        .m_axi_wdata(axi_dwidth_converter_0_M_AXI_WDATA),
        .m_axi_wlast(axi_dwidth_converter_0_M_AXI_WLAST),
        .m_axi_wready(axi_dwidth_converter_0_M_AXI_WREADY),
        .m_axi_wstrb(axi_dwidth_converter_0_M_AXI_WSTRB),
        .m_axi_wvalid(axi_dwidth_converter_0_M_AXI_WVALID),
        .s_axi_aclk(clk_wiz_0_clk_1x_out),
        .s_axi_araddr(axi_protocol_convert_0_M_AXI_ARADDR),
        .s_axi_arburst(axi_protocol_convert_0_M_AXI_ARBURST),
        .s_axi_arcache(axi_protocol_convert_0_M_AXI_ARCACHE),
        .s_axi_aresetn(proc_sys_reset_0_peripheral_reset),
        .s_axi_arlen(axi_protocol_convert_0_M_AXI_ARLEN),
        .s_axi_arlock(axi_protocol_convert_0_M_AXI_ARLOCK),
        .s_axi_arprot(axi_protocol_convert_0_M_AXI_ARPROT),
        .s_axi_arqos(axi_protocol_convert_0_M_AXI_ARQOS),
        .s_axi_arready(axi_protocol_convert_0_M_AXI_ARREADY),
        .s_axi_arregion(axi_protocol_convert_0_M_AXI_ARREGION),
        .s_axi_arsize(axi_protocol_convert_0_M_AXI_ARSIZE),
        .s_axi_arvalid(axi_protocol_convert_0_M_AXI_ARVALID),
        .s_axi_awaddr(axi_protocol_convert_0_M_AXI_AWADDR),
        .s_axi_awburst(axi_protocol_convert_0_M_AXI_AWBURST),
        .s_axi_awcache(axi_protocol_convert_0_M_AXI_AWCACHE),
        .s_axi_awlen(axi_protocol_convert_0_M_AXI_AWLEN),
        .s_axi_awlock(axi_protocol_convert_0_M_AXI_AWLOCK),
        .s_axi_awprot(axi_protocol_convert_0_M_AXI_AWPROT),
        .s_axi_awqos(axi_protocol_convert_0_M_AXI_AWQOS),
        .s_axi_awready(axi_protocol_convert_0_M_AXI_AWREADY),
        .s_axi_awregion(axi_protocol_convert_0_M_AXI_AWREGION),
        .s_axi_awsize(axi_protocol_convert_0_M_AXI_AWSIZE),
        .s_axi_awvalid(axi_protocol_convert_0_M_AXI_AWVALID),
        .s_axi_bready(axi_protocol_convert_0_M_AXI_BREADY),
        .s_axi_bresp(axi_protocol_convert_0_M_AXI_BRESP),
        .s_axi_bvalid(axi_protocol_convert_0_M_AXI_BVALID),
        .s_axi_rdata(axi_protocol_convert_0_M_AXI_RDATA),
        .s_axi_rlast(axi_protocol_convert_0_M_AXI_RLAST),
        .s_axi_rready(axi_protocol_convert_0_M_AXI_RREADY),
        .s_axi_rresp(axi_protocol_convert_0_M_AXI_RRESP),
        .s_axi_rvalid(axi_protocol_convert_0_M_AXI_RVALID),
        .s_axi_wdata(axi_protocol_convert_0_M_AXI_WDATA),
        .s_axi_wlast(axi_protocol_convert_0_M_AXI_WLAST),
        .s_axi_wready(axi_protocol_convert_0_M_AXI_WREADY),
        .s_axi_wstrb(axi_protocol_convert_0_M_AXI_WSTRB),
        .s_axi_wvalid(axi_protocol_convert_0_M_AXI_WVALID));
  dpd_jesd_axi_dwidth_converter_1_0 axi_dwidth_converter_1
       (.m_axi_araddr(axi_dwidth_converter_1_M_AXI_ARADDR),
        .m_axi_arburst(axi_dwidth_converter_1_M_AXI_ARBURST),
        .m_axi_arcache(axi_dwidth_converter_1_M_AXI_ARCACHE),
        .m_axi_arlen(axi_dwidth_converter_1_M_AXI_ARLEN),
        .m_axi_arlock(axi_dwidth_converter_1_M_AXI_ARLOCK),
        .m_axi_arprot(axi_dwidth_converter_1_M_AXI_ARPROT),
        .m_axi_arqos(axi_dwidth_converter_1_M_AXI_ARQOS),
        .m_axi_arready(axi_dwidth_converter_1_M_AXI_ARREADY),
        .m_axi_arregion(axi_dwidth_converter_1_M_AXI_ARREGION),
        .m_axi_arsize(axi_dwidth_converter_1_M_AXI_ARSIZE),
        .m_axi_arvalid(axi_dwidth_converter_1_M_AXI_ARVALID),
        .m_axi_awaddr(axi_dwidth_converter_1_M_AXI_AWADDR),
        .m_axi_awburst(axi_dwidth_converter_1_M_AXI_AWBURST),
        .m_axi_awcache(axi_dwidth_converter_1_M_AXI_AWCACHE),
        .m_axi_awlen(axi_dwidth_converter_1_M_AXI_AWLEN),
        .m_axi_awlock(axi_dwidth_converter_1_M_AXI_AWLOCK),
        .m_axi_awprot(axi_dwidth_converter_1_M_AXI_AWPROT),
        .m_axi_awqos(axi_dwidth_converter_1_M_AXI_AWQOS),
        .m_axi_awready(axi_dwidth_converter_1_M_AXI_AWREADY),
        .m_axi_awregion(axi_dwidth_converter_1_M_AXI_AWREGION),
        .m_axi_awsize(axi_dwidth_converter_1_M_AXI_AWSIZE),
        .m_axi_awvalid(axi_dwidth_converter_1_M_AXI_AWVALID),
        .m_axi_bready(axi_dwidth_converter_1_M_AXI_BREADY),
        .m_axi_bresp(axi_dwidth_converter_1_M_AXI_BRESP),
        .m_axi_bvalid(axi_dwidth_converter_1_M_AXI_BVALID),
        .m_axi_rdata(axi_dwidth_converter_1_M_AXI_RDATA),
        .m_axi_rlast(axi_dwidth_converter_1_M_AXI_RLAST),
        .m_axi_rready(axi_dwidth_converter_1_M_AXI_RREADY),
        .m_axi_rresp(axi_dwidth_converter_1_M_AXI_RRESP),
        .m_axi_rvalid(axi_dwidth_converter_1_M_AXI_RVALID),
        .m_axi_wdata(axi_dwidth_converter_1_M_AXI_WDATA),
        .m_axi_wlast(axi_dwidth_converter_1_M_AXI_WLAST),
        .m_axi_wready(axi_dwidth_converter_1_M_AXI_WREADY),
        .m_axi_wstrb(axi_dwidth_converter_1_M_AXI_WSTRB),
        .m_axi_wvalid(axi_dwidth_converter_1_M_AXI_WVALID),
        .s_axi_aclk(ddr4_0_c0_ddr4_ui_clk),
        .s_axi_araddr(Conn2_ARADDR),
        .s_axi_arburst(Conn2_ARBURST),
        .s_axi_arcache(Conn2_ARCACHE),
        .s_axi_aresetn(util_vector_logic_0_Res),
        .s_axi_arid(Conn2_ARID),
        .s_axi_arlen(Conn2_ARLEN),
        .s_axi_arlock(Conn2_ARLOCK),
        .s_axi_arprot(Conn2_ARPROT),
        .s_axi_arqos(Conn2_ARQOS),
        .s_axi_arready(Conn2_ARREADY),
        .s_axi_arregion(Conn2_ARREGION),
        .s_axi_arsize(Conn2_ARSIZE),
        .s_axi_arvalid(Conn2_ARVALID),
        .s_axi_awaddr(Conn2_AWADDR),
        .s_axi_awburst(Conn2_AWBURST),
        .s_axi_awcache(Conn2_AWCACHE),
        .s_axi_awid(Conn2_AWID),
        .s_axi_awlen(Conn2_AWLEN),
        .s_axi_awlock(Conn2_AWLOCK),
        .s_axi_awprot(Conn2_AWPROT),
        .s_axi_awqos(Conn2_AWQOS),
        .s_axi_awready(Conn2_AWREADY),
        .s_axi_awregion(Conn2_AWREGION),
        .s_axi_awsize(Conn2_AWSIZE),
        .s_axi_awvalid(Conn2_AWVALID),
        .s_axi_bid(Conn2_BID),
        .s_axi_bready(Conn2_BREADY),
        .s_axi_bresp(Conn2_BRESP),
        .s_axi_bvalid(Conn2_BVALID),
        .s_axi_rdata(Conn2_RDATA),
        .s_axi_rid(Conn2_RID),
        .s_axi_rlast(Conn2_RLAST),
        .s_axi_rready(Conn2_RREADY),
        .s_axi_rresp(Conn2_RRESP),
        .s_axi_rvalid(Conn2_RVALID),
        .s_axi_wdata(Conn2_WDATA),
        .s_axi_wlast(Conn2_WLAST),
        .s_axi_wready(Conn2_WREADY),
        .s_axi_wstrb(Conn2_WSTRB),
        .s_axi_wvalid(Conn2_WVALID));
  dpd_jesd_axi_interconnect_1_0 axi_interconnect_0
       (.ACLK(ddr4_0_c0_ddr4_ui_clk),
        .ARESETN(util_vector_logic_0_Res),
        .M00_ACLK(ddr4_0_c0_ddr4_ui_clk),
        .M00_ARESETN(util_vector_logic_0_Res),
        .M00_AXI_araddr(axi_interconnect_0_M00_AXI_ARADDR),
        .M00_AXI_arburst(axi_interconnect_0_M00_AXI_ARBURST),
        .M00_AXI_arcache(axi_interconnect_0_M00_AXI_ARCACHE),
        .M00_AXI_arid(axi_interconnect_0_M00_AXI_ARID),
        .M00_AXI_arlen(axi_interconnect_0_M00_AXI_ARLEN),
        .M00_AXI_arlock(axi_interconnect_0_M00_AXI_ARLOCK),
        .M00_AXI_arprot(axi_interconnect_0_M00_AXI_ARPROT),
        .M00_AXI_arqos(axi_interconnect_0_M00_AXI_ARQOS),
        .M00_AXI_arready(axi_interconnect_0_M00_AXI_ARREADY),
        .M00_AXI_arsize(axi_interconnect_0_M00_AXI_ARSIZE),
        .M00_AXI_arvalid(axi_interconnect_0_M00_AXI_ARVALID),
        .M00_AXI_awaddr(axi_interconnect_0_M00_AXI_AWADDR),
        .M00_AXI_awburst(axi_interconnect_0_M00_AXI_AWBURST),
        .M00_AXI_awcache(axi_interconnect_0_M00_AXI_AWCACHE),
        .M00_AXI_awid(axi_interconnect_0_M00_AXI_AWID),
        .M00_AXI_awlen(axi_interconnect_0_M00_AXI_AWLEN),
        .M00_AXI_awlock(axi_interconnect_0_M00_AXI_AWLOCK),
        .M00_AXI_awprot(axi_interconnect_0_M00_AXI_AWPROT),
        .M00_AXI_awqos(axi_interconnect_0_M00_AXI_AWQOS),
        .M00_AXI_awready(axi_interconnect_0_M00_AXI_AWREADY),
        .M00_AXI_awsize(axi_interconnect_0_M00_AXI_AWSIZE),
        .M00_AXI_awvalid(axi_interconnect_0_M00_AXI_AWVALID),
        .M00_AXI_bid(axi_interconnect_0_M00_AXI_BID),
        .M00_AXI_bready(axi_interconnect_0_M00_AXI_BREADY),
        .M00_AXI_bresp(axi_interconnect_0_M00_AXI_BRESP),
        .M00_AXI_bvalid(axi_interconnect_0_M00_AXI_BVALID),
        .M00_AXI_rdata(axi_interconnect_0_M00_AXI_RDATA),
        .M00_AXI_rid(axi_interconnect_0_M00_AXI_RID),
        .M00_AXI_rlast(axi_interconnect_0_M00_AXI_RLAST),
        .M00_AXI_rready(axi_interconnect_0_M00_AXI_RREADY),
        .M00_AXI_rresp(axi_interconnect_0_M00_AXI_RRESP),
        .M00_AXI_rvalid(axi_interconnect_0_M00_AXI_RVALID),
        .M00_AXI_wdata(axi_interconnect_0_M00_AXI_WDATA),
        .M00_AXI_wlast(axi_interconnect_0_M00_AXI_WLAST),
        .M00_AXI_wready(axi_interconnect_0_M00_AXI_WREADY),
        .M00_AXI_wstrb(axi_interconnect_0_M00_AXI_WSTRB),
        .M00_AXI_wvalid(axi_interconnect_0_M00_AXI_WVALID),
        .S00_ACLK(ddr4_0_c0_ddr4_ui_clk),
        .S00_ARESETN(util_vector_logic_0_Res),
        .S00_AXI_araddr(S00_AXI_0_1_ARADDR),
        .S00_AXI_arburst(S00_AXI_0_1_ARBURST),
        .S00_AXI_arcache(S00_AXI_0_1_ARCACHE),
        .S00_AXI_arid(S00_AXI_0_1_ARID),
        .S00_AXI_arlen(S00_AXI_0_1_ARLEN),
        .S00_AXI_arlock(S00_AXI_0_1_ARLOCK),
        .S00_AXI_arprot(S00_AXI_0_1_ARPROT),
        .S00_AXI_arqos(S00_AXI_0_1_ARQOS),
        .S00_AXI_arready(S00_AXI_0_1_ARREADY),
        .S00_AXI_arregion(S00_AXI_0_1_ARREGION),
        .S00_AXI_arsize(S00_AXI_0_1_ARSIZE),
        .S00_AXI_arvalid(S00_AXI_0_1_ARVALID),
        .S00_AXI_awaddr(S00_AXI_0_1_AWADDR),
        .S00_AXI_awburst(S00_AXI_0_1_AWBURST),
        .S00_AXI_awcache(S00_AXI_0_1_AWCACHE),
        .S00_AXI_awid(S00_AXI_0_1_AWID),
        .S00_AXI_awlen(S00_AXI_0_1_AWLEN),
        .S00_AXI_awlock(S00_AXI_0_1_AWLOCK),
        .S00_AXI_awprot(S00_AXI_0_1_AWPROT),
        .S00_AXI_awqos(S00_AXI_0_1_AWQOS),
        .S00_AXI_awready(S00_AXI_0_1_AWREADY),
        .S00_AXI_awregion(S00_AXI_0_1_AWREGION),
        .S00_AXI_awsize(S00_AXI_0_1_AWSIZE),
        .S00_AXI_awvalid(S00_AXI_0_1_AWVALID),
        .S00_AXI_bid(S00_AXI_0_1_BID),
        .S00_AXI_bready(S00_AXI_0_1_BREADY),
        .S00_AXI_bresp(S00_AXI_0_1_BRESP),
        .S00_AXI_bvalid(S00_AXI_0_1_BVALID),
        .S00_AXI_rdata(S00_AXI_0_1_RDATA),
        .S00_AXI_rid(S00_AXI_0_1_RID),
        .S00_AXI_rlast(S00_AXI_0_1_RLAST),
        .S00_AXI_rready(S00_AXI_0_1_RREADY),
        .S00_AXI_rresp(S00_AXI_0_1_RRESP),
        .S00_AXI_rvalid(S00_AXI_0_1_RVALID),
        .S00_AXI_wdata(S00_AXI_0_1_WDATA),
        .S00_AXI_wlast(S00_AXI_0_1_WLAST),
        .S00_AXI_wready(S00_AXI_0_1_WREADY),
        .S00_AXI_wstrb(S00_AXI_0_1_WSTRB),
        .S00_AXI_wvalid(S00_AXI_0_1_WVALID),
        .S01_ACLK(ddr4_0_c0_ddr4_ui_clk),
        .S01_ARESETN(util_vector_logic_0_Res),
        .S01_AXI_araddr(S01_AXI_0_1_ARADDR),
        .S01_AXI_arburst(S01_AXI_0_1_ARBURST),
        .S01_AXI_arcache(S01_AXI_0_1_ARCACHE),
        .S01_AXI_arid(S01_AXI_0_1_ARID),
        .S01_AXI_arlen(S01_AXI_0_1_ARLEN),
        .S01_AXI_arlock(S01_AXI_0_1_ARLOCK),
        .S01_AXI_arprot(S01_AXI_0_1_ARPROT),
        .S01_AXI_arqos(S01_AXI_0_1_ARQOS),
        .S01_AXI_arready(S01_AXI_0_1_ARREADY),
        .S01_AXI_arregion(S01_AXI_0_1_ARREGION),
        .S01_AXI_arsize(S01_AXI_0_1_ARSIZE),
        .S01_AXI_arvalid(S01_AXI_0_1_ARVALID),
        .S01_AXI_awaddr(S01_AXI_0_1_AWADDR),
        .S01_AXI_awburst(S01_AXI_0_1_AWBURST),
        .S01_AXI_awcache(S01_AXI_0_1_AWCACHE),
        .S01_AXI_awid(S01_AXI_0_1_AWID),
        .S01_AXI_awlen(S01_AXI_0_1_AWLEN),
        .S01_AXI_awlock(S01_AXI_0_1_AWLOCK),
        .S01_AXI_awprot(S01_AXI_0_1_AWPROT),
        .S01_AXI_awqos(S01_AXI_0_1_AWQOS),
        .S01_AXI_awready(S01_AXI_0_1_AWREADY),
        .S01_AXI_awregion(S01_AXI_0_1_AWREGION),
        .S01_AXI_awsize(S01_AXI_0_1_AWSIZE),
        .S01_AXI_awvalid(S01_AXI_0_1_AWVALID),
        .S01_AXI_bid(S01_AXI_0_1_BID),
        .S01_AXI_bready(S01_AXI_0_1_BREADY),
        .S01_AXI_bresp(S01_AXI_0_1_BRESP),
        .S01_AXI_bvalid(S01_AXI_0_1_BVALID),
        .S01_AXI_rdata(S01_AXI_0_1_RDATA),
        .S01_AXI_rid(S01_AXI_0_1_RID),
        .S01_AXI_rlast(S01_AXI_0_1_RLAST),
        .S01_AXI_rready(S01_AXI_0_1_RREADY),
        .S01_AXI_rresp(S01_AXI_0_1_RRESP),
        .S01_AXI_rvalid(S01_AXI_0_1_RVALID),
        .S01_AXI_wdata(S01_AXI_0_1_WDATA),
        .S01_AXI_wlast(S01_AXI_0_1_WLAST),
        .S01_AXI_wready(S01_AXI_0_1_WREADY),
        .S01_AXI_wstrb(S01_AXI_0_1_WSTRB),
        .S01_AXI_wvalid(S01_AXI_0_1_WVALID),
        .S02_ACLK(clk_wiz_0_clk_1x_out),
        .S02_ARESETN(proc_sys_reset_0_peripheral_reset),
        .S02_AXI_araddr(axi_dwidth_converter_0_M_AXI_ARADDR),
        .S02_AXI_arburst(axi_dwidth_converter_0_M_AXI_ARBURST),
        .S02_AXI_arcache(axi_dwidth_converter_0_M_AXI_ARCACHE),
        .S02_AXI_arlen(axi_dwidth_converter_0_M_AXI_ARLEN),
        .S02_AXI_arlock(axi_dwidth_converter_0_M_AXI_ARLOCK),
        .S02_AXI_arprot(axi_dwidth_converter_0_M_AXI_ARPROT),
        .S02_AXI_arqos(axi_dwidth_converter_0_M_AXI_ARQOS),
        .S02_AXI_arready(axi_dwidth_converter_0_M_AXI_ARREADY),
        .S02_AXI_arregion(axi_dwidth_converter_0_M_AXI_ARREGION),
        .S02_AXI_arsize(axi_dwidth_converter_0_M_AXI_ARSIZE),
        .S02_AXI_arvalid(axi_dwidth_converter_0_M_AXI_ARVALID),
        .S02_AXI_awaddr(axi_dwidth_converter_0_M_AXI_AWADDR),
        .S02_AXI_awburst(axi_dwidth_converter_0_M_AXI_AWBURST),
        .S02_AXI_awcache(axi_dwidth_converter_0_M_AXI_AWCACHE),
        .S02_AXI_awlen(axi_dwidth_converter_0_M_AXI_AWLEN),
        .S02_AXI_awlock(axi_dwidth_converter_0_M_AXI_AWLOCK),
        .S02_AXI_awprot(axi_dwidth_converter_0_M_AXI_AWPROT),
        .S02_AXI_awqos(axi_dwidth_converter_0_M_AXI_AWQOS),
        .S02_AXI_awready(axi_dwidth_converter_0_M_AXI_AWREADY),
        .S02_AXI_awregion(axi_dwidth_converter_0_M_AXI_AWREGION),
        .S02_AXI_awsize(axi_dwidth_converter_0_M_AXI_AWSIZE),
        .S02_AXI_awvalid(axi_dwidth_converter_0_M_AXI_AWVALID),
        .S02_AXI_bready(axi_dwidth_converter_0_M_AXI_BREADY),
        .S02_AXI_bresp(axi_dwidth_converter_0_M_AXI_BRESP),
        .S02_AXI_bvalid(axi_dwidth_converter_0_M_AXI_BVALID),
        .S02_AXI_rdata(axi_dwidth_converter_0_M_AXI_RDATA),
        .S02_AXI_rlast(axi_dwidth_converter_0_M_AXI_RLAST),
        .S02_AXI_rready(axi_dwidth_converter_0_M_AXI_RREADY),
        .S02_AXI_rresp(axi_dwidth_converter_0_M_AXI_RRESP),
        .S02_AXI_rvalid(axi_dwidth_converter_0_M_AXI_RVALID),
        .S02_AXI_wdata(axi_dwidth_converter_0_M_AXI_WDATA),
        .S02_AXI_wlast(axi_dwidth_converter_0_M_AXI_WLAST),
        .S02_AXI_wready(axi_dwidth_converter_0_M_AXI_WREADY),
        .S02_AXI_wstrb(axi_dwidth_converter_0_M_AXI_WSTRB),
        .S02_AXI_wvalid(axi_dwidth_converter_0_M_AXI_WVALID),
        .S03_ACLK(ddr4_0_c0_ddr4_ui_clk),
        .S03_ARESETN(util_vector_logic_0_Res),
        .S03_AXI_araddr(axi_dwidth_converter_1_M_AXI_ARADDR),
        .S03_AXI_arburst(axi_dwidth_converter_1_M_AXI_ARBURST),
        .S03_AXI_arcache(axi_dwidth_converter_1_M_AXI_ARCACHE),
        .S03_AXI_arlen(axi_dwidth_converter_1_M_AXI_ARLEN),
        .S03_AXI_arlock(axi_dwidth_converter_1_M_AXI_ARLOCK),
        .S03_AXI_arprot(axi_dwidth_converter_1_M_AXI_ARPROT),
        .S03_AXI_arqos(axi_dwidth_converter_1_M_AXI_ARQOS),
        .S03_AXI_arready(axi_dwidth_converter_1_M_AXI_ARREADY),
        .S03_AXI_arregion(axi_dwidth_converter_1_M_AXI_ARREGION),
        .S03_AXI_arsize(axi_dwidth_converter_1_M_AXI_ARSIZE),
        .S03_AXI_arvalid(axi_dwidth_converter_1_M_AXI_ARVALID),
        .S03_AXI_awaddr(axi_dwidth_converter_1_M_AXI_AWADDR),
        .S03_AXI_awburst(axi_dwidth_converter_1_M_AXI_AWBURST),
        .S03_AXI_awcache(axi_dwidth_converter_1_M_AXI_AWCACHE),
        .S03_AXI_awlen(axi_dwidth_converter_1_M_AXI_AWLEN),
        .S03_AXI_awlock(axi_dwidth_converter_1_M_AXI_AWLOCK),
        .S03_AXI_awprot(axi_dwidth_converter_1_M_AXI_AWPROT),
        .S03_AXI_awqos(axi_dwidth_converter_1_M_AXI_AWQOS),
        .S03_AXI_awready(axi_dwidth_converter_1_M_AXI_AWREADY),
        .S03_AXI_awregion(axi_dwidth_converter_1_M_AXI_AWREGION),
        .S03_AXI_awsize(axi_dwidth_converter_1_M_AXI_AWSIZE),
        .S03_AXI_awvalid(axi_dwidth_converter_1_M_AXI_AWVALID),
        .S03_AXI_bready(axi_dwidth_converter_1_M_AXI_BREADY),
        .S03_AXI_bresp(axi_dwidth_converter_1_M_AXI_BRESP),
        .S03_AXI_bvalid(axi_dwidth_converter_1_M_AXI_BVALID),
        .S03_AXI_rdata(axi_dwidth_converter_1_M_AXI_RDATA),
        .S03_AXI_rlast(axi_dwidth_converter_1_M_AXI_RLAST),
        .S03_AXI_rready(axi_dwidth_converter_1_M_AXI_RREADY),
        .S03_AXI_rresp(axi_dwidth_converter_1_M_AXI_RRESP),
        .S03_AXI_rvalid(axi_dwidth_converter_1_M_AXI_RVALID),
        .S03_AXI_wdata(axi_dwidth_converter_1_M_AXI_WDATA),
        .S03_AXI_wlast(axi_dwidth_converter_1_M_AXI_WLAST),
        .S03_AXI_wready(axi_dwidth_converter_1_M_AXI_WREADY),
        .S03_AXI_wstrb(axi_dwidth_converter_1_M_AXI_WSTRB),
        .S03_AXI_wvalid(axi_dwidth_converter_1_M_AXI_WVALID));
  dpd_jesd_axi_protocol_convert_2_0 axi_protocol_convert_0
       (.aclk(clk_wiz_0_clk_1x_out),
        .aresetn(proc_sys_reset_0_peripheral_reset),
        .m_axi_araddr(axi_protocol_convert_0_M_AXI_ARADDR),
        .m_axi_arburst(axi_protocol_convert_0_M_AXI_ARBURST),
        .m_axi_arcache(axi_protocol_convert_0_M_AXI_ARCACHE),
        .m_axi_arlen(axi_protocol_convert_0_M_AXI_ARLEN),
        .m_axi_arlock(axi_protocol_convert_0_M_AXI_ARLOCK),
        .m_axi_arprot(axi_protocol_convert_0_M_AXI_ARPROT),
        .m_axi_arqos(axi_protocol_convert_0_M_AXI_ARQOS),
        .m_axi_arready(axi_protocol_convert_0_M_AXI_ARREADY),
        .m_axi_arregion(axi_protocol_convert_0_M_AXI_ARREGION),
        .m_axi_arsize(axi_protocol_convert_0_M_AXI_ARSIZE),
        .m_axi_arvalid(axi_protocol_convert_0_M_AXI_ARVALID),
        .m_axi_awaddr(axi_protocol_convert_0_M_AXI_AWADDR),
        .m_axi_awburst(axi_protocol_convert_0_M_AXI_AWBURST),
        .m_axi_awcache(axi_protocol_convert_0_M_AXI_AWCACHE),
        .m_axi_awlen(axi_protocol_convert_0_M_AXI_AWLEN),
        .m_axi_awlock(axi_protocol_convert_0_M_AXI_AWLOCK),
        .m_axi_awprot(axi_protocol_convert_0_M_AXI_AWPROT),
        .m_axi_awqos(axi_protocol_convert_0_M_AXI_AWQOS),
        .m_axi_awready(axi_protocol_convert_0_M_AXI_AWREADY),
        .m_axi_awregion(axi_protocol_convert_0_M_AXI_AWREGION),
        .m_axi_awsize(axi_protocol_convert_0_M_AXI_AWSIZE),
        .m_axi_awvalid(axi_protocol_convert_0_M_AXI_AWVALID),
        .m_axi_bready(axi_protocol_convert_0_M_AXI_BREADY),
        .m_axi_bresp(axi_protocol_convert_0_M_AXI_BRESP),
        .m_axi_bvalid(axi_protocol_convert_0_M_AXI_BVALID),
        .m_axi_rdata(axi_protocol_convert_0_M_AXI_RDATA),
        .m_axi_rlast(axi_protocol_convert_0_M_AXI_RLAST),
        .m_axi_rready(axi_protocol_convert_0_M_AXI_RREADY),
        .m_axi_rresp(axi_protocol_convert_0_M_AXI_RRESP),
        .m_axi_rvalid(axi_protocol_convert_0_M_AXI_RVALID),
        .m_axi_wdata(axi_protocol_convert_0_M_AXI_WDATA),
        .m_axi_wlast(axi_protocol_convert_0_M_AXI_WLAST),
        .m_axi_wready(axi_protocol_convert_0_M_AXI_WREADY),
        .m_axi_wstrb(axi_protocol_convert_0_M_AXI_WSTRB),
        .m_axi_wvalid(axi_protocol_convert_0_M_AXI_WVALID),
        .s_axi_araddr(axi_interconnect_0_M04_AXI_ARADDR),
        .s_axi_arprot(axi_interconnect_0_M04_AXI_ARPROT),
        .s_axi_arready(axi_interconnect_0_M04_AXI_ARREADY),
        .s_axi_arvalid(axi_interconnect_0_M04_AXI_ARVALID),
        .s_axi_awaddr(axi_interconnect_0_M04_AXI_AWADDR),
        .s_axi_awprot(axi_interconnect_0_M04_AXI_AWPROT),
        .s_axi_awready(axi_interconnect_0_M04_AXI_AWREADY),
        .s_axi_awvalid(axi_interconnect_0_M04_AXI_AWVALID),
        .s_axi_bready(axi_interconnect_0_M04_AXI_BREADY),
        .s_axi_bresp(axi_interconnect_0_M04_AXI_BRESP),
        .s_axi_bvalid(axi_interconnect_0_M04_AXI_BVALID),
        .s_axi_rdata(axi_interconnect_0_M04_AXI_RDATA),
        .s_axi_rready(axi_interconnect_0_M04_AXI_RREADY),
        .s_axi_rresp(axi_interconnect_0_M04_AXI_RRESP),
        .s_axi_rvalid(axi_interconnect_0_M04_AXI_RVALID),
        .s_axi_wdata(axi_interconnect_0_M04_AXI_WDATA),
        .s_axi_wready(axi_interconnect_0_M04_AXI_WREADY),
        .s_axi_wstrb(axi_interconnect_0_M04_AXI_WSTRB),
        .s_axi_wvalid(axi_interconnect_0_M04_AXI_WVALID));
  dpd_jesd_ddr4_0_0 ddr4_0
       (.c0_ddr4_act_n(ddr4_0_C0_DDR4_ACT_N),
        .c0_ddr4_adr(ddr4_0_C0_DDR4_ADR),
        .c0_ddr4_aresetn(util_vector_logic_0_Res),
        .c0_ddr4_ba(ddr4_0_C0_DDR4_BA),
        .c0_ddr4_bg(ddr4_0_C0_DDR4_BG),
        .c0_ddr4_ck_c(ddr4_0_C0_DDR4_CK_C),
        .c0_ddr4_ck_t(ddr4_0_C0_DDR4_CK_T),
        .c0_ddr4_cke(ddr4_0_C0_DDR4_CKE),
        .c0_ddr4_cs_n(ddr4_0_C0_DDR4_CS_N),
        .c0_ddr4_dm_dbi_n(c0_ddr4_dm_n[3:0]),
        .c0_ddr4_dq(c0_ddr4_dq[31:0]),
        .c0_ddr4_dqs_c(c0_ddr4_dqs_c[3:0]),
        .c0_ddr4_dqs_t(c0_ddr4_dqs_t[3:0]),
        .c0_ddr4_odt(ddr4_0_C0_DDR4_ODT),
        .c0_ddr4_reset_n(ddr4_0_C0_DDR4_RESET_N),
        .c0_ddr4_s_axi_araddr(axi_interconnect_0_M00_AXI_ARADDR),
        .c0_ddr4_s_axi_arburst(axi_interconnect_0_M00_AXI_ARBURST),
        .c0_ddr4_s_axi_arcache(axi_interconnect_0_M00_AXI_ARCACHE),
        .c0_ddr4_s_axi_arid({1'b0,1'b0,axi_interconnect_0_M00_AXI_ARID}),
        .c0_ddr4_s_axi_arlen(axi_interconnect_0_M00_AXI_ARLEN),
        .c0_ddr4_s_axi_arlock(axi_interconnect_0_M00_AXI_ARLOCK),
        .c0_ddr4_s_axi_arprot(axi_interconnect_0_M00_AXI_ARPROT),
        .c0_ddr4_s_axi_arqos(axi_interconnect_0_M00_AXI_ARQOS),
        .c0_ddr4_s_axi_arready(axi_interconnect_0_M00_AXI_ARREADY),
        .c0_ddr4_s_axi_arsize(axi_interconnect_0_M00_AXI_ARSIZE),
        .c0_ddr4_s_axi_arvalid(axi_interconnect_0_M00_AXI_ARVALID),
        .c0_ddr4_s_axi_awaddr(axi_interconnect_0_M00_AXI_AWADDR),
        .c0_ddr4_s_axi_awburst(axi_interconnect_0_M00_AXI_AWBURST),
        .c0_ddr4_s_axi_awcache(axi_interconnect_0_M00_AXI_AWCACHE),
        .c0_ddr4_s_axi_awid({1'b0,1'b0,axi_interconnect_0_M00_AXI_AWID}),
        .c0_ddr4_s_axi_awlen(axi_interconnect_0_M00_AXI_AWLEN),
        .c0_ddr4_s_axi_awlock(axi_interconnect_0_M00_AXI_AWLOCK),
        .c0_ddr4_s_axi_awprot(axi_interconnect_0_M00_AXI_AWPROT),
        .c0_ddr4_s_axi_awqos(axi_interconnect_0_M00_AXI_AWQOS),
        .c0_ddr4_s_axi_awready(axi_interconnect_0_M00_AXI_AWREADY),
        .c0_ddr4_s_axi_awsize(axi_interconnect_0_M00_AXI_AWSIZE),
        .c0_ddr4_s_axi_awvalid(axi_interconnect_0_M00_AXI_AWVALID),
        .c0_ddr4_s_axi_bid(axi_interconnect_0_M00_AXI_BID),
        .c0_ddr4_s_axi_bready(axi_interconnect_0_M00_AXI_BREADY),
        .c0_ddr4_s_axi_bresp(axi_interconnect_0_M00_AXI_BRESP),
        .c0_ddr4_s_axi_bvalid(axi_interconnect_0_M00_AXI_BVALID),
        .c0_ddr4_s_axi_rdata(axi_interconnect_0_M00_AXI_RDATA),
        .c0_ddr4_s_axi_rid(axi_interconnect_0_M00_AXI_RID),
        .c0_ddr4_s_axi_rlast(axi_interconnect_0_M00_AXI_RLAST),
        .c0_ddr4_s_axi_rready(axi_interconnect_0_M00_AXI_RREADY),
        .c0_ddr4_s_axi_rresp(axi_interconnect_0_M00_AXI_RRESP),
        .c0_ddr4_s_axi_rvalid(axi_interconnect_0_M00_AXI_RVALID),
        .c0_ddr4_s_axi_wdata(axi_interconnect_0_M00_AXI_WDATA),
        .c0_ddr4_s_axi_wlast(axi_interconnect_0_M00_AXI_WLAST),
        .c0_ddr4_s_axi_wready(axi_interconnect_0_M00_AXI_WREADY),
        .c0_ddr4_s_axi_wstrb(axi_interconnect_0_M00_AXI_WSTRB),
        .c0_ddr4_s_axi_wvalid(axi_interconnect_0_M00_AXI_WVALID),
        .c0_ddr4_ui_clk(ddr4_0_c0_ddr4_ui_clk),
        .c0_ddr4_ui_clk_sync_rst(ddr4_0_c0_ddr4_ui_clk_sync_rst),
        .c0_init_calib_complete(ddr4_0_c0_init_calib_complete),
        .c0_sys_clk_n(Conn1_CLK_N),
        .c0_sys_clk_p(Conn1_CLK_P),
        .sys_rst(sys_rst_0_1));
  dpd_jesd_proc_sys_reset_0_2 proc_sys_reset_0
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(ddr4_0_c0_ddr4_ui_clk_sync_rst),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(util_vector_logic_0_Res),
        .slowest_sync_clk(ddr4_0_c0_ddr4_ui_clk));
endmodule

module dma_subsystem_imp_PB73MJ
   (BRAM_PORTA_0_addr,
    BRAM_PORTA_0_clk,
    BRAM_PORTA_0_din,
    BRAM_PORTA_0_dout,
    BRAM_PORTA_0_en,
    BRAM_PORTA_0_rst,
    BRAM_PORTA_0_we,
    M00_AXI_araddr,
    M00_AXI_arburst,
    M00_AXI_arcache,
    M00_AXI_arlen,
    M00_AXI_arlock,
    M00_AXI_arprot,
    M00_AXI_arqos,
    M00_AXI_arready,
    M00_AXI_arsize,
    M00_AXI_arvalid,
    M00_AXI_awaddr,
    M00_AXI_awburst,
    M00_AXI_awcache,
    M00_AXI_awlen,
    M00_AXI_awlock,
    M00_AXI_awprot,
    M00_AXI_awqos,
    M00_AXI_awready,
    M00_AXI_awsize,
    M00_AXI_awvalid,
    M00_AXI_bready,
    M00_AXI_bresp,
    M00_AXI_bvalid,
    M00_AXI_rdata,
    M00_AXI_rlast,
    M00_AXI_rready,
    M00_AXI_rresp,
    M00_AXI_rvalid,
    M00_AXI_wdata,
    M00_AXI_wlast,
    M00_AXI_wready,
    M00_AXI_wstrb,
    M00_AXI_wvalid,
    M_AXIS_MM2S_tdata,
    M_AXIS_MM2S_tkeep,
    M_AXIS_MM2S_tlast,
    M_AXIS_MM2S_tready,
    M_AXIS_MM2S_tvalid,
    S00_AXI_araddr,
    S00_AXI_arburst,
    S00_AXI_arcache,
    S00_AXI_arid,
    S00_AXI_arlen,
    S00_AXI_arlock,
    S00_AXI_arprot,
    S00_AXI_arqos,
    S00_AXI_arready,
    S00_AXI_arsize,
    S00_AXI_aruser,
    S00_AXI_arvalid,
    S00_AXI_awaddr,
    S00_AXI_awburst,
    S00_AXI_awcache,
    S00_AXI_awid,
    S00_AXI_awlen,
    S00_AXI_awlock,
    S00_AXI_awprot,
    S00_AXI_awqos,
    S00_AXI_awready,
    S00_AXI_awsize,
    S00_AXI_awuser,
    S00_AXI_awvalid,
    S00_AXI_bid,
    S00_AXI_bready,
    S00_AXI_bresp,
    S00_AXI_bvalid,
    S00_AXI_rdata,
    S00_AXI_rid,
    S00_AXI_rlast,
    S00_AXI_rready,
    S00_AXI_rresp,
    S00_AXI_rvalid,
    S00_AXI_wdata,
    S00_AXI_wlast,
    S00_AXI_wready,
    S00_AXI_wstrb,
    S00_AXI_wvalid,
    S_AXIS_S2MM_tdata,
    S_AXIS_S2MM_tkeep,
    S_AXIS_S2MM_tlast,
    S_AXIS_S2MM_tready,
    S_AXIS_S2MM_tvalid,
    aresetn,
    aresetn1,
    clk_245M,
    dout,
    dout1,
    dout2,
    mm2s_reset_n,
    nvme0_irq,
    s2mm_reset_n);
  output [14:0]BRAM_PORTA_0_addr;
  output BRAM_PORTA_0_clk;
  output [31:0]BRAM_PORTA_0_din;
  input [31:0]BRAM_PORTA_0_dout;
  output BRAM_PORTA_0_en;
  output BRAM_PORTA_0_rst;
  output [3:0]BRAM_PORTA_0_we;
  output [48:0]M00_AXI_araddr;
  output [1:0]M00_AXI_arburst;
  output [3:0]M00_AXI_arcache;
  output [7:0]M00_AXI_arlen;
  output [0:0]M00_AXI_arlock;
  output [2:0]M00_AXI_arprot;
  output [3:0]M00_AXI_arqos;
  input M00_AXI_arready;
  output [2:0]M00_AXI_arsize;
  output M00_AXI_arvalid;
  output [48:0]M00_AXI_awaddr;
  output [1:0]M00_AXI_awburst;
  output [3:0]M00_AXI_awcache;
  output [7:0]M00_AXI_awlen;
  output [0:0]M00_AXI_awlock;
  output [2:0]M00_AXI_awprot;
  output [3:0]M00_AXI_awqos;
  input M00_AXI_awready;
  output [2:0]M00_AXI_awsize;
  output M00_AXI_awvalid;
  output M00_AXI_bready;
  input [1:0]M00_AXI_bresp;
  input M00_AXI_bvalid;
  input [127:0]M00_AXI_rdata;
  input M00_AXI_rlast;
  output M00_AXI_rready;
  input [1:0]M00_AXI_rresp;
  input M00_AXI_rvalid;
  output [127:0]M00_AXI_wdata;
  output M00_AXI_wlast;
  input M00_AXI_wready;
  output [15:0]M00_AXI_wstrb;
  output M00_AXI_wvalid;
  output [127:0]M_AXIS_MM2S_tdata;
  output [15:0]M_AXIS_MM2S_tkeep;
  output M_AXIS_MM2S_tlast;
  input M_AXIS_MM2S_tready;
  output M_AXIS_MM2S_tvalid;
  input [39:0]S00_AXI_araddr;
  input [1:0]S00_AXI_arburst;
  input [3:0]S00_AXI_arcache;
  input [15:0]S00_AXI_arid;
  input [7:0]S00_AXI_arlen;
  input [0:0]S00_AXI_arlock;
  input [2:0]S00_AXI_arprot;
  input [3:0]S00_AXI_arqos;
  output [0:0]S00_AXI_arready;
  input [2:0]S00_AXI_arsize;
  input [15:0]S00_AXI_aruser;
  input [0:0]S00_AXI_arvalid;
  input [39:0]S00_AXI_awaddr;
  input [1:0]S00_AXI_awburst;
  input [3:0]S00_AXI_awcache;
  input [15:0]S00_AXI_awid;
  input [7:0]S00_AXI_awlen;
  input [0:0]S00_AXI_awlock;
  input [2:0]S00_AXI_awprot;
  input [3:0]S00_AXI_awqos;
  output [0:0]S00_AXI_awready;
  input [2:0]S00_AXI_awsize;
  input [15:0]S00_AXI_awuser;
  input [0:0]S00_AXI_awvalid;
  output [15:0]S00_AXI_bid;
  input [0:0]S00_AXI_bready;
  output [1:0]S00_AXI_bresp;
  output [0:0]S00_AXI_bvalid;
  output [31:0]S00_AXI_rdata;
  output [15:0]S00_AXI_rid;
  output [0:0]S00_AXI_rlast;
  input [0:0]S00_AXI_rready;
  output [1:0]S00_AXI_rresp;
  output [0:0]S00_AXI_rvalid;
  input [31:0]S00_AXI_wdata;
  input [0:0]S00_AXI_wlast;
  output [0:0]S00_AXI_wready;
  input [3:0]S00_AXI_wstrb;
  input [0:0]S00_AXI_wvalid;
  input [127:0]S_AXIS_S2MM_tdata;
  input [15:0]S_AXIS_S2MM_tkeep;
  input S_AXIS_S2MM_tlast;
  output S_AXIS_S2MM_tready;
  input S_AXIS_S2MM_tvalid;
  input aresetn;
  input aresetn1;
  input clk_245M;
  output [3:0]dout;
  output [3:0]dout1;
  output [2:0]dout2;
  output mm2s_reset_n;
  input [0:0]nvme0_irq;
  output s2mm_reset_n;

  wire [14:0]Conn1_ADDR;
  wire Conn1_CLK;
  wire [31:0]Conn1_DIN;
  wire [31:0]Conn1_DOUT;
  wire Conn1_EN;
  wire Conn1_RST;
  wire [3:0]Conn1_WE;
  wire [0:0]In3_0_1;
  wire [127:0]S_AXIS_S2MM_1_TDATA;
  wire [15:0]S_AXIS_S2MM_1_TKEEP;
  wire S_AXIS_S2MM_1_TLAST;
  wire S_AXIS_S2MM_1_TREADY;
  wire S_AXIS_S2MM_1_TVALID;
  wire [3:0]axcache_coherent_dout;
  wire [39:0]axi_crossbar_0_M00_AXI_ARADDR;
  wire [1:0]axi_crossbar_0_M00_AXI_ARBURST;
  wire [3:0]axi_crossbar_0_M00_AXI_ARCACHE;
  wire [15:0]axi_crossbar_0_M00_AXI_ARID;
  wire [7:0]axi_crossbar_0_M00_AXI_ARLEN;
  wire [0:0]axi_crossbar_0_M00_AXI_ARLOCK;
  wire [2:0]axi_crossbar_0_M00_AXI_ARPROT;
  wire [3:0]axi_crossbar_0_M00_AXI_ARQOS;
  wire axi_crossbar_0_M00_AXI_ARREADY;
  wire [3:0]axi_crossbar_0_M00_AXI_ARREGION;
  wire [2:0]axi_crossbar_0_M00_AXI_ARSIZE;
  wire [0:0]axi_crossbar_0_M00_AXI_ARVALID;
  wire [39:0]axi_crossbar_0_M00_AXI_AWADDR;
  wire [1:0]axi_crossbar_0_M00_AXI_AWBURST;
  wire [3:0]axi_crossbar_0_M00_AXI_AWCACHE;
  wire [15:0]axi_crossbar_0_M00_AXI_AWID;
  wire [7:0]axi_crossbar_0_M00_AXI_AWLEN;
  wire [0:0]axi_crossbar_0_M00_AXI_AWLOCK;
  wire [2:0]axi_crossbar_0_M00_AXI_AWPROT;
  wire [3:0]axi_crossbar_0_M00_AXI_AWQOS;
  wire axi_crossbar_0_M00_AXI_AWREADY;
  wire [3:0]axi_crossbar_0_M00_AXI_AWREGION;
  wire [2:0]axi_crossbar_0_M00_AXI_AWSIZE;
  wire [0:0]axi_crossbar_0_M00_AXI_AWVALID;
  wire [15:0]axi_crossbar_0_M00_AXI_BID;
  wire [0:0]axi_crossbar_0_M00_AXI_BREADY;
  wire [1:0]axi_crossbar_0_M00_AXI_BRESP;
  wire axi_crossbar_0_M00_AXI_BVALID;
  wire [31:0]axi_crossbar_0_M00_AXI_RDATA;
  wire [15:0]axi_crossbar_0_M00_AXI_RID;
  wire axi_crossbar_0_M00_AXI_RLAST;
  wire [0:0]axi_crossbar_0_M00_AXI_RREADY;
  wire [1:0]axi_crossbar_0_M00_AXI_RRESP;
  wire axi_crossbar_0_M00_AXI_RVALID;
  wire [31:0]axi_crossbar_0_M00_AXI_WDATA;
  wire [0:0]axi_crossbar_0_M00_AXI_WLAST;
  wire axi_crossbar_0_M00_AXI_WREADY;
  wire [3:0]axi_crossbar_0_M00_AXI_WSTRB;
  wire [0:0]axi_crossbar_0_M00_AXI_WVALID;
  wire [79:40]axi_crossbar_0_M01_AXI_ARADDR;
  wire [3:2]axi_crossbar_0_M01_AXI_ARBURST;
  wire [7:4]axi_crossbar_0_M01_AXI_ARCACHE;
  wire [31:16]axi_crossbar_0_M01_AXI_ARID;
  wire [15:8]axi_crossbar_0_M01_AXI_ARLEN;
  wire [1:1]axi_crossbar_0_M01_AXI_ARLOCK;
  wire [5:3]axi_crossbar_0_M01_AXI_ARPROT;
  wire axi_crossbar_0_M01_AXI_ARREADY;
  wire [5:3]axi_crossbar_0_M01_AXI_ARSIZE;
  wire [1:1]axi_crossbar_0_M01_AXI_ARVALID;
  wire [79:40]axi_crossbar_0_M01_AXI_AWADDR;
  wire [3:2]axi_crossbar_0_M01_AXI_AWBURST;
  wire [7:4]axi_crossbar_0_M01_AXI_AWCACHE;
  wire [31:16]axi_crossbar_0_M01_AXI_AWID;
  wire [15:8]axi_crossbar_0_M01_AXI_AWLEN;
  wire [1:1]axi_crossbar_0_M01_AXI_AWLOCK;
  wire [5:3]axi_crossbar_0_M01_AXI_AWPROT;
  wire axi_crossbar_0_M01_AXI_AWREADY;
  wire [5:3]axi_crossbar_0_M01_AXI_AWSIZE;
  wire [1:1]axi_crossbar_0_M01_AXI_AWVALID;
  wire [15:0]axi_crossbar_0_M01_AXI_BID;
  wire [1:1]axi_crossbar_0_M01_AXI_BREADY;
  wire [1:0]axi_crossbar_0_M01_AXI_BRESP;
  wire axi_crossbar_0_M01_AXI_BVALID;
  wire [31:0]axi_crossbar_0_M01_AXI_RDATA;
  wire [15:0]axi_crossbar_0_M01_AXI_RID;
  wire axi_crossbar_0_M01_AXI_RLAST;
  wire [1:1]axi_crossbar_0_M01_AXI_RREADY;
  wire [1:0]axi_crossbar_0_M01_AXI_RRESP;
  wire axi_crossbar_0_M01_AXI_RVALID;
  wire [63:32]axi_crossbar_0_M01_AXI_WDATA;
  wire [1:1]axi_crossbar_0_M01_AXI_WLAST;
  wire axi_crossbar_0_M01_AXI_WREADY;
  wire [7:4]axi_crossbar_0_M01_AXI_WSTRB;
  wire [1:1]axi_crossbar_0_M01_AXI_WVALID;
  wire [127:0]axi_dma_0_M_AXIS_MM2S_TDATA;
  wire [15:0]axi_dma_0_M_AXIS_MM2S_TKEEP;
  wire axi_dma_0_M_AXIS_MM2S_TLAST;
  wire axi_dma_0_M_AXIS_MM2S_TREADY;
  wire axi_dma_0_M_AXIS_MM2S_TVALID;
  wire [31:0]axi_dma_0_M_AXI_MM2S_ARADDR;
  wire [1:0]axi_dma_0_M_AXI_MM2S_ARBURST;
  wire [3:0]axi_dma_0_M_AXI_MM2S_ARCACHE;
  wire [7:0]axi_dma_0_M_AXI_MM2S_ARLEN;
  wire [2:0]axi_dma_0_M_AXI_MM2S_ARPROT;
  wire axi_dma_0_M_AXI_MM2S_ARREADY;
  wire [2:0]axi_dma_0_M_AXI_MM2S_ARSIZE;
  wire axi_dma_0_M_AXI_MM2S_ARVALID;
  wire [127:0]axi_dma_0_M_AXI_MM2S_RDATA;
  wire axi_dma_0_M_AXI_MM2S_RLAST;
  wire axi_dma_0_M_AXI_MM2S_RREADY;
  wire [1:0]axi_dma_0_M_AXI_MM2S_RRESP;
  wire axi_dma_0_M_AXI_MM2S_RVALID;
  wire [31:0]axi_dma_0_M_AXI_S2MM_AWADDR;
  wire [1:0]axi_dma_0_M_AXI_S2MM_AWBURST;
  wire [3:0]axi_dma_0_M_AXI_S2MM_AWCACHE;
  wire [7:0]axi_dma_0_M_AXI_S2MM_AWLEN;
  wire [2:0]axi_dma_0_M_AXI_S2MM_AWPROT;
  wire axi_dma_0_M_AXI_S2MM_AWREADY;
  wire [2:0]axi_dma_0_M_AXI_S2MM_AWSIZE;
  wire axi_dma_0_M_AXI_S2MM_AWVALID;
  wire axi_dma_0_M_AXI_S2MM_BREADY;
  wire [1:0]axi_dma_0_M_AXI_S2MM_BRESP;
  wire axi_dma_0_M_AXI_S2MM_BVALID;
  wire [127:0]axi_dma_0_M_AXI_S2MM_WDATA;
  wire axi_dma_0_M_AXI_S2MM_WLAST;
  wire axi_dma_0_M_AXI_S2MM_WREADY;
  wire [15:0]axi_dma_0_M_AXI_S2MM_WSTRB;
  wire axi_dma_0_M_AXI_S2MM_WVALID;
  wire [31:0]axi_dma_0_M_AXI_SG_ARADDR;
  wire [1:0]axi_dma_0_M_AXI_SG_ARBURST;
  wire [3:0]axi_dma_0_M_AXI_SG_ARCACHE;
  wire [7:0]axi_dma_0_M_AXI_SG_ARLEN;
  wire [2:0]axi_dma_0_M_AXI_SG_ARPROT;
  wire axi_dma_0_M_AXI_SG_ARREADY;
  wire [2:0]axi_dma_0_M_AXI_SG_ARSIZE;
  wire axi_dma_0_M_AXI_SG_ARVALID;
  wire [31:0]axi_dma_0_M_AXI_SG_AWADDR;
  wire [1:0]axi_dma_0_M_AXI_SG_AWBURST;
  wire [3:0]axi_dma_0_M_AXI_SG_AWCACHE;
  wire [7:0]axi_dma_0_M_AXI_SG_AWLEN;
  wire [2:0]axi_dma_0_M_AXI_SG_AWPROT;
  wire axi_dma_0_M_AXI_SG_AWREADY;
  wire [2:0]axi_dma_0_M_AXI_SG_AWSIZE;
  wire axi_dma_0_M_AXI_SG_AWVALID;
  wire axi_dma_0_M_AXI_SG_BREADY;
  wire [1:0]axi_dma_0_M_AXI_SG_BRESP;
  wire axi_dma_0_M_AXI_SG_BVALID;
  wire [31:0]axi_dma_0_M_AXI_SG_RDATA;
  wire axi_dma_0_M_AXI_SG_RLAST;
  wire axi_dma_0_M_AXI_SG_RREADY;
  wire [1:0]axi_dma_0_M_AXI_SG_RRESP;
  wire axi_dma_0_M_AXI_SG_RVALID;
  wire [31:0]axi_dma_0_M_AXI_SG_WDATA;
  wire axi_dma_0_M_AXI_SG_WLAST;
  wire axi_dma_0_M_AXI_SG_WREADY;
  wire [3:0]axi_dma_0_M_AXI_SG_WSTRB;
  wire axi_dma_0_M_AXI_SG_WVALID;
  wire axi_dma_0_mm2s_introut;
  wire axi_dma_0_mm2s_prmry_reset_out_n;
  wire axi_dma_0_s2mm_introut;
  wire axi_dma_0_s2mm_prmry_reset_out_n;
  wire [31:0]axi_protocol_convert_1_M_AXI_ARADDR;
  wire axi_protocol_convert_1_M_AXI_ARREADY;
  wire axi_protocol_convert_1_M_AXI_ARVALID;
  wire [31:0]axi_protocol_convert_1_M_AXI_AWADDR;
  wire axi_protocol_convert_1_M_AXI_AWREADY;
  wire axi_protocol_convert_1_M_AXI_AWVALID;
  wire axi_protocol_convert_1_M_AXI_BREADY;
  wire [1:0]axi_protocol_convert_1_M_AXI_BRESP;
  wire axi_protocol_convert_1_M_AXI_BVALID;
  wire [31:0]axi_protocol_convert_1_M_AXI_RDATA;
  wire axi_protocol_convert_1_M_AXI_RREADY;
  wire [1:0]axi_protocol_convert_1_M_AXI_RRESP;
  wire axi_protocol_convert_1_M_AXI_RVALID;
  wire [31:0]axi_protocol_convert_1_M_AXI_WDATA;
  wire axi_protocol_convert_1_M_AXI_WREADY;
  wire axi_protocol_convert_1_M_AXI_WVALID;
  wire [48:0]axi_smc_M00_AXI_ARADDR;
  wire [1:0]axi_smc_M00_AXI_ARBURST;
  wire [3:0]axi_smc_M00_AXI_ARCACHE;
  wire [7:0]axi_smc_M00_AXI_ARLEN;
  wire [0:0]axi_smc_M00_AXI_ARLOCK;
  wire [2:0]axi_smc_M00_AXI_ARPROT;
  wire [3:0]axi_smc_M00_AXI_ARQOS;
  wire axi_smc_M00_AXI_ARREADY;
  wire [2:0]axi_smc_M00_AXI_ARSIZE;
  wire axi_smc_M00_AXI_ARVALID;
  wire [48:0]axi_smc_M00_AXI_AWADDR;
  wire [1:0]axi_smc_M00_AXI_AWBURST;
  wire [3:0]axi_smc_M00_AXI_AWCACHE;
  wire [7:0]axi_smc_M00_AXI_AWLEN;
  wire [0:0]axi_smc_M00_AXI_AWLOCK;
  wire [2:0]axi_smc_M00_AXI_AWPROT;
  wire [3:0]axi_smc_M00_AXI_AWQOS;
  wire axi_smc_M00_AXI_AWREADY;
  wire [2:0]axi_smc_M00_AXI_AWSIZE;
  wire axi_smc_M00_AXI_AWVALID;
  wire axi_smc_M00_AXI_BREADY;
  wire [1:0]axi_smc_M00_AXI_BRESP;
  wire axi_smc_M00_AXI_BVALID;
  wire [127:0]axi_smc_M00_AXI_RDATA;
  wire axi_smc_M00_AXI_RLAST;
  wire axi_smc_M00_AXI_RREADY;
  wire [1:0]axi_smc_M00_AXI_RRESP;
  wire axi_smc_M00_AXI_RVALID;
  wire [127:0]axi_smc_M00_AXI_WDATA;
  wire axi_smc_M00_AXI_WLAST;
  wire axi_smc_M00_AXI_WREADY;
  wire [15:0]axi_smc_M00_AXI_WSTRB;
  wire axi_smc_M00_AXI_WVALID;
  wire clk_wiz_1_clk_245M;
  wire [3:0]intr_comb_dout;
  wire proc_sys_reset_1_interconnect_aresetn;
  wire proc_sys_reset_1_peripheral_aresetn;
  wire [2:0]xlconstant_1_dout;
  wire [39:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARADDR;
  wire [1:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARBURST;
  wire [3:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARCACHE;
  wire [15:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARID;
  wire [7:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARLEN;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARLOCK;
  wire [2:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARPROT;
  wire [3:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARQOS;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARREADY;
  wire [2:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARSIZE;
  wire [15:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARUSER;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARVALID;
  wire [39:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWADDR;
  wire [1:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWBURST;
  wire [3:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWCACHE;
  wire [15:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWID;
  wire [7:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWLEN;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWLOCK;
  wire [2:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWPROT;
  wire [3:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWQOS;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWREADY;
  wire [2:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWSIZE;
  wire [15:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWUSER;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWVALID;
  wire [15:0]zynq_ultra_ps_M_AXI_HPM1_FPD_BID;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_BREADY;
  wire [1:0]zynq_ultra_ps_M_AXI_HPM1_FPD_BRESP;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_BVALID;
  wire [31:0]zynq_ultra_ps_M_AXI_HPM1_FPD_RDATA;
  wire [15:0]zynq_ultra_ps_M_AXI_HPM1_FPD_RID;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_RLAST;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_RREADY;
  wire [1:0]zynq_ultra_ps_M_AXI_HPM1_FPD_RRESP;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_RVALID;
  wire [31:0]zynq_ultra_ps_M_AXI_HPM1_FPD_WDATA;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_WLAST;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_WREADY;
  wire [3:0]zynq_ultra_ps_M_AXI_HPM1_FPD_WSTRB;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_WVALID;

  assign BRAM_PORTA_0_addr[14:0] = Conn1_ADDR;
  assign BRAM_PORTA_0_clk = Conn1_CLK;
  assign BRAM_PORTA_0_din[31:0] = Conn1_DIN;
  assign BRAM_PORTA_0_en = Conn1_EN;
  assign BRAM_PORTA_0_rst = Conn1_RST;
  assign BRAM_PORTA_0_we[3:0] = Conn1_WE;
  assign Conn1_DOUT = BRAM_PORTA_0_dout[31:0];
  assign In3_0_1 = nvme0_irq[0];
  assign M00_AXI_araddr[48:0] = axi_smc_M00_AXI_ARADDR;
  assign M00_AXI_arburst[1:0] = axi_smc_M00_AXI_ARBURST;
  assign M00_AXI_arcache[3:0] = axi_smc_M00_AXI_ARCACHE;
  assign M00_AXI_arlen[7:0] = axi_smc_M00_AXI_ARLEN;
  assign M00_AXI_arlock[0] = axi_smc_M00_AXI_ARLOCK;
  assign M00_AXI_arprot[2:0] = axi_smc_M00_AXI_ARPROT;
  assign M00_AXI_arqos[3:0] = axi_smc_M00_AXI_ARQOS;
  assign M00_AXI_arsize[2:0] = axi_smc_M00_AXI_ARSIZE;
  assign M00_AXI_arvalid = axi_smc_M00_AXI_ARVALID;
  assign M00_AXI_awaddr[48:0] = axi_smc_M00_AXI_AWADDR;
  assign M00_AXI_awburst[1:0] = axi_smc_M00_AXI_AWBURST;
  assign M00_AXI_awcache[3:0] = axi_smc_M00_AXI_AWCACHE;
  assign M00_AXI_awlen[7:0] = axi_smc_M00_AXI_AWLEN;
  assign M00_AXI_awlock[0] = axi_smc_M00_AXI_AWLOCK;
  assign M00_AXI_awprot[2:0] = axi_smc_M00_AXI_AWPROT;
  assign M00_AXI_awqos[3:0] = axi_smc_M00_AXI_AWQOS;
  assign M00_AXI_awsize[2:0] = axi_smc_M00_AXI_AWSIZE;
  assign M00_AXI_awvalid = axi_smc_M00_AXI_AWVALID;
  assign M00_AXI_bready = axi_smc_M00_AXI_BREADY;
  assign M00_AXI_rready = axi_smc_M00_AXI_RREADY;
  assign M00_AXI_wdata[127:0] = axi_smc_M00_AXI_WDATA;
  assign M00_AXI_wlast = axi_smc_M00_AXI_WLAST;
  assign M00_AXI_wstrb[15:0] = axi_smc_M00_AXI_WSTRB;
  assign M00_AXI_wvalid = axi_smc_M00_AXI_WVALID;
  assign M_AXIS_MM2S_tdata[127:0] = axi_dma_0_M_AXIS_MM2S_TDATA;
  assign M_AXIS_MM2S_tkeep[15:0] = axi_dma_0_M_AXIS_MM2S_TKEEP;
  assign M_AXIS_MM2S_tlast = axi_dma_0_M_AXIS_MM2S_TLAST;
  assign M_AXIS_MM2S_tvalid = axi_dma_0_M_AXIS_MM2S_TVALID;
  assign S00_AXI_arready[0] = zynq_ultra_ps_M_AXI_HPM1_FPD_ARREADY;
  assign S00_AXI_awready[0] = zynq_ultra_ps_M_AXI_HPM1_FPD_AWREADY;
  assign S00_AXI_bid[15:0] = zynq_ultra_ps_M_AXI_HPM1_FPD_BID;
  assign S00_AXI_bresp[1:0] = zynq_ultra_ps_M_AXI_HPM1_FPD_BRESP;
  assign S00_AXI_bvalid[0] = zynq_ultra_ps_M_AXI_HPM1_FPD_BVALID;
  assign S00_AXI_rdata[31:0] = zynq_ultra_ps_M_AXI_HPM1_FPD_RDATA;
  assign S00_AXI_rid[15:0] = zynq_ultra_ps_M_AXI_HPM1_FPD_RID;
  assign S00_AXI_rlast[0] = zynq_ultra_ps_M_AXI_HPM1_FPD_RLAST;
  assign S00_AXI_rresp[1:0] = zynq_ultra_ps_M_AXI_HPM1_FPD_RRESP;
  assign S00_AXI_rvalid[0] = zynq_ultra_ps_M_AXI_HPM1_FPD_RVALID;
  assign S00_AXI_wready[0] = zynq_ultra_ps_M_AXI_HPM1_FPD_WREADY;
  assign S_AXIS_S2MM_1_TDATA = S_AXIS_S2MM_tdata[127:0];
  assign S_AXIS_S2MM_1_TKEEP = S_AXIS_S2MM_tkeep[15:0];
  assign S_AXIS_S2MM_1_TLAST = S_AXIS_S2MM_tlast;
  assign S_AXIS_S2MM_1_TVALID = S_AXIS_S2MM_tvalid;
  assign S_AXIS_S2MM_tready = S_AXIS_S2MM_1_TREADY;
  assign axi_dma_0_M_AXIS_MM2S_TREADY = M_AXIS_MM2S_tready;
  assign axi_smc_M00_AXI_ARREADY = M00_AXI_arready;
  assign axi_smc_M00_AXI_AWREADY = M00_AXI_awready;
  assign axi_smc_M00_AXI_BRESP = M00_AXI_bresp[1:0];
  assign axi_smc_M00_AXI_BVALID = M00_AXI_bvalid;
  assign axi_smc_M00_AXI_RDATA = M00_AXI_rdata[127:0];
  assign axi_smc_M00_AXI_RLAST = M00_AXI_rlast;
  assign axi_smc_M00_AXI_RRESP = M00_AXI_rresp[1:0];
  assign axi_smc_M00_AXI_RVALID = M00_AXI_rvalid;
  assign axi_smc_M00_AXI_WREADY = M00_AXI_wready;
  assign clk_wiz_1_clk_245M = clk_245M;
  assign dout[3:0] = intr_comb_dout;
  assign dout1[3:0] = axcache_coherent_dout;
  assign dout2[2:0] = xlconstant_1_dout;
  assign mm2s_reset_n = axi_dma_0_mm2s_prmry_reset_out_n;
  assign proc_sys_reset_1_interconnect_aresetn = aresetn;
  assign proc_sys_reset_1_peripheral_aresetn = aresetn1;
  assign s2mm_reset_n = axi_dma_0_s2mm_prmry_reset_out_n;
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_ARADDR = S00_AXI_araddr[39:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_ARBURST = S00_AXI_arburst[1:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_ARCACHE = S00_AXI_arcache[3:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_ARID = S00_AXI_arid[15:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_ARLEN = S00_AXI_arlen[7:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_ARLOCK = S00_AXI_arlock[0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_ARPROT = S00_AXI_arprot[2:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_ARQOS = S00_AXI_arqos[3:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_ARSIZE = S00_AXI_arsize[2:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_ARUSER = S00_AXI_aruser[15:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_ARVALID = S00_AXI_arvalid[0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_AWADDR = S00_AXI_awaddr[39:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_AWBURST = S00_AXI_awburst[1:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_AWCACHE = S00_AXI_awcache[3:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_AWID = S00_AXI_awid[15:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_AWLEN = S00_AXI_awlen[7:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_AWLOCK = S00_AXI_awlock[0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_AWPROT = S00_AXI_awprot[2:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_AWQOS = S00_AXI_awqos[3:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_AWSIZE = S00_AXI_awsize[2:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_AWUSER = S00_AXI_awuser[15:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_AWVALID = S00_AXI_awvalid[0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_BREADY = S00_AXI_bready[0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_RREADY = S00_AXI_rready[0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_WDATA = S00_AXI_wdata[31:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_WLAST = S00_AXI_wlast[0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_WSTRB = S00_AXI_wstrb[3:0];
  assign zynq_ultra_ps_M_AXI_HPM1_FPD_WVALID = S00_AXI_wvalid[0];
  dpd_jesd_xlconstant_0_0 axcache_coherent
       (.dout(axcache_coherent_dout));
  dpd_jesd_axi_bram_ctrl_0_0 axi_bram_ctrl_0
       (.bram_addr_a(Conn1_ADDR),
        .bram_clk_a(Conn1_CLK),
        .bram_en_a(Conn1_EN),
        .bram_rddata_a(Conn1_DOUT),
        .bram_rst_a(Conn1_RST),
        .bram_we_a(Conn1_WE),
        .bram_wrdata_a(Conn1_DIN),
        .s_axi_aclk(clk_wiz_1_clk_245M),
        .s_axi_araddr(axi_crossbar_0_M01_AXI_ARADDR[54:40]),
        .s_axi_arburst(axi_crossbar_0_M01_AXI_ARBURST),
        .s_axi_arcache(axi_crossbar_0_M01_AXI_ARCACHE),
        .s_axi_aresetn(proc_sys_reset_1_peripheral_aresetn),
        .s_axi_arid(axi_crossbar_0_M01_AXI_ARID),
        .s_axi_arlen(axi_crossbar_0_M01_AXI_ARLEN),
        .s_axi_arlock(axi_crossbar_0_M01_AXI_ARLOCK),
        .s_axi_arprot(axi_crossbar_0_M01_AXI_ARPROT),
        .s_axi_arready(axi_crossbar_0_M01_AXI_ARREADY),
        .s_axi_arsize(axi_crossbar_0_M01_AXI_ARSIZE),
        .s_axi_arvalid(axi_crossbar_0_M01_AXI_ARVALID),
        .s_axi_awaddr(axi_crossbar_0_M01_AXI_AWADDR[54:40]),
        .s_axi_awburst(axi_crossbar_0_M01_AXI_AWBURST),
        .s_axi_awcache(axi_crossbar_0_M01_AXI_AWCACHE),
        .s_axi_awid(axi_crossbar_0_M01_AXI_AWID),
        .s_axi_awlen(axi_crossbar_0_M01_AXI_AWLEN),
        .s_axi_awlock(axi_crossbar_0_M01_AXI_AWLOCK),
        .s_axi_awprot(axi_crossbar_0_M01_AXI_AWPROT),
        .s_axi_awready(axi_crossbar_0_M01_AXI_AWREADY),
        .s_axi_awsize(axi_crossbar_0_M01_AXI_AWSIZE),
        .s_axi_awvalid(axi_crossbar_0_M01_AXI_AWVALID),
        .s_axi_bid(axi_crossbar_0_M01_AXI_BID),
        .s_axi_bready(axi_crossbar_0_M01_AXI_BREADY),
        .s_axi_bresp(axi_crossbar_0_M01_AXI_BRESP),
        .s_axi_bvalid(axi_crossbar_0_M01_AXI_BVALID),
        .s_axi_rdata(axi_crossbar_0_M01_AXI_RDATA),
        .s_axi_rid(axi_crossbar_0_M01_AXI_RID),
        .s_axi_rlast(axi_crossbar_0_M01_AXI_RLAST),
        .s_axi_rready(axi_crossbar_0_M01_AXI_RREADY),
        .s_axi_rresp(axi_crossbar_0_M01_AXI_RRESP),
        .s_axi_rvalid(axi_crossbar_0_M01_AXI_RVALID),
        .s_axi_wdata(axi_crossbar_0_M01_AXI_WDATA),
        .s_axi_wlast(axi_crossbar_0_M01_AXI_WLAST),
        .s_axi_wready(axi_crossbar_0_M01_AXI_WREADY),
        .s_axi_wstrb(axi_crossbar_0_M01_AXI_WSTRB),
        .s_axi_wvalid(axi_crossbar_0_M01_AXI_WVALID));
  dpd_jesd_axi_crossbar_0_1 axi_crossbar_0
       (.aclk(clk_wiz_1_clk_245M),
        .aresetn(proc_sys_reset_1_peripheral_aresetn),
        .m_axi_araddr({axi_crossbar_0_M01_AXI_ARADDR,axi_crossbar_0_M00_AXI_ARADDR}),
        .m_axi_arburst({axi_crossbar_0_M01_AXI_ARBURST,axi_crossbar_0_M00_AXI_ARBURST}),
        .m_axi_arcache({axi_crossbar_0_M01_AXI_ARCACHE,axi_crossbar_0_M00_AXI_ARCACHE}),
        .m_axi_arid({axi_crossbar_0_M01_AXI_ARID,axi_crossbar_0_M00_AXI_ARID}),
        .m_axi_arlen({axi_crossbar_0_M01_AXI_ARLEN,axi_crossbar_0_M00_AXI_ARLEN}),
        .m_axi_arlock({axi_crossbar_0_M01_AXI_ARLOCK,axi_crossbar_0_M00_AXI_ARLOCK}),
        .m_axi_arprot({axi_crossbar_0_M01_AXI_ARPROT,axi_crossbar_0_M00_AXI_ARPROT}),
        .m_axi_arqos(axi_crossbar_0_M00_AXI_ARQOS),
        .m_axi_arready({axi_crossbar_0_M01_AXI_ARREADY,axi_crossbar_0_M00_AXI_ARREADY}),
        .m_axi_arregion(axi_crossbar_0_M00_AXI_ARREGION),
        .m_axi_arsize({axi_crossbar_0_M01_AXI_ARSIZE,axi_crossbar_0_M00_AXI_ARSIZE}),
        .m_axi_arvalid({axi_crossbar_0_M01_AXI_ARVALID,axi_crossbar_0_M00_AXI_ARVALID}),
        .m_axi_awaddr({axi_crossbar_0_M01_AXI_AWADDR,axi_crossbar_0_M00_AXI_AWADDR}),
        .m_axi_awburst({axi_crossbar_0_M01_AXI_AWBURST,axi_crossbar_0_M00_AXI_AWBURST}),
        .m_axi_awcache({axi_crossbar_0_M01_AXI_AWCACHE,axi_crossbar_0_M00_AXI_AWCACHE}),
        .m_axi_awid({axi_crossbar_0_M01_AXI_AWID,axi_crossbar_0_M00_AXI_AWID}),
        .m_axi_awlen({axi_crossbar_0_M01_AXI_AWLEN,axi_crossbar_0_M00_AXI_AWLEN}),
        .m_axi_awlock({axi_crossbar_0_M01_AXI_AWLOCK,axi_crossbar_0_M00_AXI_AWLOCK}),
        .m_axi_awprot({axi_crossbar_0_M01_AXI_AWPROT,axi_crossbar_0_M00_AXI_AWPROT}),
        .m_axi_awqos(axi_crossbar_0_M00_AXI_AWQOS),
        .m_axi_awready({axi_crossbar_0_M01_AXI_AWREADY,axi_crossbar_0_M00_AXI_AWREADY}),
        .m_axi_awregion(axi_crossbar_0_M00_AXI_AWREGION),
        .m_axi_awsize({axi_crossbar_0_M01_AXI_AWSIZE,axi_crossbar_0_M00_AXI_AWSIZE}),
        .m_axi_awvalid({axi_crossbar_0_M01_AXI_AWVALID,axi_crossbar_0_M00_AXI_AWVALID}),
        .m_axi_bid({axi_crossbar_0_M01_AXI_BID,axi_crossbar_0_M00_AXI_BID}),
        .m_axi_bready({axi_crossbar_0_M01_AXI_BREADY,axi_crossbar_0_M00_AXI_BREADY}),
        .m_axi_bresp({axi_crossbar_0_M01_AXI_BRESP,axi_crossbar_0_M00_AXI_BRESP}),
        .m_axi_bvalid({axi_crossbar_0_M01_AXI_BVALID,axi_crossbar_0_M00_AXI_BVALID}),
        .m_axi_rdata({axi_crossbar_0_M01_AXI_RDATA,axi_crossbar_0_M00_AXI_RDATA}),
        .m_axi_rid({axi_crossbar_0_M01_AXI_RID,axi_crossbar_0_M00_AXI_RID}),
        .m_axi_rlast({axi_crossbar_0_M01_AXI_RLAST,axi_crossbar_0_M00_AXI_RLAST}),
        .m_axi_rready({axi_crossbar_0_M01_AXI_RREADY,axi_crossbar_0_M00_AXI_RREADY}),
        .m_axi_rresp({axi_crossbar_0_M01_AXI_RRESP,axi_crossbar_0_M00_AXI_RRESP}),
        .m_axi_rvalid({axi_crossbar_0_M01_AXI_RVALID,axi_crossbar_0_M00_AXI_RVALID}),
        .m_axi_wdata({axi_crossbar_0_M01_AXI_WDATA,axi_crossbar_0_M00_AXI_WDATA}),
        .m_axi_wlast({axi_crossbar_0_M01_AXI_WLAST,axi_crossbar_0_M00_AXI_WLAST}),
        .m_axi_wready({axi_crossbar_0_M01_AXI_WREADY,axi_crossbar_0_M00_AXI_WREADY}),
        .m_axi_wstrb({axi_crossbar_0_M01_AXI_WSTRB,axi_crossbar_0_M00_AXI_WSTRB}),
        .m_axi_wvalid({axi_crossbar_0_M01_AXI_WVALID,axi_crossbar_0_M00_AXI_WVALID}),
        .s_axi_araddr(zynq_ultra_ps_M_AXI_HPM1_FPD_ARADDR),
        .s_axi_arburst(zynq_ultra_ps_M_AXI_HPM1_FPD_ARBURST),
        .s_axi_arcache(zynq_ultra_ps_M_AXI_HPM1_FPD_ARCACHE),
        .s_axi_arid(zynq_ultra_ps_M_AXI_HPM1_FPD_ARID),
        .s_axi_arlen(zynq_ultra_ps_M_AXI_HPM1_FPD_ARLEN),
        .s_axi_arlock(zynq_ultra_ps_M_AXI_HPM1_FPD_ARLOCK),
        .s_axi_arprot(zynq_ultra_ps_M_AXI_HPM1_FPD_ARPROT),
        .s_axi_arqos(zynq_ultra_ps_M_AXI_HPM1_FPD_ARQOS),
        .s_axi_arready(zynq_ultra_ps_M_AXI_HPM1_FPD_ARREADY),
        .s_axi_arsize(zynq_ultra_ps_M_AXI_HPM1_FPD_ARSIZE),
        .s_axi_aruser(zynq_ultra_ps_M_AXI_HPM1_FPD_ARUSER),
        .s_axi_arvalid(zynq_ultra_ps_M_AXI_HPM1_FPD_ARVALID),
        .s_axi_awaddr(zynq_ultra_ps_M_AXI_HPM1_FPD_AWADDR),
        .s_axi_awburst(zynq_ultra_ps_M_AXI_HPM1_FPD_AWBURST),
        .s_axi_awcache(zynq_ultra_ps_M_AXI_HPM1_FPD_AWCACHE),
        .s_axi_awid(zynq_ultra_ps_M_AXI_HPM1_FPD_AWID),
        .s_axi_awlen(zynq_ultra_ps_M_AXI_HPM1_FPD_AWLEN),
        .s_axi_awlock(zynq_ultra_ps_M_AXI_HPM1_FPD_AWLOCK),
        .s_axi_awprot(zynq_ultra_ps_M_AXI_HPM1_FPD_AWPROT),
        .s_axi_awqos(zynq_ultra_ps_M_AXI_HPM1_FPD_AWQOS),
        .s_axi_awready(zynq_ultra_ps_M_AXI_HPM1_FPD_AWREADY),
        .s_axi_awsize(zynq_ultra_ps_M_AXI_HPM1_FPD_AWSIZE),
        .s_axi_awuser(zynq_ultra_ps_M_AXI_HPM1_FPD_AWUSER),
        .s_axi_awvalid(zynq_ultra_ps_M_AXI_HPM1_FPD_AWVALID),
        .s_axi_bid(zynq_ultra_ps_M_AXI_HPM1_FPD_BID),
        .s_axi_bready(zynq_ultra_ps_M_AXI_HPM1_FPD_BREADY),
        .s_axi_bresp(zynq_ultra_ps_M_AXI_HPM1_FPD_BRESP),
        .s_axi_bvalid(zynq_ultra_ps_M_AXI_HPM1_FPD_BVALID),
        .s_axi_rdata(zynq_ultra_ps_M_AXI_HPM1_FPD_RDATA),
        .s_axi_rid(zynq_ultra_ps_M_AXI_HPM1_FPD_RID),
        .s_axi_rlast(zynq_ultra_ps_M_AXI_HPM1_FPD_RLAST),
        .s_axi_rready(zynq_ultra_ps_M_AXI_HPM1_FPD_RREADY),
        .s_axi_rresp(zynq_ultra_ps_M_AXI_HPM1_FPD_RRESP),
        .s_axi_rvalid(zynq_ultra_ps_M_AXI_HPM1_FPD_RVALID),
        .s_axi_wdata(zynq_ultra_ps_M_AXI_HPM1_FPD_WDATA),
        .s_axi_wlast(zynq_ultra_ps_M_AXI_HPM1_FPD_WLAST),
        .s_axi_wready(zynq_ultra_ps_M_AXI_HPM1_FPD_WREADY),
        .s_axi_wstrb(zynq_ultra_ps_M_AXI_HPM1_FPD_WSTRB),
        .s_axi_wvalid(zynq_ultra_ps_M_AXI_HPM1_FPD_WVALID));
  dpd_jesd_axi_dma_0_0 axi_dma_0
       (.axi_resetn(proc_sys_reset_1_peripheral_aresetn),
        .m_axi_mm2s_aclk(clk_wiz_1_clk_245M),
        .m_axi_mm2s_araddr(axi_dma_0_M_AXI_MM2S_ARADDR),
        .m_axi_mm2s_arburst(axi_dma_0_M_AXI_MM2S_ARBURST),
        .m_axi_mm2s_arcache(axi_dma_0_M_AXI_MM2S_ARCACHE),
        .m_axi_mm2s_arlen(axi_dma_0_M_AXI_MM2S_ARLEN),
        .m_axi_mm2s_arprot(axi_dma_0_M_AXI_MM2S_ARPROT),
        .m_axi_mm2s_arready(axi_dma_0_M_AXI_MM2S_ARREADY),
        .m_axi_mm2s_arsize(axi_dma_0_M_AXI_MM2S_ARSIZE),
        .m_axi_mm2s_arvalid(axi_dma_0_M_AXI_MM2S_ARVALID),
        .m_axi_mm2s_rdata(axi_dma_0_M_AXI_MM2S_RDATA),
        .m_axi_mm2s_rlast(axi_dma_0_M_AXI_MM2S_RLAST),
        .m_axi_mm2s_rready(axi_dma_0_M_AXI_MM2S_RREADY),
        .m_axi_mm2s_rresp(axi_dma_0_M_AXI_MM2S_RRESP),
        .m_axi_mm2s_rvalid(axi_dma_0_M_AXI_MM2S_RVALID),
        .m_axi_s2mm_aclk(clk_wiz_1_clk_245M),
        .m_axi_s2mm_awaddr(axi_dma_0_M_AXI_S2MM_AWADDR),
        .m_axi_s2mm_awburst(axi_dma_0_M_AXI_S2MM_AWBURST),
        .m_axi_s2mm_awcache(axi_dma_0_M_AXI_S2MM_AWCACHE),
        .m_axi_s2mm_awlen(axi_dma_0_M_AXI_S2MM_AWLEN),
        .m_axi_s2mm_awprot(axi_dma_0_M_AXI_S2MM_AWPROT),
        .m_axi_s2mm_awready(axi_dma_0_M_AXI_S2MM_AWREADY),
        .m_axi_s2mm_awsize(axi_dma_0_M_AXI_S2MM_AWSIZE),
        .m_axi_s2mm_awvalid(axi_dma_0_M_AXI_S2MM_AWVALID),
        .m_axi_s2mm_bready(axi_dma_0_M_AXI_S2MM_BREADY),
        .m_axi_s2mm_bresp(axi_dma_0_M_AXI_S2MM_BRESP),
        .m_axi_s2mm_bvalid(axi_dma_0_M_AXI_S2MM_BVALID),
        .m_axi_s2mm_wdata(axi_dma_0_M_AXI_S2MM_WDATA),
        .m_axi_s2mm_wlast(axi_dma_0_M_AXI_S2MM_WLAST),
        .m_axi_s2mm_wready(axi_dma_0_M_AXI_S2MM_WREADY),
        .m_axi_s2mm_wstrb(axi_dma_0_M_AXI_S2MM_WSTRB),
        .m_axi_s2mm_wvalid(axi_dma_0_M_AXI_S2MM_WVALID),
        .m_axi_sg_aclk(clk_wiz_1_clk_245M),
        .m_axi_sg_araddr(axi_dma_0_M_AXI_SG_ARADDR),
        .m_axi_sg_arburst(axi_dma_0_M_AXI_SG_ARBURST),
        .m_axi_sg_arcache(axi_dma_0_M_AXI_SG_ARCACHE),
        .m_axi_sg_arlen(axi_dma_0_M_AXI_SG_ARLEN),
        .m_axi_sg_arprot(axi_dma_0_M_AXI_SG_ARPROT),
        .m_axi_sg_arready(axi_dma_0_M_AXI_SG_ARREADY),
        .m_axi_sg_arsize(axi_dma_0_M_AXI_SG_ARSIZE),
        .m_axi_sg_arvalid(axi_dma_0_M_AXI_SG_ARVALID),
        .m_axi_sg_awaddr(axi_dma_0_M_AXI_SG_AWADDR),
        .m_axi_sg_awburst(axi_dma_0_M_AXI_SG_AWBURST),
        .m_axi_sg_awcache(axi_dma_0_M_AXI_SG_AWCACHE),
        .m_axi_sg_awlen(axi_dma_0_M_AXI_SG_AWLEN),
        .m_axi_sg_awprot(axi_dma_0_M_AXI_SG_AWPROT),
        .m_axi_sg_awready(axi_dma_0_M_AXI_SG_AWREADY),
        .m_axi_sg_awsize(axi_dma_0_M_AXI_SG_AWSIZE),
        .m_axi_sg_awvalid(axi_dma_0_M_AXI_SG_AWVALID),
        .m_axi_sg_bready(axi_dma_0_M_AXI_SG_BREADY),
        .m_axi_sg_bresp(axi_dma_0_M_AXI_SG_BRESP),
        .m_axi_sg_bvalid(axi_dma_0_M_AXI_SG_BVALID),
        .m_axi_sg_rdata(axi_dma_0_M_AXI_SG_RDATA),
        .m_axi_sg_rlast(axi_dma_0_M_AXI_SG_RLAST),
        .m_axi_sg_rready(axi_dma_0_M_AXI_SG_RREADY),
        .m_axi_sg_rresp(axi_dma_0_M_AXI_SG_RRESP),
        .m_axi_sg_rvalid(axi_dma_0_M_AXI_SG_RVALID),
        .m_axi_sg_wdata(axi_dma_0_M_AXI_SG_WDATA),
        .m_axi_sg_wlast(axi_dma_0_M_AXI_SG_WLAST),
        .m_axi_sg_wready(axi_dma_0_M_AXI_SG_WREADY),
        .m_axi_sg_wstrb(axi_dma_0_M_AXI_SG_WSTRB),
        .m_axi_sg_wvalid(axi_dma_0_M_AXI_SG_WVALID),
        .m_axis_mm2s_tdata(axi_dma_0_M_AXIS_MM2S_TDATA),
        .m_axis_mm2s_tkeep(axi_dma_0_M_AXIS_MM2S_TKEEP),
        .m_axis_mm2s_tlast(axi_dma_0_M_AXIS_MM2S_TLAST),
        .m_axis_mm2s_tready(axi_dma_0_M_AXIS_MM2S_TREADY),
        .m_axis_mm2s_tvalid(axi_dma_0_M_AXIS_MM2S_TVALID),
        .mm2s_introut(axi_dma_0_mm2s_introut),
        .mm2s_prmry_reset_out_n(axi_dma_0_mm2s_prmry_reset_out_n),
        .s2mm_introut(axi_dma_0_s2mm_introut),
        .s2mm_prmry_reset_out_n(axi_dma_0_s2mm_prmry_reset_out_n),
        .s_axi_lite_aclk(clk_wiz_1_clk_245M),
        .s_axi_lite_araddr(axi_protocol_convert_1_M_AXI_ARADDR[9:0]),
        .s_axi_lite_arready(axi_protocol_convert_1_M_AXI_ARREADY),
        .s_axi_lite_arvalid(axi_protocol_convert_1_M_AXI_ARVALID),
        .s_axi_lite_awaddr(axi_protocol_convert_1_M_AXI_AWADDR[9:0]),
        .s_axi_lite_awready(axi_protocol_convert_1_M_AXI_AWREADY),
        .s_axi_lite_awvalid(axi_protocol_convert_1_M_AXI_AWVALID),
        .s_axi_lite_bready(axi_protocol_convert_1_M_AXI_BREADY),
        .s_axi_lite_bresp(axi_protocol_convert_1_M_AXI_BRESP),
        .s_axi_lite_bvalid(axi_protocol_convert_1_M_AXI_BVALID),
        .s_axi_lite_rdata(axi_protocol_convert_1_M_AXI_RDATA),
        .s_axi_lite_rready(axi_protocol_convert_1_M_AXI_RREADY),
        .s_axi_lite_rresp(axi_protocol_convert_1_M_AXI_RRESP),
        .s_axi_lite_rvalid(axi_protocol_convert_1_M_AXI_RVALID),
        .s_axi_lite_wdata(axi_protocol_convert_1_M_AXI_WDATA),
        .s_axi_lite_wready(axi_protocol_convert_1_M_AXI_WREADY),
        .s_axi_lite_wvalid(axi_protocol_convert_1_M_AXI_WVALID),
        .s_axis_s2mm_tdata(S_AXIS_S2MM_1_TDATA),
        .s_axis_s2mm_tkeep(S_AXIS_S2MM_1_TKEEP),
        .s_axis_s2mm_tlast(S_AXIS_S2MM_1_TLAST),
        .s_axis_s2mm_tready(S_AXIS_S2MM_1_TREADY),
        .s_axis_s2mm_tvalid(S_AXIS_S2MM_1_TVALID));
  dpd_jesd_axi_protocol_convert_0_1 axi_protocol_convert_1
       (.aclk(clk_wiz_1_clk_245M),
        .aresetn(proc_sys_reset_1_peripheral_aresetn),
        .m_axi_araddr(axi_protocol_convert_1_M_AXI_ARADDR),
        .m_axi_arready(axi_protocol_convert_1_M_AXI_ARREADY),
        .m_axi_arvalid(axi_protocol_convert_1_M_AXI_ARVALID),
        .m_axi_awaddr(axi_protocol_convert_1_M_AXI_AWADDR),
        .m_axi_awready(axi_protocol_convert_1_M_AXI_AWREADY),
        .m_axi_awvalid(axi_protocol_convert_1_M_AXI_AWVALID),
        .m_axi_bready(axi_protocol_convert_1_M_AXI_BREADY),
        .m_axi_bresp(axi_protocol_convert_1_M_AXI_BRESP),
        .m_axi_bvalid(axi_protocol_convert_1_M_AXI_BVALID),
        .m_axi_rdata(axi_protocol_convert_1_M_AXI_RDATA),
        .m_axi_rready(axi_protocol_convert_1_M_AXI_RREADY),
        .m_axi_rresp(axi_protocol_convert_1_M_AXI_RRESP),
        .m_axi_rvalid(axi_protocol_convert_1_M_AXI_RVALID),
        .m_axi_wdata(axi_protocol_convert_1_M_AXI_WDATA),
        .m_axi_wready(axi_protocol_convert_1_M_AXI_WREADY),
        .m_axi_wvalid(axi_protocol_convert_1_M_AXI_WVALID),
        .s_axi_araddr(axi_crossbar_0_M00_AXI_ARADDR[31:0]),
        .s_axi_arburst(axi_crossbar_0_M00_AXI_ARBURST),
        .s_axi_arcache(axi_crossbar_0_M00_AXI_ARCACHE),
        .s_axi_arid(axi_crossbar_0_M00_AXI_ARID),
        .s_axi_arlen(axi_crossbar_0_M00_AXI_ARLEN),
        .s_axi_arlock(axi_crossbar_0_M00_AXI_ARLOCK),
        .s_axi_arprot(axi_crossbar_0_M00_AXI_ARPROT),
        .s_axi_arqos(axi_crossbar_0_M00_AXI_ARQOS),
        .s_axi_arready(axi_crossbar_0_M00_AXI_ARREADY),
        .s_axi_arregion(axi_crossbar_0_M00_AXI_ARREGION),
        .s_axi_arsize(axi_crossbar_0_M00_AXI_ARSIZE),
        .s_axi_arvalid(axi_crossbar_0_M00_AXI_ARVALID),
        .s_axi_awaddr(axi_crossbar_0_M00_AXI_AWADDR[31:0]),
        .s_axi_awburst(axi_crossbar_0_M00_AXI_AWBURST),
        .s_axi_awcache(axi_crossbar_0_M00_AXI_AWCACHE),
        .s_axi_awid(axi_crossbar_0_M00_AXI_AWID),
        .s_axi_awlen(axi_crossbar_0_M00_AXI_AWLEN),
        .s_axi_awlock(axi_crossbar_0_M00_AXI_AWLOCK),
        .s_axi_awprot(axi_crossbar_0_M00_AXI_AWPROT),
        .s_axi_awqos(axi_crossbar_0_M00_AXI_AWQOS),
        .s_axi_awready(axi_crossbar_0_M00_AXI_AWREADY),
        .s_axi_awregion(axi_crossbar_0_M00_AXI_AWREGION),
        .s_axi_awsize(axi_crossbar_0_M00_AXI_AWSIZE),
        .s_axi_awvalid(axi_crossbar_0_M00_AXI_AWVALID),
        .s_axi_bid(axi_crossbar_0_M00_AXI_BID),
        .s_axi_bready(axi_crossbar_0_M00_AXI_BREADY),
        .s_axi_bresp(axi_crossbar_0_M00_AXI_BRESP),
        .s_axi_bvalid(axi_crossbar_0_M00_AXI_BVALID),
        .s_axi_rdata(axi_crossbar_0_M00_AXI_RDATA),
        .s_axi_rid(axi_crossbar_0_M00_AXI_RID),
        .s_axi_rlast(axi_crossbar_0_M00_AXI_RLAST),
        .s_axi_rready(axi_crossbar_0_M00_AXI_RREADY),
        .s_axi_rresp(axi_crossbar_0_M00_AXI_RRESP),
        .s_axi_rvalid(axi_crossbar_0_M00_AXI_RVALID),
        .s_axi_wdata(axi_crossbar_0_M00_AXI_WDATA),
        .s_axi_wlast(axi_crossbar_0_M00_AXI_WLAST),
        .s_axi_wready(axi_crossbar_0_M00_AXI_WREADY),
        .s_axi_wstrb(axi_crossbar_0_M00_AXI_WSTRB),
        .s_axi_wvalid(axi_crossbar_0_M00_AXI_WVALID));
  dpd_jesd_smartconnect_0_0 axi_smc
       (.M00_AXI_araddr(axi_smc_M00_AXI_ARADDR),
        .M00_AXI_arburst(axi_smc_M00_AXI_ARBURST),
        .M00_AXI_arcache(axi_smc_M00_AXI_ARCACHE),
        .M00_AXI_arlen(axi_smc_M00_AXI_ARLEN),
        .M00_AXI_arlock(axi_smc_M00_AXI_ARLOCK),
        .M00_AXI_arprot(axi_smc_M00_AXI_ARPROT),
        .M00_AXI_arqos(axi_smc_M00_AXI_ARQOS),
        .M00_AXI_arready(axi_smc_M00_AXI_ARREADY),
        .M00_AXI_arsize(axi_smc_M00_AXI_ARSIZE),
        .M00_AXI_arvalid(axi_smc_M00_AXI_ARVALID),
        .M00_AXI_awaddr(axi_smc_M00_AXI_AWADDR),
        .M00_AXI_awburst(axi_smc_M00_AXI_AWBURST),
        .M00_AXI_awcache(axi_smc_M00_AXI_AWCACHE),
        .M00_AXI_awlen(axi_smc_M00_AXI_AWLEN),
        .M00_AXI_awlock(axi_smc_M00_AXI_AWLOCK),
        .M00_AXI_awprot(axi_smc_M00_AXI_AWPROT),
        .M00_AXI_awqos(axi_smc_M00_AXI_AWQOS),
        .M00_AXI_awready(axi_smc_M00_AXI_AWREADY),
        .M00_AXI_awsize(axi_smc_M00_AXI_AWSIZE),
        .M00_AXI_awvalid(axi_smc_M00_AXI_AWVALID),
        .M00_AXI_bready(axi_smc_M00_AXI_BREADY),
        .M00_AXI_bresp(axi_smc_M00_AXI_BRESP),
        .M00_AXI_bvalid(axi_smc_M00_AXI_BVALID),
        .M00_AXI_rdata(axi_smc_M00_AXI_RDATA),
        .M00_AXI_rlast(axi_smc_M00_AXI_RLAST),
        .M00_AXI_rready(axi_smc_M00_AXI_RREADY),
        .M00_AXI_rresp(axi_smc_M00_AXI_RRESP),
        .M00_AXI_rvalid(axi_smc_M00_AXI_RVALID),
        .M00_AXI_wdata(axi_smc_M00_AXI_WDATA),
        .M00_AXI_wlast(axi_smc_M00_AXI_WLAST),
        .M00_AXI_wready(axi_smc_M00_AXI_WREADY),
        .M00_AXI_wstrb(axi_smc_M00_AXI_WSTRB),
        .M00_AXI_wvalid(axi_smc_M00_AXI_WVALID),
        .S00_AXI_araddr(axi_dma_0_M_AXI_SG_ARADDR),
        .S00_AXI_arburst(axi_dma_0_M_AXI_SG_ARBURST),
        .S00_AXI_arcache(axi_dma_0_M_AXI_SG_ARCACHE),
        .S00_AXI_arlen(axi_dma_0_M_AXI_SG_ARLEN),
        .S00_AXI_arlock(1'b0),
        .S00_AXI_arprot(axi_dma_0_M_AXI_SG_ARPROT),
        .S00_AXI_arqos({1'b0,1'b0,1'b0,1'b0}),
        .S00_AXI_arready(axi_dma_0_M_AXI_SG_ARREADY),
        .S00_AXI_arsize(axi_dma_0_M_AXI_SG_ARSIZE),
        .S00_AXI_arvalid(axi_dma_0_M_AXI_SG_ARVALID),
        .S00_AXI_awaddr(axi_dma_0_M_AXI_SG_AWADDR),
        .S00_AXI_awburst(axi_dma_0_M_AXI_SG_AWBURST),
        .S00_AXI_awcache(axi_dma_0_M_AXI_SG_AWCACHE),
        .S00_AXI_awlen(axi_dma_0_M_AXI_SG_AWLEN),
        .S00_AXI_awlock(1'b0),
        .S00_AXI_awprot(axi_dma_0_M_AXI_SG_AWPROT),
        .S00_AXI_awqos({1'b0,1'b0,1'b0,1'b0}),
        .S00_AXI_awready(axi_dma_0_M_AXI_SG_AWREADY),
        .S00_AXI_awsize(axi_dma_0_M_AXI_SG_AWSIZE),
        .S00_AXI_awvalid(axi_dma_0_M_AXI_SG_AWVALID),
        .S00_AXI_bready(axi_dma_0_M_AXI_SG_BREADY),
        .S00_AXI_bresp(axi_dma_0_M_AXI_SG_BRESP),
        .S00_AXI_bvalid(axi_dma_0_M_AXI_SG_BVALID),
        .S00_AXI_rdata(axi_dma_0_M_AXI_SG_RDATA),
        .S00_AXI_rlast(axi_dma_0_M_AXI_SG_RLAST),
        .S00_AXI_rready(axi_dma_0_M_AXI_SG_RREADY),
        .S00_AXI_rresp(axi_dma_0_M_AXI_SG_RRESP),
        .S00_AXI_rvalid(axi_dma_0_M_AXI_SG_RVALID),
        .S00_AXI_wdata(axi_dma_0_M_AXI_SG_WDATA),
        .S00_AXI_wlast(axi_dma_0_M_AXI_SG_WLAST),
        .S00_AXI_wready(axi_dma_0_M_AXI_SG_WREADY),
        .S00_AXI_wstrb(axi_dma_0_M_AXI_SG_WSTRB),
        .S00_AXI_wvalid(axi_dma_0_M_AXI_SG_WVALID),
        .S01_AXI_araddr(axi_dma_0_M_AXI_MM2S_ARADDR),
        .S01_AXI_arburst(axi_dma_0_M_AXI_MM2S_ARBURST),
        .S01_AXI_arcache(axi_dma_0_M_AXI_MM2S_ARCACHE),
        .S01_AXI_arlen(axi_dma_0_M_AXI_MM2S_ARLEN),
        .S01_AXI_arlock(1'b0),
        .S01_AXI_arprot(axi_dma_0_M_AXI_MM2S_ARPROT),
        .S01_AXI_arqos({1'b0,1'b0,1'b0,1'b0}),
        .S01_AXI_arready(axi_dma_0_M_AXI_MM2S_ARREADY),
        .S01_AXI_arsize(axi_dma_0_M_AXI_MM2S_ARSIZE),
        .S01_AXI_arvalid(axi_dma_0_M_AXI_MM2S_ARVALID),
        .S01_AXI_rdata(axi_dma_0_M_AXI_MM2S_RDATA),
        .S01_AXI_rlast(axi_dma_0_M_AXI_MM2S_RLAST),
        .S01_AXI_rready(axi_dma_0_M_AXI_MM2S_RREADY),
        .S01_AXI_rresp(axi_dma_0_M_AXI_MM2S_RRESP),
        .S01_AXI_rvalid(axi_dma_0_M_AXI_MM2S_RVALID),
        .S02_AXI_awaddr(axi_dma_0_M_AXI_S2MM_AWADDR),
        .S02_AXI_awburst(axi_dma_0_M_AXI_S2MM_AWBURST),
        .S02_AXI_awcache(axi_dma_0_M_AXI_S2MM_AWCACHE),
        .S02_AXI_awlen(axi_dma_0_M_AXI_S2MM_AWLEN),
        .S02_AXI_awlock(1'b0),
        .S02_AXI_awprot(axi_dma_0_M_AXI_S2MM_AWPROT),
        .S02_AXI_awqos({1'b0,1'b0,1'b0,1'b0}),
        .S02_AXI_awready(axi_dma_0_M_AXI_S2MM_AWREADY),
        .S02_AXI_awsize(axi_dma_0_M_AXI_S2MM_AWSIZE),
        .S02_AXI_awvalid(axi_dma_0_M_AXI_S2MM_AWVALID),
        .S02_AXI_bready(axi_dma_0_M_AXI_S2MM_BREADY),
        .S02_AXI_bresp(axi_dma_0_M_AXI_S2MM_BRESP),
        .S02_AXI_bvalid(axi_dma_0_M_AXI_S2MM_BVALID),
        .S02_AXI_wdata(axi_dma_0_M_AXI_S2MM_WDATA),
        .S02_AXI_wlast(axi_dma_0_M_AXI_S2MM_WLAST),
        .S02_AXI_wready(axi_dma_0_M_AXI_S2MM_WREADY),
        .S02_AXI_wstrb(axi_dma_0_M_AXI_S2MM_WSTRB),
        .S02_AXI_wvalid(axi_dma_0_M_AXI_S2MM_WVALID),
        .aclk(clk_wiz_1_clk_245M),
        .aresetn(proc_sys_reset_1_interconnect_aresetn));
  dpd_jesd_xlconcat_0_0 intr_comb
       (.In0(axi_dma_0_mm2s_introut),
        .In1(axi_dma_0_s2mm_introut),
        .In2(1'b0),
        .In3(In3_0_1),
        .dout(intr_comb_dout));
  dpd_jesd_xlconstant_0_1 xlconstant_1
       (.dout(xlconstant_1_dout));
endmodule

(* CORE_GENERATION_INFO = "dpd_jesd,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=dpd_jesd,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=63,numReposBlks=46,numNonXlnxBlks=0,numHierBlks=17,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=5,numPkgbdBlks=0,bdsource=USER,da_axi4_cnt=1,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "dpd_jesd.hwdef" *) 
module dpd_jesd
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
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA_0 ADDR" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME BRAM_PORTA_0, MASTER_TYPE BRAM_CTRL, MEM_ECC NONE, MEM_SIZE 32768, MEM_WIDTH 32, READ_LATENCY 3, READ_WRITE_MODE READ_WRITE" *) output [14:0]BRAM_PORTA_0_addr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA_0 CLK" *) output BRAM_PORTA_0_clk;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA_0 DIN" *) output [31:0]BRAM_PORTA_0_din;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA_0 DOUT" *) input [31:0]BRAM_PORTA_0_dout;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA_0 EN" *) output BRAM_PORTA_0_en;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA_0 RST" *) output BRAM_PORTA_0_rst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA_0 WE" *) output [3:0]BRAM_PORTA_0_we;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_MM2S TDATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M_AXIS_MM2S, FREQ_HZ 245760000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0.000, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) output [127:0]M_AXIS_MM2S_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_MM2S TKEEP" *) output [15:0]M_AXIS_MM2S_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_MM2S TLAST" *) output M_AXIS_MM2S_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_MM2S TREADY" *) input M_AXIS_MM2S_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_MM2S TVALID" *) output M_AXIS_MM2S_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_S2MM TDATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXIS_S2MM, FREQ_HZ 245760000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0.000, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [127:0]S_AXIS_S2MM_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_S2MM TKEEP" *) input [15:0]S_AXIS_S2MM_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_S2MM TLAST" *) input S_AXIS_S2MM_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_S2MM TREADY" *) output S_AXIS_S2MM_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_S2MM TVALID" *) input S_AXIS_S2MM_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s ARADDR" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME axi_s, ADDR_WIDTH 49, ARUSER_WIDTH 1, AWUSER_WIDTH 1, BUSER_WIDTH 0, DATA_WIDTH 128, FREQ_HZ 245760000, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 6, INSERT_VIP 0, MAX_BURST_LENGTH 256, NUM_READ_OUTSTANDING 16, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 16, NUM_WRITE_THREADS 16, PHASE 0.0, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 1, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0" *) input [48:0]axi_s_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s ARBURST" *) input [1:0]axi_s_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s ARCACHE" *) input [3:0]axi_s_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s ARID" *) input [5:0]axi_s_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s ARLEN" *) input [7:0]axi_s_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s ARLOCK" *) input axi_s_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s ARPROT" *) input [2:0]axi_s_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s ARQOS" *) input [3:0]axi_s_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s ARREADY" *) output axi_s_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s ARSIZE" *) input [2:0]axi_s_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s ARUSER" *) input axi_s_aruser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s ARVALID" *) input axi_s_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s AWADDR" *) input [48:0]axi_s_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s AWBURST" *) input [1:0]axi_s_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s AWCACHE" *) input [3:0]axi_s_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s AWID" *) input [5:0]axi_s_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s AWLEN" *) input [7:0]axi_s_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s AWLOCK" *) input axi_s_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s AWPROT" *) input [2:0]axi_s_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s AWQOS" *) input [3:0]axi_s_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s AWREADY" *) output axi_s_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s AWSIZE" *) input [2:0]axi_s_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s AWUSER" *) input axi_s_awuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s AWVALID" *) input axi_s_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s BID" *) output [5:0]axi_s_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s BREADY" *) input axi_s_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s BRESP" *) output [1:0]axi_s_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s BVALID" *) output axi_s_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s RDATA" *) output [127:0]axi_s_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s RID" *) output [5:0]axi_s_rid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s RLAST" *) output axi_s_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s RREADY" *) input axi_s_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s RRESP" *) output [1:0]axi_s_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s RVALID" *) output axi_s_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s WDATA" *) input [127:0]axi_s_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s WLAST" *) input axi_s_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s WREADY" *) output axi_s_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s WSTRB" *) input [15:0]axi_s_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axi_s WVALID" *) input axi_s_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 c0_ddr4 ACT_N" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME c0_ddr4, AXI_ARBITRATION_SCHEME RD_PRI_REG, BURST_LENGTH 8, CAN_DEBUG false, CAS_LATENCY 17, CAS_WRITE_LATENCY 16, CS_ENABLED true, CUSTOM_PARTS ../../../../../../custom_parts_ddr4_2016_4_and_above.csv, DATA_MASK_ENABLED DM_NO_DBI, DATA_WIDTH 32, MEMORY_PART MT40A512M16HA-083E, MEMORY_TYPE Components, MEM_ADDR_MAP BANK_ROW_COLUMN, SLOT Single, TIMEPERIOD_PS 833" *) output c0_ddr4_act_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 c0_ddr4 ADR" *) output [16:0]c0_ddr4_adr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 c0_ddr4 BA" *) output [1:0]c0_ddr4_ba;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 c0_ddr4 BG" *) output [0:0]c0_ddr4_bg;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 c0_ddr4 CK_C" *) output [0:0]c0_ddr4_ck_c;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 c0_ddr4 CK_T" *) output [0:0]c0_ddr4_ck_t;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 c0_ddr4 CKE" *) output [0:0]c0_ddr4_cke;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 c0_ddr4 CS_N" *) output [0:0]c0_ddr4_cs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 c0_ddr4 DM_N" *) inout [3:0]c0_ddr4_dm_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 c0_ddr4 DQ" *) inout [31:0]c0_ddr4_dq;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 c0_ddr4 DQS_C" *) inout [3:0]c0_ddr4_dqs_c;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 c0_ddr4 DQS_T" *) inout [3:0]c0_ddr4_dqs_t;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 c0_ddr4 ODT" *) output [0:0]c0_ddr4_odt;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 c0_ddr4 RESET_N" *) output c0_ddr4_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 c0_sys CLK_N" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME c0_sys, CAN_DEBUG false, FREQ_HZ 200000000" *) input c0_sys_clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 c0_sys CLK_P" *) input c0_sys_clk_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 cfr_axis TDATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME cfr_axis, FREQ_HZ 491520000, HAS_TKEEP 0, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 32" *) input [127:0]cfr_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 cfr_axis TLAST" *) input cfr_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 cfr_axis TREADY" *) output cfr_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 cfr_axis TUSER" *) input [31:0]cfr_axis_tuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 cfr_axis TVALID" *) input cfr_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_122M CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_122M, CLK_DOMAIN dpd_jesd_clk_wiz_1_0_clk_122M, FREQ_HZ 122880000, INSERT_VIP 0, PHASE 0.0" *) output clk_122M;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_15M CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_15M, CLK_DOMAIN dpd_jesd_clk_wiz_1_0_clk_122M, FREQ_HZ 15360000, INSERT_VIP 0, PHASE 0.0" *) output clk_15M;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_1X_OUT CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_1X_OUT, ASSOCIATED_BUSIF pl_ddr_axi_lite, CLK_DOMAIN dpd_jesd_clk_wiz_0_0_clk_srst_out, FREQ_HZ 200000000, INSERT_VIP 0, PHASE 0.0" *) output clk_1x_out;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_245M CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_245M, CLK_DOMAIN dpd_jesd_clk_wiz_1_0_clk_122M, FREQ_HZ 245760000, INSERT_VIP 0, PHASE 0.0" *) output clk_245M;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_491M CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_491M, ASSOCIATED_BUSIF orx_axis, CLK_DOMAIN dpd_jesd_clk_wiz_1_0_clk_122M, FREQ_HZ 491520000, INSERT_VIP 0, PHASE 0.0" *) output clk_491M;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CPLL_REFCLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CPLL_REFCLK_0, CLK_DOMAIN dpd_jesd_cpll_refclk_0, FREQ_HZ 100000000, INSERT_VIP 0, PHASE 0.000" *) input cpll_refclk_0;
  output [0:0]ddr4_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi ARADDR" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ddr4_axi, ADDR_WIDTH 64, ARUSER_WIDTH 0, AWUSER_WIDTH 0, BUSER_WIDTH 0, CLK_DOMAIN dpd_jesd_ddr4_0_0_c0_ddr4_ui_clk, DATA_WIDTH 256, FREQ_HZ 300000000, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 0, HAS_LOCK 0, HAS_PROT 0, HAS_QOS 0, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 4, INSERT_VIP 0, MAX_BURST_LENGTH 256, NUM_READ_OUTSTANDING 16, NUM_READ_THREADS 16, NUM_WRITE_OUTSTANDING 16, NUM_WRITE_THREADS 16, PHASE 0.00, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 1, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0" *) input [63:0]ddr4_axi_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi ARBURST" *) input [1:0]ddr4_axi_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi ARCACHE" *) input [3:0]ddr4_axi_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi ARID" *) input [3:0]ddr4_axi_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi ARLEN" *) input [7:0]ddr4_axi_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi ARLOCK" *) input [0:0]ddr4_axi_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi ARPROT" *) input [2:0]ddr4_axi_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi ARQOS" *) input [3:0]ddr4_axi_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi ARREADY" *) output ddr4_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi ARREGION" *) input [3:0]ddr4_axi_arregion;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi ARSIZE" *) input [2:0]ddr4_axi_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi ARVALID" *) input ddr4_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi AWADDR" *) input [63:0]ddr4_axi_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi AWBURST" *) input [1:0]ddr4_axi_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi AWCACHE" *) input [3:0]ddr4_axi_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi AWID" *) input [3:0]ddr4_axi_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi AWLEN" *) input [7:0]ddr4_axi_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi AWLOCK" *) input [0:0]ddr4_axi_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi AWPROT" *) input [2:0]ddr4_axi_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi AWQOS" *) input [3:0]ddr4_axi_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi AWREADY" *) output ddr4_axi_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi AWREGION" *) input [3:0]ddr4_axi_awregion;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi AWSIZE" *) input [2:0]ddr4_axi_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi AWVALID" *) input ddr4_axi_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi BID" *) output [3:0]ddr4_axi_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi BREADY" *) input ddr4_axi_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi BRESP" *) output [1:0]ddr4_axi_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi BVALID" *) output ddr4_axi_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi RDATA" *) output [255:0]ddr4_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi RID" *) output [3:0]ddr4_axi_rid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi RLAST" *) output ddr4_axi_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi RREADY" *) input ddr4_axi_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi RRESP" *) output [1:0]ddr4_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi RVALID" *) output ddr4_axi_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi WDATA" *) input [255:0]ddr4_axi_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi WLAST" *) input ddr4_axi_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi WREADY" *) output ddr4_axi_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi WSTRB" *) input [31:0]ddr4_axi_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ddr4_axi WVALID" *) input ddr4_axi_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.DDR4_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.DDR4_CLK, ASSOCIATED_BUSIF ddr4_axi:nvme0_axi:ten_gb_axi, CLK_DOMAIN dpd_jesd_ddr4_0_0_c0_ddr4_ui_clk, FREQ_HZ 300000000, INSERT_VIP 0, PHASE 0.00" *) output ddr4_clk;
  input [49:0]emio_gpio_i;
  output [49:0]emio_gpio_o;
  output [49:0]emio_gpio_t;
  output [2:0]fb_ctrl;
  input fre_modfy_flag;
  output gt_powergood;
  output init_calib_complete;
  output [16:0]jesd_rx_err;
  output [1:0]led_test_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.MB_DEBUG_SYS_RST RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.MB_DEBUG_SYS_RST, INSERT_VIP 0, POLARITY ACTIVE_HIGH" *) input mb_debug_sys_rst;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.MB_RESET RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.MB_RESET, INSERT_VIP 0, POLARITY ACTIVE_HIGH" *) output mb_reset;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.MM2S_RESET_N RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.MM2S_RESET_N, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) output mm2s_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi ARADDR" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME nvme0_axi, ADDR_WIDTH 64, ARUSER_WIDTH 0, AWUSER_WIDTH 0, BUSER_WIDTH 0, CLK_DOMAIN dpd_jesd_ddr4_0_0_c0_ddr4_ui_clk, DATA_WIDTH 256, FREQ_HZ 300000000, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 0, HAS_LOCK 0, HAS_PROT 0, HAS_QOS 0, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 4, INSERT_VIP 0, MAX_BURST_LENGTH 256, NUM_READ_OUTSTANDING 16, NUM_READ_THREADS 16, NUM_WRITE_OUTSTANDING 16, NUM_WRITE_THREADS 16, PHASE 0.00, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 1, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0" *) input [63:0]nvme0_axi_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi ARBURST" *) input [1:0]nvme0_axi_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi ARCACHE" *) input [3:0]nvme0_axi_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi ARID" *) input [3:0]nvme0_axi_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi ARLEN" *) input [7:0]nvme0_axi_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi ARLOCK" *) input [0:0]nvme0_axi_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi ARPROT" *) input [2:0]nvme0_axi_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi ARQOS" *) input [3:0]nvme0_axi_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi ARREADY" *) output nvme0_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi ARREGION" *) input [3:0]nvme0_axi_arregion;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi ARSIZE" *) input [2:0]nvme0_axi_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi ARVALID" *) input nvme0_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi AWADDR" *) input [63:0]nvme0_axi_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi AWBURST" *) input [1:0]nvme0_axi_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi AWCACHE" *) input [3:0]nvme0_axi_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi AWID" *) input [3:0]nvme0_axi_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi AWLEN" *) input [7:0]nvme0_axi_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi AWLOCK" *) input [0:0]nvme0_axi_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi AWPROT" *) input [2:0]nvme0_axi_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi AWQOS" *) input [3:0]nvme0_axi_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi AWREADY" *) output nvme0_axi_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi AWREGION" *) input [3:0]nvme0_axi_awregion;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi AWSIZE" *) input [2:0]nvme0_axi_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi AWVALID" *) input nvme0_axi_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi BID" *) output [3:0]nvme0_axi_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi BREADY" *) input nvme0_axi_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi BRESP" *) output [1:0]nvme0_axi_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi BVALID" *) output nvme0_axi_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi_lite ARADDR" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME nvme0_axi_lite, ADDR_WIDTH 32, ARUSER_WIDTH 0, AWUSER_WIDTH 0, BUSER_WIDTH 0, CLK_DOMAIN dpd_jesd_clk_wiz_0_0_clk_srst_out, DATA_WIDTH 32, FREQ_HZ 100000000, HAS_BRESP 1, HAS_BURST 0, HAS_CACHE 0, HAS_LOCK 0, HAS_PROT 0, HAS_QOS 0, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 0, ID_WIDTH 0, INSERT_VIP 0, MAX_BURST_LENGTH 1, NUM_READ_OUTSTANDING 1, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 1, NUM_WRITE_THREADS 1, PHASE 0.0, PROTOCOL AXI4LITE, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 0, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0" *) output [31:0]nvme0_axi_lite_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi_lite ARPROT" *) output [2:0]nvme0_axi_lite_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi_lite ARREADY" *) input nvme0_axi_lite_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi_lite ARVALID" *) output nvme0_axi_lite_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi_lite AWADDR" *) output [31:0]nvme0_axi_lite_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi_lite AWPROT" *) output [2:0]nvme0_axi_lite_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi_lite AWREADY" *) input nvme0_axi_lite_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi_lite AWVALID" *) output nvme0_axi_lite_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi_lite BREADY" *) output nvme0_axi_lite_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi_lite BRESP" *) input [1:0]nvme0_axi_lite_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi_lite BVALID" *) input nvme0_axi_lite_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.NVME0_AXI_LITE_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.NVME0_AXI_LITE_CLK, ASSOCIATED_BUSIF nvme0_axi_lite, ASSOCIATED_RESET nvme0_axi_lite_rstn, CLK_DOMAIN dpd_jesd_clk_wiz_0_0_clk_srst_out, FREQ_HZ 100000000, INSERT_VIP 0, PHASE 0.0" *) output nvme0_axi_lite_clk;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi_lite RDATA" *) input [31:0]nvme0_axi_lite_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi_lite RREADY" *) output nvme0_axi_lite_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi_lite RRESP" *) input [1:0]nvme0_axi_lite_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.NVME0_AXI_LITE_RSTN RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.NVME0_AXI_LITE_RSTN, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) output [0:0]nvme0_axi_lite_rstn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi_lite RVALID" *) input nvme0_axi_lite_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi_lite WDATA" *) output [31:0]nvme0_axi_lite_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi_lite WREADY" *) input nvme0_axi_lite_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi_lite WSTRB" *) output [3:0]nvme0_axi_lite_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi_lite WVALID" *) output nvme0_axi_lite_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi RDATA" *) output [255:0]nvme0_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi RID" *) output [3:0]nvme0_axi_rid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi RLAST" *) output nvme0_axi_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi RREADY" *) input nvme0_axi_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi RRESP" *) output [1:0]nvme0_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi RVALID" *) output nvme0_axi_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi WDATA" *) input [255:0]nvme0_axi_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi WLAST" *) input nvme0_axi_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi WREADY" *) output nvme0_axi_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi WSTRB" *) input [31:0]nvme0_axi_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 nvme0_axi WVALID" *) input nvme0_axi_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.NVME0_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.NVME0_CLK, ASSOCIATED_RESET nvme0_srst, CLK_DOMAIN dpd_jesd_clk_wiz_0_0_clk_srst_out, FREQ_HZ 300000000, INSERT_VIP 0, PHASE 0.0" *) output nvme0_clk;
  input [0:0]nvme0_irq;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.NVME0_SRST RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.NVME0_SRST, INSERT_VIP 0, POLARITY ACTIVE_HIGH" *) output [0:0]nvme0_srst;
  input orx_0_flag;
  output orx_1_ctrl;
  output orx_1_enable;
  output orx_1_select;
  output orx_3_enable;
  output orx_3_select;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 orx_axis TDATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME orx_axis, CLK_DOMAIN dpd_jesd_clk_wiz_1_0_clk_122M, FREQ_HZ 491520000, HAS_TKEEP 0, HAS_TLAST 0, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0.0, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 8" *) output [63:0]orx_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 orx_axis TREADY" *) input orx_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 orx_axis TUSER" *) output [7:0]orx_axis_tuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 orx_axis TVALID" *) output orx_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.PERIPHERAL_RESET RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.PERIPHERAL_RESET, INSERT_VIP 0, POLARITY ACTIVE_HIGH" *) output [0:2]peripheral_reset;
  output [31:0]pwr_orx_data;
  output pwr_sts_flag;
  output [7:0]pwr_sts_infor;
  output [127:0]pwr_tx_data;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.QPLL0_REFCLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.QPLL0_REFCLK_0, CLK_DOMAIN dpd_jesd_qpll0_refclk_0, FREQ_HZ 100000000, INSERT_VIP 0, PHASE 0.000" *) input qpll0_refclk_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.QPLL1_REFCLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.QPLL1_REFCLK_0, CLK_DOMAIN dpd_jesd_qpll1_refclk_0, FREQ_HZ 100000000, INSERT_VIP 0, PHASE 0.000" *) input qpll1_refclk_0;
  input [31:0]rd_data;
  input rd_vld;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.REFCLK_122M CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.REFCLK_122M, ASSOCIATED_RESET mm2s_reset_n, CLK_DOMAIN dpd_jesd_refclk_122m, FREQ_HZ 245760000, INSERT_VIP 0, PHASE 0.000" *) input refclk_122m;
  input rst_sync;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.RX_CORE_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.RX_CORE_CLK, CLK_DOMAIN dpd_jesd_rx_core_clk, FREQ_HZ 368640000.000, INSERT_VIP 0, PHASE 0.000" *) input rx_core_clk;
  input [15:0]rx_meter_point;
  input rx_power_trigger;
  output [63:0]rx_sum_square;
  output rx_sum_square_vld;
  output rx_sync;
  input [7:0]rx_tx_enable;
  input [3:0]rxn_in_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.RXOUTCLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.RXOUTCLK, CLK_DOMAIN dpd_jesd_jesd204_phy_0_0_rxoutclk, FREQ_HZ 368640000.000, INSERT_VIP 0, PHASE 0.000" *) output rxoutclk;
  input [3:0]rxp_in_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.S2MM_RESET_N RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.S2MM_RESET_N, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) output s2mm_reset_n;
  output [7:0]srx_cfg_user;
  output [15:0]srx_cfg_vld;
  input sysref;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.SYSRST RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.SYSRST, INSERT_VIP 0, POLARITY ACTIVE_HIGH" *) input sysrst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi ARADDR" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ten_gb_axi, ADDR_WIDTH 40, ARUSER_WIDTH 0, AWUSER_WIDTH 0, BUSER_WIDTH 0, CLK_DOMAIN dpd_jesd_ddr4_0_0_c0_ddr4_ui_clk, DATA_WIDTH 64, FREQ_HZ 300000000, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 1, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 0, INSERT_VIP 0, MAX_BURST_LENGTH 256, NUM_READ_OUTSTANDING 2, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 2, NUM_WRITE_THREADS 1, PHASE 0.00, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 1, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0" *) input [63:0]ten_gb_axi_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi ARBURST" *) input [1:0]ten_gb_axi_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi ARCACHE" *) input [3:0]ten_gb_axi_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi ARID" *) input [3:0]ten_gb_axi_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi ARLEN" *) input [7:0]ten_gb_axi_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi ARLOCK" *) input [0:0]ten_gb_axi_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi ARPROT" *) input [2:0]ten_gb_axi_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi ARQOS" *) input [3:0]ten_gb_axi_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi ARREADY" *) output ten_gb_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi ARREGION" *) input [3:0]ten_gb_axi_arregion;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi ARSIZE" *) input [2:0]ten_gb_axi_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi ARVALID" *) input ten_gb_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi AWADDR" *) input [63:0]ten_gb_axi_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi AWBURST" *) input [1:0]ten_gb_axi_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi AWCACHE" *) input [3:0]ten_gb_axi_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi AWID" *) input [3:0]ten_gb_axi_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi AWLEN" *) input [7:0]ten_gb_axi_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi AWLOCK" *) input [0:0]ten_gb_axi_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi AWPROT" *) input [2:0]ten_gb_axi_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi AWQOS" *) input [3:0]ten_gb_axi_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi AWREADY" *) output ten_gb_axi_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi AWREGION" *) input [3:0]ten_gb_axi_awregion;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi AWSIZE" *) input [2:0]ten_gb_axi_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi AWVALID" *) input ten_gb_axi_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi BID" *) output [3:0]ten_gb_axi_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi BREADY" *) input ten_gb_axi_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi BRESP" *) output [1:0]ten_gb_axi_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi BVALID" *) output ten_gb_axi_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi RDATA" *) output [63:0]ten_gb_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi RID" *) output [3:0]ten_gb_axi_rid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi RLAST" *) output ten_gb_axi_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi RREADY" *) input ten_gb_axi_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi RRESP" *) output [1:0]ten_gb_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi RVALID" *) output ten_gb_axi_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi WDATA" *) input [63:0]ten_gb_axi_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi WLAST" *) input ten_gb_axi_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi WREADY" *) output ten_gb_axi_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi WSTRB" *) input [7:0]ten_gb_axi_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 ten_gb_axi WVALID" *) input ten_gb_axi_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.TX_CORE_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.TX_CORE_CLK, CLK_DOMAIN dpd_jesd_tx_core_clk, FREQ_HZ 368640000.000, INSERT_VIP 0, PHASE 0.000" *) input tx_core_clk;
  output [127:0]tx_data;
  input [7:0]tx_orx_map;
  input tx_sync_0;
  output tx_valid;
  output [3:0]txn_out_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.TXOUTCLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.TXOUTCLK, CLK_DOMAIN dpd_jesd_jesd204_phy_0_0_txoutclk, FREQ_HZ 368640000.000, INSERT_VIP 0, PHASE 0.000" *) output txoutclk;
  output [3:0]txp_out_0;
  input uart1_rxd;
  output [42:0]wr_rd_data;
  output wr_rd_vld;

  wire C0_SYS_CLK_0_1_CLK_N;
  wire C0_SYS_CLK_0_1_CLK_P;
  wire [0:0]In3_0_1;
  wire [63:0]S00_AXI_0_1_ARADDR;
  wire [1:0]S00_AXI_0_1_ARBURST;
  wire [3:0]S00_AXI_0_1_ARCACHE;
  wire [3:0]S00_AXI_0_1_ARID;
  wire [7:0]S00_AXI_0_1_ARLEN;
  wire [0:0]S00_AXI_0_1_ARLOCK;
  wire [2:0]S00_AXI_0_1_ARPROT;
  wire [3:0]S00_AXI_0_1_ARQOS;
  wire S00_AXI_0_1_ARREADY;
  wire [3:0]S00_AXI_0_1_ARREGION;
  wire [2:0]S00_AXI_0_1_ARSIZE;
  wire S00_AXI_0_1_ARVALID;
  wire [63:0]S00_AXI_0_1_AWADDR;
  wire [1:0]S00_AXI_0_1_AWBURST;
  wire [3:0]S00_AXI_0_1_AWCACHE;
  wire [3:0]S00_AXI_0_1_AWID;
  wire [7:0]S00_AXI_0_1_AWLEN;
  wire [0:0]S00_AXI_0_1_AWLOCK;
  wire [2:0]S00_AXI_0_1_AWPROT;
  wire [3:0]S00_AXI_0_1_AWQOS;
  wire S00_AXI_0_1_AWREADY;
  wire [3:0]S00_AXI_0_1_AWREGION;
  wire [2:0]S00_AXI_0_1_AWSIZE;
  wire S00_AXI_0_1_AWVALID;
  wire [3:0]S00_AXI_0_1_BID;
  wire S00_AXI_0_1_BREADY;
  wire [1:0]S00_AXI_0_1_BRESP;
  wire S00_AXI_0_1_BVALID;
  wire [255:0]S00_AXI_0_1_RDATA;
  wire [3:0]S00_AXI_0_1_RID;
  wire S00_AXI_0_1_RLAST;
  wire S00_AXI_0_1_RREADY;
  wire [1:0]S00_AXI_0_1_RRESP;
  wire S00_AXI_0_1_RVALID;
  wire [255:0]S00_AXI_0_1_WDATA;
  wire S00_AXI_0_1_WLAST;
  wire S00_AXI_0_1_WREADY;
  wire [31:0]S00_AXI_0_1_WSTRB;
  wire S00_AXI_0_1_WVALID;
  wire [63:0]S01_AXI_0_1_ARADDR;
  wire [1:0]S01_AXI_0_1_ARBURST;
  wire [3:0]S01_AXI_0_1_ARCACHE;
  wire [3:0]S01_AXI_0_1_ARID;
  wire [7:0]S01_AXI_0_1_ARLEN;
  wire [0:0]S01_AXI_0_1_ARLOCK;
  wire [2:0]S01_AXI_0_1_ARPROT;
  wire [3:0]S01_AXI_0_1_ARQOS;
  wire S01_AXI_0_1_ARREADY;
  wire [3:0]S01_AXI_0_1_ARREGION;
  wire [2:0]S01_AXI_0_1_ARSIZE;
  wire S01_AXI_0_1_ARVALID;
  wire [63:0]S01_AXI_0_1_AWADDR;
  wire [1:0]S01_AXI_0_1_AWBURST;
  wire [3:0]S01_AXI_0_1_AWCACHE;
  wire [3:0]S01_AXI_0_1_AWID;
  wire [7:0]S01_AXI_0_1_AWLEN;
  wire [0:0]S01_AXI_0_1_AWLOCK;
  wire [2:0]S01_AXI_0_1_AWPROT;
  wire [3:0]S01_AXI_0_1_AWQOS;
  wire S01_AXI_0_1_AWREADY;
  wire [3:0]S01_AXI_0_1_AWREGION;
  wire [2:0]S01_AXI_0_1_AWSIZE;
  wire S01_AXI_0_1_AWVALID;
  wire [3:0]S01_AXI_0_1_BID;
  wire S01_AXI_0_1_BREADY;
  wire [1:0]S01_AXI_0_1_BRESP;
  wire S01_AXI_0_1_BVALID;
  wire [255:0]S01_AXI_0_1_RDATA;
  wire [3:0]S01_AXI_0_1_RID;
  wire S01_AXI_0_1_RLAST;
  wire S01_AXI_0_1_RREADY;
  wire [1:0]S01_AXI_0_1_RRESP;
  wire S01_AXI_0_1_RVALID;
  wire [255:0]S01_AXI_0_1_WDATA;
  wire S01_AXI_0_1_WLAST;
  wire S01_AXI_0_1_WREADY;
  wire [31:0]S01_AXI_0_1_WSTRB;
  wire S01_AXI_0_1_WVALID;
  wire [127:0]S_AXIS_S2MM_1_TDATA;
  wire [15:0]S_AXIS_S2MM_1_TKEEP;
  wire S_AXIS_S2MM_1_TLAST;
  wire S_AXIS_S2MM_1_TREADY;
  wire S_AXIS_S2MM_1_TVALID;
  wire [63:0]S_AXI_0_1_ARADDR;
  wire [1:0]S_AXI_0_1_ARBURST;
  wire [3:0]S_AXI_0_1_ARCACHE;
  wire [3:0]S_AXI_0_1_ARID;
  wire [7:0]S_AXI_0_1_ARLEN;
  wire [0:0]S_AXI_0_1_ARLOCK;
  wire [2:0]S_AXI_0_1_ARPROT;
  wire [3:0]S_AXI_0_1_ARQOS;
  wire S_AXI_0_1_ARREADY;
  wire [3:0]S_AXI_0_1_ARREGION;
  wire [2:0]S_AXI_0_1_ARSIZE;
  wire S_AXI_0_1_ARVALID;
  wire [63:0]S_AXI_0_1_AWADDR;
  wire [1:0]S_AXI_0_1_AWBURST;
  wire [3:0]S_AXI_0_1_AWCACHE;
  wire [3:0]S_AXI_0_1_AWID;
  wire [7:0]S_AXI_0_1_AWLEN;
  wire [0:0]S_AXI_0_1_AWLOCK;
  wire [2:0]S_AXI_0_1_AWPROT;
  wire [3:0]S_AXI_0_1_AWQOS;
  wire S_AXI_0_1_AWREADY;
  wire [3:0]S_AXI_0_1_AWREGION;
  wire [2:0]S_AXI_0_1_AWSIZE;
  wire S_AXI_0_1_AWVALID;
  wire [3:0]S_AXI_0_1_BID;
  wire S_AXI_0_1_BREADY;
  wire [1:0]S_AXI_0_1_BRESP;
  wire S_AXI_0_1_BVALID;
  wire [63:0]S_AXI_0_1_RDATA;
  wire [3:0]S_AXI_0_1_RID;
  wire S_AXI_0_1_RLAST;
  wire S_AXI_0_1_RREADY;
  wire [1:0]S_AXI_0_1_RRESP;
  wire S_AXI_0_1_RVALID;
  wire [63:0]S_AXI_0_1_WDATA;
  wire S_AXI_0_1_WLAST;
  wire S_AXI_0_1_WREADY;
  wire [7:0]S_AXI_0_1_WSTRB;
  wire S_AXI_0_1_WVALID;
  wire [39:0]S_AXI_1_ARADDR;
  wire [2:0]S_AXI_1_ARPROT;
  wire S_AXI_1_ARREADY;
  wire S_AXI_1_ARVALID;
  wire [39:0]S_AXI_1_AWADDR;
  wire [2:0]S_AXI_1_AWPROT;
  wire S_AXI_1_AWREADY;
  wire S_AXI_1_AWVALID;
  wire S_AXI_1_BREADY;
  wire [1:0]S_AXI_1_BRESP;
  wire S_AXI_1_BVALID;
  wire [31:0]S_AXI_1_RDATA;
  wire S_AXI_1_RREADY;
  wire [1:0]S_AXI_1_RRESP;
  wire S_AXI_1_RVALID;
  wire [31:0]S_AXI_1_WDATA;
  wire S_AXI_1_WREADY;
  wire [3:0]S_AXI_1_WSTRB;
  wire S_AXI_1_WVALID;
  wire [3:0]axcache_coherent_dout;
  wire [127:0]axi_dma_0_M_AXIS_MM2S_TDATA;
  wire [15:0]axi_dma_0_M_AXIS_MM2S_TKEEP;
  wire axi_dma_0_M_AXIS_MM2S_TLAST;
  wire axi_dma_0_M_AXIS_MM2S_TREADY;
  wire axi_dma_0_M_AXIS_MM2S_TVALID;
  wire axi_dma_0_mm2s_prmry_reset_out_n;
  wire axi_dma_0_s2mm_prmry_reset_out_n;
  wire [39:0]axi_interconnect_0_M00_AXI_ARADDR;
  wire [2:0]axi_interconnect_0_M00_AXI_ARPROT;
  wire axi_interconnect_0_M00_AXI_ARREADY;
  wire axi_interconnect_0_M00_AXI_ARVALID;
  wire [39:0]axi_interconnect_0_M00_AXI_AWADDR;
  wire [2:0]axi_interconnect_0_M00_AXI_AWPROT;
  wire axi_interconnect_0_M00_AXI_AWREADY;
  wire axi_interconnect_0_M00_AXI_AWVALID;
  wire axi_interconnect_0_M00_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M00_AXI_BRESP;
  wire axi_interconnect_0_M00_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M00_AXI_RDATA;
  wire axi_interconnect_0_M00_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M00_AXI_RRESP;
  wire axi_interconnect_0_M00_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M00_AXI_WDATA;
  wire axi_interconnect_0_M00_AXI_WREADY;
  wire [3:0]axi_interconnect_0_M00_AXI_WSTRB;
  wire axi_interconnect_0_M00_AXI_WVALID;
  wire [39:0]axi_interconnect_0_M01_AXI_ARADDR;
  wire [2:0]axi_interconnect_0_M01_AXI_ARPROT;
  wire axi_interconnect_0_M01_AXI_ARREADY;
  wire axi_interconnect_0_M01_AXI_ARVALID;
  wire [39:0]axi_interconnect_0_M01_AXI_AWADDR;
  wire [2:0]axi_interconnect_0_M01_AXI_AWPROT;
  wire axi_interconnect_0_M01_AXI_AWREADY;
  wire axi_interconnect_0_M01_AXI_AWVALID;
  wire axi_interconnect_0_M01_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M01_AXI_BRESP;
  wire axi_interconnect_0_M01_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M01_AXI_RDATA;
  wire axi_interconnect_0_M01_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M01_AXI_RRESP;
  wire axi_interconnect_0_M01_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M01_AXI_WDATA;
  wire axi_interconnect_0_M01_AXI_WREADY;
  wire [3:0]axi_interconnect_0_M01_AXI_WSTRB;
  wire axi_interconnect_0_M01_AXI_WVALID;
  wire [39:0]axi_interconnect_0_M02_AXI_ARADDR;
  wire [2:0]axi_interconnect_0_M02_AXI_ARPROT;
  wire axi_interconnect_0_M02_AXI_ARREADY;
  wire axi_interconnect_0_M02_AXI_ARVALID;
  wire [39:0]axi_interconnect_0_M02_AXI_AWADDR;
  wire [2:0]axi_interconnect_0_M02_AXI_AWPROT;
  wire axi_interconnect_0_M02_AXI_AWREADY;
  wire axi_interconnect_0_M02_AXI_AWVALID;
  wire axi_interconnect_0_M02_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M02_AXI_BRESP;
  wire axi_interconnect_0_M02_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M02_AXI_RDATA;
  wire axi_interconnect_0_M02_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M02_AXI_RRESP;
  wire axi_interconnect_0_M02_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M02_AXI_WDATA;
  wire axi_interconnect_0_M02_AXI_WREADY;
  wire [3:0]axi_interconnect_0_M02_AXI_WSTRB;
  wire axi_interconnect_0_M02_AXI_WVALID;
  wire [31:0]axi_interconnect_0_M03_AXI_ARADDR;
  wire [2:0]axi_interconnect_0_M03_AXI_ARPROT;
  wire axi_interconnect_0_M03_AXI_ARREADY;
  wire axi_interconnect_0_M03_AXI_ARVALID;
  wire [31:0]axi_interconnect_0_M03_AXI_AWADDR;
  wire [2:0]axi_interconnect_0_M03_AXI_AWPROT;
  wire axi_interconnect_0_M03_AXI_AWREADY;
  wire axi_interconnect_0_M03_AXI_AWVALID;
  wire axi_interconnect_0_M03_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M03_AXI_BRESP;
  wire axi_interconnect_0_M03_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M03_AXI_RDATA;
  wire axi_interconnect_0_M03_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M03_AXI_RRESP;
  wire axi_interconnect_0_M03_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M03_AXI_WDATA;
  wire axi_interconnect_0_M03_AXI_WREADY;
  wire [3:0]axi_interconnect_0_M03_AXI_WSTRB;
  wire axi_interconnect_0_M03_AXI_WVALID;
  wire [39:0]axi_protocol_convert_0_M_AXI_ARADDR;
  wire [2:0]axi_protocol_convert_0_M_AXI_ARPROT;
  wire [0:0]axi_protocol_convert_0_M_AXI_ARREADY;
  wire axi_protocol_convert_0_M_AXI_ARVALID;
  wire [39:0]axi_protocol_convert_0_M_AXI_AWADDR;
  wire [2:0]axi_protocol_convert_0_M_AXI_AWPROT;
  wire [0:0]axi_protocol_convert_0_M_AXI_AWREADY;
  wire axi_protocol_convert_0_M_AXI_AWVALID;
  wire axi_protocol_convert_0_M_AXI_BREADY;
  wire [1:0]axi_protocol_convert_0_M_AXI_BRESP;
  wire [0:0]axi_protocol_convert_0_M_AXI_BVALID;
  wire [31:0]axi_protocol_convert_0_M_AXI_RDATA;
  wire axi_protocol_convert_0_M_AXI_RREADY;
  wire [1:0]axi_protocol_convert_0_M_AXI_RRESP;
  wire [0:0]axi_protocol_convert_0_M_AXI_RVALID;
  wire [31:0]axi_protocol_convert_0_M_AXI_WDATA;
  wire [0:0]axi_protocol_convert_0_M_AXI_WREADY;
  wire [3:0]axi_protocol_convert_0_M_AXI_WSTRB;
  wire axi_protocol_convert_0_M_AXI_WVALID;
  wire [48:0]axi_s_1_ARADDR;
  wire [1:0]axi_s_1_ARBURST;
  wire [3:0]axi_s_1_ARCACHE;
  wire [5:0]axi_s_1_ARID;
  wire [7:0]axi_s_1_ARLEN;
  wire axi_s_1_ARLOCK;
  wire [2:0]axi_s_1_ARPROT;
  wire [3:0]axi_s_1_ARQOS;
  wire axi_s_1_ARREADY;
  wire [2:0]axi_s_1_ARSIZE;
  wire axi_s_1_ARUSER;
  wire axi_s_1_ARVALID;
  wire [48:0]axi_s_1_AWADDR;
  wire [1:0]axi_s_1_AWBURST;
  wire [3:0]axi_s_1_AWCACHE;
  wire [5:0]axi_s_1_AWID;
  wire [7:0]axi_s_1_AWLEN;
  wire axi_s_1_AWLOCK;
  wire [2:0]axi_s_1_AWPROT;
  wire [3:0]axi_s_1_AWQOS;
  wire axi_s_1_AWREADY;
  wire [2:0]axi_s_1_AWSIZE;
  wire axi_s_1_AWUSER;
  wire axi_s_1_AWVALID;
  wire [5:0]axi_s_1_BID;
  wire axi_s_1_BREADY;
  wire [1:0]axi_s_1_BRESP;
  wire axi_s_1_BVALID;
  wire [127:0]axi_s_1_RDATA;
  wire [5:0]axi_s_1_RID;
  wire axi_s_1_RLAST;
  wire axi_s_1_RREADY;
  wire [1:0]axi_s_1_RRESP;
  wire axi_s_1_RVALID;
  wire [127:0]axi_s_1_WDATA;
  wire axi_s_1_WLAST;
  wire axi_s_1_WREADY;
  wire [15:0]axi_s_1_WSTRB;
  wire axi_s_1_WVALID;
  wire [48:0]axi_smc_M00_AXI_ARADDR;
  wire [1:0]axi_smc_M00_AXI_ARBURST;
  wire [7:0]axi_smc_M00_AXI_ARLEN;
  wire [0:0]axi_smc_M00_AXI_ARLOCK;
  wire [3:0]axi_smc_M00_AXI_ARQOS;
  wire axi_smc_M00_AXI_ARREADY;
  wire [2:0]axi_smc_M00_AXI_ARSIZE;
  wire axi_smc_M00_AXI_ARVALID;
  wire [48:0]axi_smc_M00_AXI_AWADDR;
  wire [1:0]axi_smc_M00_AXI_AWBURST;
  wire [7:0]axi_smc_M00_AXI_AWLEN;
  wire [0:0]axi_smc_M00_AXI_AWLOCK;
  wire [3:0]axi_smc_M00_AXI_AWQOS;
  wire axi_smc_M00_AXI_AWREADY;
  wire [2:0]axi_smc_M00_AXI_AWSIZE;
  wire axi_smc_M00_AXI_AWVALID;
  wire axi_smc_M00_AXI_BREADY;
  wire [1:0]axi_smc_M00_AXI_BRESP;
  wire axi_smc_M00_AXI_BVALID;
  wire [127:0]axi_smc_M00_AXI_RDATA;
  wire axi_smc_M00_AXI_RLAST;
  wire axi_smc_M00_AXI_RREADY;
  wire [1:0]axi_smc_M00_AXI_RRESP;
  wire axi_smc_M00_AXI_RVALID;
  wire [127:0]axi_smc_M00_AXI_WDATA;
  wire axi_smc_M00_AXI_WLAST;
  wire axi_smc_M00_AXI_WREADY;
  wire [15:0]axi_smc_M00_AXI_WSTRB;
  wire axi_smc_M00_AXI_WVALID;
  wire clk_in1_0_1;
  wire [0:0]clk_rst_peripheral_aresetn2;
  wire clk_wiz_0_clk_1x_out;
  wire clk_wiz_0_clk_out4;
  wire clk_wiz_0_clk_out5;
  wire clk_wiz_1_clk_122M;
  wire clk_wiz_1_clk_15M;
  wire clk_wiz_1_clk_245M;
  wire clk_wiz_1_clk_491M;
  wire cpll_refclk_0_1;
  wire ddr4_0_C0_DDR4_ACT_N;
  wire [16:0]ddr4_0_C0_DDR4_ADR;
  wire [1:0]ddr4_0_C0_DDR4_BA;
  wire [0:0]ddr4_0_C0_DDR4_BG;
  wire [0:0]ddr4_0_C0_DDR4_CKE;
  wire [0:0]ddr4_0_C0_DDR4_CK_C;
  wire [0:0]ddr4_0_C0_DDR4_CK_T;
  wire [0:0]ddr4_0_C0_DDR4_CS_N;
  wire [3:0]ddr4_0_C0_DDR4_DM_N;
  wire [31:0]ddr4_0_C0_DDR4_DQ;
  wire [3:0]ddr4_0_C0_DDR4_DQS_C;
  wire [3:0]ddr4_0_C0_DDR4_DQS_T;
  wire [0:0]ddr4_0_C0_DDR4_ODT;
  wire ddr4_0_C0_DDR4_RESET_N;
  wire ddr4_0_c0_ddr4_ui_clk;
  wire ddr4_0_c0_init_calib_complete;
  wire [14:0]dma_subsystem_BRAM_PORTA_0_ADDR;
  wire dma_subsystem_BRAM_PORTA_0_CLK;
  wire [31:0]dma_subsystem_BRAM_PORTA_0_DIN;
  wire [31:0]dma_subsystem_BRAM_PORTA_0_DOUT;
  wire dma_subsystem_BRAM_PORTA_0_EN;
  wire dma_subsystem_BRAM_PORTA_0_RST;
  wire [3:0]dma_subsystem_BRAM_PORTA_0_WE;
  wire [49:0]emio_gpio_i_0_1;
  wire fre_modfy_flag_0_1;
  wire [3:0]intr_comb_dout;
  wire jesd204_phy_0_gt_powergood;
  wire jesd204_phy_0_rxoutclk;
  wire [3:0]jesd204_phy_0_txn_out;
  wire jesd204_phy_0_txoutclk;
  wire [3:0]jesd204_phy_0_txp_out;
  wire jesd204_rx_rx_sync;
  wire mb_debug_sys_rst_0_1;
  wire orx_0_flag_0_1;
  wire [63:0]orx_conver_top_0_axis_srx_TDATA;
  wire orx_conver_top_0_axis_srx_TREADY;
  wire [7:0]orx_conver_top_0_axis_srx_TUSER;
  wire orx_conver_top_0_axis_srx_TVALID;
  wire [2:0]orx_conver_top_0_fb_ctrl;
  wire orx_conver_top_0_orx_1_ctrl;
  wire orx_conver_top_0_orx_1_enable;
  wire orx_conver_top_0_orx_1_select;
  wire orx_conver_top_0_orx_3_enable;
  wire orx_conver_top_0_orx_3_select;
  wire [31:0]orx_conver_top_0_pwr_orx_data;
  wire orx_conver_top_0_pwr_sts_flag;
  wire [7:0]orx_conver_top_0_pwr_sts_infor;
  wire proc_sys_reset_0_mb_reset;
  wire [0:0]proc_sys_reset_0_peripheral_aresetn;
  wire [0:0]proc_sys_reset_0_peripheral_reset;
  wire [0:2]proc_sys_reset_0_peripheral_reset1;
  wire [0:0]proc_sys_reset_1_interconnect_aresetn;
  wire [0:0]proc_sys_reset_1_peripheral_aresetn;
  wire [0:0]proc_sys_reset_2_peripheral_aresetn;
  wire [0:0]proc_sys_reset_3_peripheral_reset;
  wire qpll0_refclk_0_1;
  wire qpll1_refclk_0_1;
  wire [31:0]rd_data_0_1;
  wire rd_vld_0_1;
  wire reset_0_1;
  wire rst_sync_0_1;
  wire [16:0]rx_conver_top_jesd_rx_err;
  wire [63:0]rx_conver_top_rx_sum_square;
  wire rx_conver_top_rx_sum_square_vld;
  wire [127:0]rx_conver_top_tx_data;
  wire rx_conver_top_tx_valid;
  wire rx_core_clk_0_1;
  wire [15:0]rx_meter_point_0_1;
  wire rx_power_trigger_0_1;
  wire [7:0]rx_tx_enable_0_1;
  wire [3:0]rxn_in_0_1;
  wire [3:0]rxp_in_0_1;
  wire [1:0]s_axi_lite_0_led_test;
  wire [7:0]s_axi_lite_0_srx_cfg_user;
  wire [15:0]s_axi_lite_0_srx_cfg_vld;
  wire [42:0]s_axi_lite_0_wr_rd_data;
  wire s_axi_lite_0_wr_rd_vld;
  wire [127:0]s_axis_din_0_1_TDATA;
  wire s_axis_din_0_1_TLAST;
  wire s_axis_din_0_1_TREADY;
  wire [31:0]s_axis_din_0_1_TUSER;
  wire s_axis_din_0_1_TVALID;
  wire [127:0]tx_conver_top_0_pwr_tx_data;
  wire tx_core_clk_0_1;
  wire [7:0]tx_orx_map_0_1;
  wire tx_sync_0_1;
  wire tx_sysref_0_1;
  wire [0:0]util_vector_logic_0_Res;
  wire [2:0]xlconstant_1_dout;
  wire [39:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARADDR;
  wire [1:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARBURST;
  wire [3:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARCACHE;
  wire [15:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARID;
  wire [7:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARLEN;
  wire zynq_ultra_ps_M_AXI_HPM1_FPD_ARLOCK;
  wire [2:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARPROT;
  wire [3:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARQOS;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARREADY;
  wire [2:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARSIZE;
  wire [15:0]zynq_ultra_ps_M_AXI_HPM1_FPD_ARUSER;
  wire zynq_ultra_ps_M_AXI_HPM1_FPD_ARVALID;
  wire [39:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWADDR;
  wire [1:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWBURST;
  wire [3:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWCACHE;
  wire [15:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWID;
  wire [7:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWLEN;
  wire zynq_ultra_ps_M_AXI_HPM1_FPD_AWLOCK;
  wire [2:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWPROT;
  wire [3:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWQOS;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWREADY;
  wire [2:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWSIZE;
  wire [15:0]zynq_ultra_ps_M_AXI_HPM1_FPD_AWUSER;
  wire zynq_ultra_ps_M_AXI_HPM1_FPD_AWVALID;
  wire [15:0]zynq_ultra_ps_M_AXI_HPM1_FPD_BID;
  wire zynq_ultra_ps_M_AXI_HPM1_FPD_BREADY;
  wire [1:0]zynq_ultra_ps_M_AXI_HPM1_FPD_BRESP;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_BVALID;
  wire [31:0]zynq_ultra_ps_M_AXI_HPM1_FPD_RDATA;
  wire [15:0]zynq_ultra_ps_M_AXI_HPM1_FPD_RID;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_RLAST;
  wire zynq_ultra_ps_M_AXI_HPM1_FPD_RREADY;
  wire [1:0]zynq_ultra_ps_M_AXI_HPM1_FPD_RRESP;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_RVALID;
  wire [31:0]zynq_ultra_ps_M_AXI_HPM1_FPD_WDATA;
  wire zynq_ultra_ps_M_AXI_HPM1_FPD_WLAST;
  wire [0:0]zynq_ultra_ps_M_AXI_HPM1_FPD_WREADY;
  wire [3:0]zynq_ultra_ps_M_AXI_HPM1_FPD_WSTRB;
  wire zynq_ultra_ps_M_AXI_HPM1_FPD_WVALID;
  wire [39:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARADDR;
  wire [1:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARBURST;
  wire [3:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARCACHE;
  wire [15:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARID;
  wire [7:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARLEN;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARLOCK;
  wire [2:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARPROT;
  wire [3:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARQOS;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARREADY;
  wire [2:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARSIZE;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARVALID;
  wire [39:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWADDR;
  wire [1:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWBURST;
  wire [3:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWCACHE;
  wire [15:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWID;
  wire [7:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWLEN;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWLOCK;
  wire [2:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWPROT;
  wire [3:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWQOS;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWREADY;
  wire [2:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWSIZE;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWVALID;
  wire [15:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BID;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BREADY;
  wire [1:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BRESP;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BVALID;
  wire [31:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RDATA;
  wire [15:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RID;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RLAST;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RREADY;
  wire [1:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RRESP;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RVALID;
  wire [31:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WDATA;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WLAST;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WREADY;
  wire [3:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WSTRB;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WVALID;
  wire zynq_ultra_ps_e_0_pl_clk0;
  wire zynq_ultra_ps_e_0_pl_resetn0;
  wire [49:0]zynq_ultra_ps_emio_gpio_o;
  wire [49:0]zynq_ultra_ps_emio_gpio_t;

  assign BRAM_PORTA_0_addr[14:0] = dma_subsystem_BRAM_PORTA_0_ADDR;
  assign BRAM_PORTA_0_clk = dma_subsystem_BRAM_PORTA_0_CLK;
  assign BRAM_PORTA_0_din[31:0] = dma_subsystem_BRAM_PORTA_0_DIN;
  assign BRAM_PORTA_0_en = dma_subsystem_BRAM_PORTA_0_EN;
  assign BRAM_PORTA_0_rst = dma_subsystem_BRAM_PORTA_0_RST;
  assign BRAM_PORTA_0_we[3:0] = dma_subsystem_BRAM_PORTA_0_WE;
  assign C0_SYS_CLK_0_1_CLK_N = c0_sys_clk_n;
  assign C0_SYS_CLK_0_1_CLK_P = c0_sys_clk_p;
  assign In3_0_1 = nvme0_irq[0];
  assign M_AXIS_MM2S_tdata[127:0] = axi_dma_0_M_AXIS_MM2S_TDATA;
  assign M_AXIS_MM2S_tkeep[15:0] = axi_dma_0_M_AXIS_MM2S_TKEEP;
  assign M_AXIS_MM2S_tlast = axi_dma_0_M_AXIS_MM2S_TLAST;
  assign M_AXIS_MM2S_tvalid = axi_dma_0_M_AXIS_MM2S_TVALID;
  assign S00_AXI_0_1_ARADDR = ddr4_axi_araddr[63:0];
  assign S00_AXI_0_1_ARBURST = ddr4_axi_arburst[1:0];
  assign S00_AXI_0_1_ARCACHE = ddr4_axi_arcache[3:0];
  assign S00_AXI_0_1_ARID = ddr4_axi_arid[3:0];
  assign S00_AXI_0_1_ARLEN = ddr4_axi_arlen[7:0];
  assign S00_AXI_0_1_ARLOCK = ddr4_axi_arlock[0];
  assign S00_AXI_0_1_ARPROT = ddr4_axi_arprot[2:0];
  assign S00_AXI_0_1_ARQOS = ddr4_axi_arqos[3:0];
  assign S00_AXI_0_1_ARREGION = ddr4_axi_arregion[3:0];
  assign S00_AXI_0_1_ARSIZE = ddr4_axi_arsize[2:0];
  assign S00_AXI_0_1_ARVALID = ddr4_axi_arvalid;
  assign S00_AXI_0_1_AWADDR = ddr4_axi_awaddr[63:0];
  assign S00_AXI_0_1_AWBURST = ddr4_axi_awburst[1:0];
  assign S00_AXI_0_1_AWCACHE = ddr4_axi_awcache[3:0];
  assign S00_AXI_0_1_AWID = ddr4_axi_awid[3:0];
  assign S00_AXI_0_1_AWLEN = ddr4_axi_awlen[7:0];
  assign S00_AXI_0_1_AWLOCK = ddr4_axi_awlock[0];
  assign S00_AXI_0_1_AWPROT = ddr4_axi_awprot[2:0];
  assign S00_AXI_0_1_AWQOS = ddr4_axi_awqos[3:0];
  assign S00_AXI_0_1_AWREGION = ddr4_axi_awregion[3:0];
  assign S00_AXI_0_1_AWSIZE = ddr4_axi_awsize[2:0];
  assign S00_AXI_0_1_AWVALID = ddr4_axi_awvalid;
  assign S00_AXI_0_1_BREADY = ddr4_axi_bready;
  assign S00_AXI_0_1_RREADY = ddr4_axi_rready;
  assign S00_AXI_0_1_WDATA = ddr4_axi_wdata[255:0];
  assign S00_AXI_0_1_WLAST = ddr4_axi_wlast;
  assign S00_AXI_0_1_WSTRB = ddr4_axi_wstrb[31:0];
  assign S00_AXI_0_1_WVALID = ddr4_axi_wvalid;
  assign S01_AXI_0_1_ARADDR = nvme0_axi_araddr[63:0];
  assign S01_AXI_0_1_ARBURST = nvme0_axi_arburst[1:0];
  assign S01_AXI_0_1_ARCACHE = nvme0_axi_arcache[3:0];
  assign S01_AXI_0_1_ARID = nvme0_axi_arid[3:0];
  assign S01_AXI_0_1_ARLEN = nvme0_axi_arlen[7:0];
  assign S01_AXI_0_1_ARLOCK = nvme0_axi_arlock[0];
  assign S01_AXI_0_1_ARPROT = nvme0_axi_arprot[2:0];
  assign S01_AXI_0_1_ARQOS = nvme0_axi_arqos[3:0];
  assign S01_AXI_0_1_ARREGION = nvme0_axi_arregion[3:0];
  assign S01_AXI_0_1_ARSIZE = nvme0_axi_arsize[2:0];
  assign S01_AXI_0_1_ARVALID = nvme0_axi_arvalid;
  assign S01_AXI_0_1_AWADDR = nvme0_axi_awaddr[63:0];
  assign S01_AXI_0_1_AWBURST = nvme0_axi_awburst[1:0];
  assign S01_AXI_0_1_AWCACHE = nvme0_axi_awcache[3:0];
  assign S01_AXI_0_1_AWID = nvme0_axi_awid[3:0];
  assign S01_AXI_0_1_AWLEN = nvme0_axi_awlen[7:0];
  assign S01_AXI_0_1_AWLOCK = nvme0_axi_awlock[0];
  assign S01_AXI_0_1_AWPROT = nvme0_axi_awprot[2:0];
  assign S01_AXI_0_1_AWQOS = nvme0_axi_awqos[3:0];
  assign S01_AXI_0_1_AWREGION = nvme0_axi_awregion[3:0];
  assign S01_AXI_0_1_AWSIZE = nvme0_axi_awsize[2:0];
  assign S01_AXI_0_1_AWVALID = nvme0_axi_awvalid;
  assign S01_AXI_0_1_BREADY = nvme0_axi_bready;
  assign S01_AXI_0_1_RREADY = nvme0_axi_rready;
  assign S01_AXI_0_1_WDATA = nvme0_axi_wdata[255:0];
  assign S01_AXI_0_1_WLAST = nvme0_axi_wlast;
  assign S01_AXI_0_1_WSTRB = nvme0_axi_wstrb[31:0];
  assign S01_AXI_0_1_WVALID = nvme0_axi_wvalid;
  assign S_AXIS_S2MM_1_TDATA = S_AXIS_S2MM_tdata[127:0];
  assign S_AXIS_S2MM_1_TKEEP = S_AXIS_S2MM_tkeep[15:0];
  assign S_AXIS_S2MM_1_TLAST = S_AXIS_S2MM_tlast;
  assign S_AXIS_S2MM_1_TVALID = S_AXIS_S2MM_tvalid;
  assign S_AXIS_S2MM_tready = S_AXIS_S2MM_1_TREADY;
  assign S_AXI_0_1_ARADDR = ten_gb_axi_araddr[63:0];
  assign S_AXI_0_1_ARBURST = ten_gb_axi_arburst[1:0];
  assign S_AXI_0_1_ARCACHE = ten_gb_axi_arcache[3:0];
  assign S_AXI_0_1_ARID = ten_gb_axi_arid[3:0];
  assign S_AXI_0_1_ARLEN = ten_gb_axi_arlen[7:0];
  assign S_AXI_0_1_ARLOCK = ten_gb_axi_arlock[0];
  assign S_AXI_0_1_ARPROT = ten_gb_axi_arprot[2:0];
  assign S_AXI_0_1_ARQOS = ten_gb_axi_arqos[3:0];
  assign S_AXI_0_1_ARREGION = ten_gb_axi_arregion[3:0];
  assign S_AXI_0_1_ARSIZE = ten_gb_axi_arsize[2:0];
  assign S_AXI_0_1_ARVALID = ten_gb_axi_arvalid;
  assign S_AXI_0_1_AWADDR = ten_gb_axi_awaddr[63:0];
  assign S_AXI_0_1_AWBURST = ten_gb_axi_awburst[1:0];
  assign S_AXI_0_1_AWCACHE = ten_gb_axi_awcache[3:0];
  assign S_AXI_0_1_AWID = ten_gb_axi_awid[3:0];
  assign S_AXI_0_1_AWLEN = ten_gb_axi_awlen[7:0];
  assign S_AXI_0_1_AWLOCK = ten_gb_axi_awlock[0];
  assign S_AXI_0_1_AWPROT = ten_gb_axi_awprot[2:0];
  assign S_AXI_0_1_AWQOS = ten_gb_axi_awqos[3:0];
  assign S_AXI_0_1_AWREGION = ten_gb_axi_awregion[3:0];
  assign S_AXI_0_1_AWSIZE = ten_gb_axi_awsize[2:0];
  assign S_AXI_0_1_AWVALID = ten_gb_axi_awvalid;
  assign S_AXI_0_1_BREADY = ten_gb_axi_bready;
  assign S_AXI_0_1_RREADY = ten_gb_axi_rready;
  assign S_AXI_0_1_WDATA = ten_gb_axi_wdata[63:0];
  assign S_AXI_0_1_WLAST = ten_gb_axi_wlast;
  assign S_AXI_0_1_WSTRB = ten_gb_axi_wstrb[7:0];
  assign S_AXI_0_1_WVALID = ten_gb_axi_wvalid;
  assign axi_dma_0_M_AXIS_MM2S_TREADY = M_AXIS_MM2S_tready;
  assign axi_interconnect_0_M03_AXI_ARREADY = nvme0_axi_lite_arready;
  assign axi_interconnect_0_M03_AXI_AWREADY = nvme0_axi_lite_awready;
  assign axi_interconnect_0_M03_AXI_BRESP = nvme0_axi_lite_bresp[1:0];
  assign axi_interconnect_0_M03_AXI_BVALID = nvme0_axi_lite_bvalid;
  assign axi_interconnect_0_M03_AXI_RDATA = nvme0_axi_lite_rdata[31:0];
  assign axi_interconnect_0_M03_AXI_RRESP = nvme0_axi_lite_rresp[1:0];
  assign axi_interconnect_0_M03_AXI_RVALID = nvme0_axi_lite_rvalid;
  assign axi_interconnect_0_M03_AXI_WREADY = nvme0_axi_lite_wready;
  assign axi_s_1_ARADDR = axi_s_araddr[48:0];
  assign axi_s_1_ARBURST = axi_s_arburst[1:0];
  assign axi_s_1_ARCACHE = axi_s_arcache[3:0];
  assign axi_s_1_ARID = axi_s_arid[5:0];
  assign axi_s_1_ARLEN = axi_s_arlen[7:0];
  assign axi_s_1_ARLOCK = axi_s_arlock;
  assign axi_s_1_ARPROT = axi_s_arprot[2:0];
  assign axi_s_1_ARQOS = axi_s_arqos[3:0];
  assign axi_s_1_ARSIZE = axi_s_arsize[2:0];
  assign axi_s_1_ARUSER = axi_s_aruser;
  assign axi_s_1_ARVALID = axi_s_arvalid;
  assign axi_s_1_AWADDR = axi_s_awaddr[48:0];
  assign axi_s_1_AWBURST = axi_s_awburst[1:0];
  assign axi_s_1_AWCACHE = axi_s_awcache[3:0];
  assign axi_s_1_AWID = axi_s_awid[5:0];
  assign axi_s_1_AWLEN = axi_s_awlen[7:0];
  assign axi_s_1_AWLOCK = axi_s_awlock;
  assign axi_s_1_AWPROT = axi_s_awprot[2:0];
  assign axi_s_1_AWQOS = axi_s_awqos[3:0];
  assign axi_s_1_AWSIZE = axi_s_awsize[2:0];
  assign axi_s_1_AWUSER = axi_s_awuser;
  assign axi_s_1_AWVALID = axi_s_awvalid;
  assign axi_s_1_BREADY = axi_s_bready;
  assign axi_s_1_RREADY = axi_s_rready;
  assign axi_s_1_WDATA = axi_s_wdata[127:0];
  assign axi_s_1_WLAST = axi_s_wlast;
  assign axi_s_1_WSTRB = axi_s_wstrb[15:0];
  assign axi_s_1_WVALID = axi_s_wvalid;
  assign axi_s_arready = axi_s_1_ARREADY;
  assign axi_s_awready = axi_s_1_AWREADY;
  assign axi_s_bid[5:0] = axi_s_1_BID;
  assign axi_s_bresp[1:0] = axi_s_1_BRESP;
  assign axi_s_bvalid = axi_s_1_BVALID;
  assign axi_s_rdata[127:0] = axi_s_1_RDATA;
  assign axi_s_rid[5:0] = axi_s_1_RID;
  assign axi_s_rlast = axi_s_1_RLAST;
  assign axi_s_rresp[1:0] = axi_s_1_RRESP;
  assign axi_s_rvalid = axi_s_1_RVALID;
  assign axi_s_wready = axi_s_1_WREADY;
  assign c0_ddr4_act_n = ddr4_0_C0_DDR4_ACT_N;
  assign c0_ddr4_adr[16:0] = ddr4_0_C0_DDR4_ADR;
  assign c0_ddr4_ba[1:0] = ddr4_0_C0_DDR4_BA;
  assign c0_ddr4_bg[0] = ddr4_0_C0_DDR4_BG;
  assign c0_ddr4_ck_c[0] = ddr4_0_C0_DDR4_CK_C;
  assign c0_ddr4_ck_t[0] = ddr4_0_C0_DDR4_CK_T;
  assign c0_ddr4_cke[0] = ddr4_0_C0_DDR4_CKE;
  assign c0_ddr4_cs_n[0] = ddr4_0_C0_DDR4_CS_N;
  assign c0_ddr4_odt[0] = ddr4_0_C0_DDR4_ODT;
  assign c0_ddr4_reset_n = ddr4_0_C0_DDR4_RESET_N;
  assign cfr_axis_tready = s_axis_din_0_1_TREADY;
  assign clk_122M = clk_wiz_1_clk_122M;
  assign clk_15M = clk_wiz_1_clk_15M;
  assign clk_1x_out = clk_wiz_0_clk_1x_out;
  assign clk_245M = clk_wiz_1_clk_245M;
  assign clk_491M = clk_wiz_1_clk_491M;
  assign clk_in1_0_1 = refclk_122m;
  assign cpll_refclk_0_1 = cpll_refclk_0;
  assign ddr4_aresetn[0] = util_vector_logic_0_Res;
  assign ddr4_axi_arready = S00_AXI_0_1_ARREADY;
  assign ddr4_axi_awready = S00_AXI_0_1_AWREADY;
  assign ddr4_axi_bid[3:0] = S00_AXI_0_1_BID;
  assign ddr4_axi_bresp[1:0] = S00_AXI_0_1_BRESP;
  assign ddr4_axi_bvalid = S00_AXI_0_1_BVALID;
  assign ddr4_axi_rdata[255:0] = S00_AXI_0_1_RDATA;
  assign ddr4_axi_rid[3:0] = S00_AXI_0_1_RID;
  assign ddr4_axi_rlast = S00_AXI_0_1_RLAST;
  assign ddr4_axi_rresp[1:0] = S00_AXI_0_1_RRESP;
  assign ddr4_axi_rvalid = S00_AXI_0_1_RVALID;
  assign ddr4_axi_wready = S00_AXI_0_1_WREADY;
  assign ddr4_clk = ddr4_0_c0_ddr4_ui_clk;
  assign dma_subsystem_BRAM_PORTA_0_DOUT = BRAM_PORTA_0_dout[31:0];
  assign emio_gpio_i_0_1 = emio_gpio_i[49:0];
  assign emio_gpio_o[49:0] = zynq_ultra_ps_emio_gpio_o;
  assign emio_gpio_t[49:0] = zynq_ultra_ps_emio_gpio_t;
  assign fb_ctrl[2:0] = orx_conver_top_0_fb_ctrl;
  assign fre_modfy_flag_0_1 = fre_modfy_flag;
  assign gt_powergood = jesd204_phy_0_gt_powergood;
  assign init_calib_complete = ddr4_0_c0_init_calib_complete;
  assign jesd_rx_err[16:0] = rx_conver_top_jesd_rx_err;
  assign led_test_0[1:0] = s_axi_lite_0_led_test;
  assign mb_debug_sys_rst_0_1 = mb_debug_sys_rst;
  assign mb_reset = proc_sys_reset_0_mb_reset;
  assign mm2s_reset_n = axi_dma_0_mm2s_prmry_reset_out_n;
  assign nvme0_axi_arready = S01_AXI_0_1_ARREADY;
  assign nvme0_axi_awready = S01_AXI_0_1_AWREADY;
  assign nvme0_axi_bid[3:0] = S01_AXI_0_1_BID;
  assign nvme0_axi_bresp[1:0] = S01_AXI_0_1_BRESP;
  assign nvme0_axi_bvalid = S01_AXI_0_1_BVALID;
  assign nvme0_axi_lite_araddr[31:0] = axi_interconnect_0_M03_AXI_ARADDR;
  assign nvme0_axi_lite_arprot[2:0] = axi_interconnect_0_M03_AXI_ARPROT;
  assign nvme0_axi_lite_arvalid = axi_interconnect_0_M03_AXI_ARVALID;
  assign nvme0_axi_lite_awaddr[31:0] = axi_interconnect_0_M03_AXI_AWADDR;
  assign nvme0_axi_lite_awprot[2:0] = axi_interconnect_0_M03_AXI_AWPROT;
  assign nvme0_axi_lite_awvalid = axi_interconnect_0_M03_AXI_AWVALID;
  assign nvme0_axi_lite_bready = axi_interconnect_0_M03_AXI_BREADY;
  assign nvme0_axi_lite_clk = clk_wiz_0_clk_out4;
  assign nvme0_axi_lite_rready = axi_interconnect_0_M03_AXI_RREADY;
  assign nvme0_axi_lite_rstn[0] = proc_sys_reset_2_peripheral_aresetn;
  assign nvme0_axi_lite_wdata[31:0] = axi_interconnect_0_M03_AXI_WDATA;
  assign nvme0_axi_lite_wstrb[3:0] = axi_interconnect_0_M03_AXI_WSTRB;
  assign nvme0_axi_lite_wvalid = axi_interconnect_0_M03_AXI_WVALID;
  assign nvme0_axi_rdata[255:0] = S01_AXI_0_1_RDATA;
  assign nvme0_axi_rid[3:0] = S01_AXI_0_1_RID;
  assign nvme0_axi_rlast = S01_AXI_0_1_RLAST;
  assign nvme0_axi_rresp[1:0] = S01_AXI_0_1_RRESP;
  assign nvme0_axi_rvalid = S01_AXI_0_1_RVALID;
  assign nvme0_axi_wready = S01_AXI_0_1_WREADY;
  assign nvme0_clk = clk_wiz_0_clk_out5;
  assign nvme0_srst[0] = proc_sys_reset_3_peripheral_reset;
  assign orx_0_flag_0_1 = orx_0_flag;
  assign orx_1_ctrl = orx_conver_top_0_orx_1_ctrl;
  assign orx_1_enable = orx_conver_top_0_orx_1_enable;
  assign orx_1_select = orx_conver_top_0_orx_1_select;
  assign orx_3_enable = orx_conver_top_0_orx_3_enable;
  assign orx_3_select = orx_conver_top_0_orx_3_select;
  assign orx_axis_tdata[63:0] = orx_conver_top_0_axis_srx_TDATA;
  assign orx_axis_tuser[7:0] = orx_conver_top_0_axis_srx_TUSER;
  assign orx_axis_tvalid = orx_conver_top_0_axis_srx_TVALID;
  assign orx_conver_top_0_axis_srx_TREADY = orx_axis_tready;
  assign peripheral_reset[0:2] = proc_sys_reset_0_peripheral_reset1;
  assign pwr_orx_data[31:0] = orx_conver_top_0_pwr_orx_data;
  assign pwr_sts_flag = orx_conver_top_0_pwr_sts_flag;
  assign pwr_sts_infor[7:0] = orx_conver_top_0_pwr_sts_infor;
  assign pwr_tx_data[127:0] = tx_conver_top_0_pwr_tx_data;
  assign qpll0_refclk_0_1 = qpll0_refclk_0;
  assign qpll1_refclk_0_1 = qpll1_refclk_0;
  assign rd_data_0_1 = rd_data[31:0];
  assign rd_vld_0_1 = rd_vld;
  assign reset_0_1 = sysrst;
  assign rst_sync_0_1 = rst_sync;
  assign rx_core_clk_0_1 = rx_core_clk;
  assign rx_meter_point_0_1 = rx_meter_point[15:0];
  assign rx_power_trigger_0_1 = rx_power_trigger;
  assign rx_sum_square[63:0] = rx_conver_top_rx_sum_square;
  assign rx_sum_square_vld = rx_conver_top_rx_sum_square_vld;
  assign rx_sync = jesd204_rx_rx_sync;
  assign rx_tx_enable_0_1 = rx_tx_enable[7:0];
  assign rxn_in_0_1 = rxn_in_0[3:0];
  assign rxoutclk = jesd204_phy_0_rxoutclk;
  assign rxp_in_0_1 = rxp_in_0[3:0];
  assign s2mm_reset_n = axi_dma_0_s2mm_prmry_reset_out_n;
  assign s_axis_din_0_1_TDATA = cfr_axis_tdata[127:0];
  assign s_axis_din_0_1_TLAST = cfr_axis_tlast;
  assign s_axis_din_0_1_TUSER = cfr_axis_tuser[31:0];
  assign s_axis_din_0_1_TVALID = cfr_axis_tvalid;
  assign srx_cfg_user[7:0] = s_axi_lite_0_srx_cfg_user;
  assign srx_cfg_vld[15:0] = s_axi_lite_0_srx_cfg_vld;
  assign ten_gb_axi_arready = S_AXI_0_1_ARREADY;
  assign ten_gb_axi_awready = S_AXI_0_1_AWREADY;
  assign ten_gb_axi_bid[3:0] = S_AXI_0_1_BID;
  assign ten_gb_axi_bresp[1:0] = S_AXI_0_1_BRESP;
  assign ten_gb_axi_bvalid = S_AXI_0_1_BVALID;
  assign ten_gb_axi_rdata[63:0] = S_AXI_0_1_RDATA;
  assign ten_gb_axi_rid[3:0] = S_AXI_0_1_RID;
  assign ten_gb_axi_rlast = S_AXI_0_1_RLAST;
  assign ten_gb_axi_rresp[1:0] = S_AXI_0_1_RRESP;
  assign ten_gb_axi_rvalid = S_AXI_0_1_RVALID;
  assign ten_gb_axi_wready = S_AXI_0_1_WREADY;
  assign tx_core_clk_0_1 = tx_core_clk;
  assign tx_data[127:0] = rx_conver_top_tx_data;
  assign tx_orx_map_0_1 = tx_orx_map[7:0];
  assign tx_sync_0_1 = tx_sync_0;
  assign tx_sysref_0_1 = sysref;
  assign tx_valid = rx_conver_top_tx_valid;
  assign txn_out_0[3:0] = jesd204_phy_0_txn_out;
  assign txoutclk = jesd204_phy_0_txoutclk;
  assign txp_out_0[3:0] = jesd204_phy_0_txp_out;
  assign wr_rd_data[42:0] = s_axi_lite_0_wr_rd_data;
  assign wr_rd_vld = s_axi_lite_0_wr_rd_vld;
  dpd_jesd_axi_interconnect_0_0 axi_interconnect_0
       (.ACLK(clk_wiz_0_clk_1x_out),
        .ARESETN(proc_sys_reset_0_peripheral_reset),
        .M00_ACLK(clk_wiz_0_clk_1x_out),
        .M00_ARESETN(proc_sys_reset_0_peripheral_reset),
        .M00_AXI_araddr(axi_interconnect_0_M00_AXI_ARADDR),
        .M00_AXI_arprot(axi_interconnect_0_M00_AXI_ARPROT),
        .M00_AXI_arready(axi_interconnect_0_M00_AXI_ARREADY),
        .M00_AXI_arvalid(axi_interconnect_0_M00_AXI_ARVALID),
        .M00_AXI_awaddr(axi_interconnect_0_M00_AXI_AWADDR),
        .M00_AXI_awprot(axi_interconnect_0_M00_AXI_AWPROT),
        .M00_AXI_awready(axi_interconnect_0_M00_AXI_AWREADY),
        .M00_AXI_awvalid(axi_interconnect_0_M00_AXI_AWVALID),
        .M00_AXI_bready(axi_interconnect_0_M00_AXI_BREADY),
        .M00_AXI_bresp(axi_interconnect_0_M00_AXI_BRESP),
        .M00_AXI_bvalid(axi_interconnect_0_M00_AXI_BVALID),
        .M00_AXI_rdata(axi_interconnect_0_M00_AXI_RDATA),
        .M00_AXI_rready(axi_interconnect_0_M00_AXI_RREADY),
        .M00_AXI_rresp(axi_interconnect_0_M00_AXI_RRESP),
        .M00_AXI_rvalid(axi_interconnect_0_M00_AXI_RVALID),
        .M00_AXI_wdata(axi_interconnect_0_M00_AXI_WDATA),
        .M00_AXI_wready(axi_interconnect_0_M00_AXI_WREADY),
        .M00_AXI_wstrb(axi_interconnect_0_M00_AXI_WSTRB),
        .M00_AXI_wvalid(axi_interconnect_0_M00_AXI_WVALID),
        .M01_ACLK(clk_wiz_0_clk_1x_out),
        .M01_ARESETN(proc_sys_reset_0_peripheral_reset),
        .M01_AXI_araddr(axi_interconnect_0_M01_AXI_ARADDR),
        .M01_AXI_arprot(axi_interconnect_0_M01_AXI_ARPROT),
        .M01_AXI_arready(axi_interconnect_0_M01_AXI_ARREADY),
        .M01_AXI_arvalid(axi_interconnect_0_M01_AXI_ARVALID),
        .M01_AXI_awaddr(axi_interconnect_0_M01_AXI_AWADDR),
        .M01_AXI_awprot(axi_interconnect_0_M01_AXI_AWPROT),
        .M01_AXI_awready(axi_interconnect_0_M01_AXI_AWREADY),
        .M01_AXI_awvalid(axi_interconnect_0_M01_AXI_AWVALID),
        .M01_AXI_bready(axi_interconnect_0_M01_AXI_BREADY),
        .M01_AXI_bresp(axi_interconnect_0_M01_AXI_BRESP),
        .M01_AXI_bvalid(axi_interconnect_0_M01_AXI_BVALID),
        .M01_AXI_rdata(axi_interconnect_0_M01_AXI_RDATA),
        .M01_AXI_rready(axi_interconnect_0_M01_AXI_RREADY),
        .M01_AXI_rresp(axi_interconnect_0_M01_AXI_RRESP),
        .M01_AXI_rvalid(axi_interconnect_0_M01_AXI_RVALID),
        .M01_AXI_wdata(axi_interconnect_0_M01_AXI_WDATA),
        .M01_AXI_wready(axi_interconnect_0_M01_AXI_WREADY),
        .M01_AXI_wstrb(axi_interconnect_0_M01_AXI_WSTRB),
        .M01_AXI_wvalid(axi_interconnect_0_M01_AXI_WVALID),
        .M02_ACLK(clk_wiz_0_clk_1x_out),
        .M02_ARESETN(proc_sys_reset_0_peripheral_reset),
        .M02_AXI_araddr(axi_interconnect_0_M02_AXI_ARADDR),
        .M02_AXI_arprot(axi_interconnect_0_M02_AXI_ARPROT),
        .M02_AXI_arready(axi_interconnect_0_M02_AXI_ARREADY),
        .M02_AXI_arvalid(axi_interconnect_0_M02_AXI_ARVALID),
        .M02_AXI_awaddr(axi_interconnect_0_M02_AXI_AWADDR),
        .M02_AXI_awprot(axi_interconnect_0_M02_AXI_AWPROT),
        .M02_AXI_awready(axi_interconnect_0_M02_AXI_AWREADY),
        .M02_AXI_awvalid(axi_interconnect_0_M02_AXI_AWVALID),
        .M02_AXI_bready(axi_interconnect_0_M02_AXI_BREADY),
        .M02_AXI_bresp(axi_interconnect_0_M02_AXI_BRESP),
        .M02_AXI_bvalid(axi_interconnect_0_M02_AXI_BVALID),
        .M02_AXI_rdata(axi_interconnect_0_M02_AXI_RDATA),
        .M02_AXI_rready(axi_interconnect_0_M02_AXI_RREADY),
        .M02_AXI_rresp(axi_interconnect_0_M02_AXI_RRESP),
        .M02_AXI_rvalid(axi_interconnect_0_M02_AXI_RVALID),
        .M02_AXI_wdata(axi_interconnect_0_M02_AXI_WDATA),
        .M02_AXI_wready(axi_interconnect_0_M02_AXI_WREADY),
        .M02_AXI_wstrb(axi_interconnect_0_M02_AXI_WSTRB),
        .M02_AXI_wvalid(axi_interconnect_0_M02_AXI_WVALID),
        .M03_ACLK(clk_wiz_0_clk_out4),
        .M03_ARESETN(proc_sys_reset_2_peripheral_aresetn),
        .M03_AXI_araddr(axi_interconnect_0_M03_AXI_ARADDR),
        .M03_AXI_arprot(axi_interconnect_0_M03_AXI_ARPROT),
        .M03_AXI_arready(axi_interconnect_0_M03_AXI_ARREADY),
        .M03_AXI_arvalid(axi_interconnect_0_M03_AXI_ARVALID),
        .M03_AXI_awaddr(axi_interconnect_0_M03_AXI_AWADDR),
        .M03_AXI_awprot(axi_interconnect_0_M03_AXI_AWPROT),
        .M03_AXI_awready(axi_interconnect_0_M03_AXI_AWREADY),
        .M03_AXI_awvalid(axi_interconnect_0_M03_AXI_AWVALID),
        .M03_AXI_bready(axi_interconnect_0_M03_AXI_BREADY),
        .M03_AXI_bresp(axi_interconnect_0_M03_AXI_BRESP),
        .M03_AXI_bvalid(axi_interconnect_0_M03_AXI_BVALID),
        .M03_AXI_rdata(axi_interconnect_0_M03_AXI_RDATA),
        .M03_AXI_rready(axi_interconnect_0_M03_AXI_RREADY),
        .M03_AXI_rresp(axi_interconnect_0_M03_AXI_RRESP),
        .M03_AXI_rvalid(axi_interconnect_0_M03_AXI_RVALID),
        .M03_AXI_wdata(axi_interconnect_0_M03_AXI_WDATA),
        .M03_AXI_wready(axi_interconnect_0_M03_AXI_WREADY),
        .M03_AXI_wstrb(axi_interconnect_0_M03_AXI_WSTRB),
        .M03_AXI_wvalid(axi_interconnect_0_M03_AXI_WVALID),
        .M04_ACLK(clk_wiz_0_clk_1x_out),
        .M04_ARESETN(proc_sys_reset_0_peripheral_reset),
        .M04_AXI_araddr(S_AXI_1_ARADDR),
        .M04_AXI_arprot(S_AXI_1_ARPROT),
        .M04_AXI_arready(S_AXI_1_ARREADY),
        .M04_AXI_arvalid(S_AXI_1_ARVALID),
        .M04_AXI_awaddr(S_AXI_1_AWADDR),
        .M04_AXI_awprot(S_AXI_1_AWPROT),
        .M04_AXI_awready(S_AXI_1_AWREADY),
        .M04_AXI_awvalid(S_AXI_1_AWVALID),
        .M04_AXI_bready(S_AXI_1_BREADY),
        .M04_AXI_bresp(S_AXI_1_BRESP),
        .M04_AXI_bvalid(S_AXI_1_BVALID),
        .M04_AXI_rdata(S_AXI_1_RDATA),
        .M04_AXI_rready(S_AXI_1_RREADY),
        .M04_AXI_rresp(S_AXI_1_RRESP),
        .M04_AXI_rvalid(S_AXI_1_RVALID),
        .M04_AXI_wdata(S_AXI_1_WDATA),
        .M04_AXI_wready(S_AXI_1_WREADY),
        .M04_AXI_wstrb(S_AXI_1_WSTRB),
        .M04_AXI_wvalid(S_AXI_1_WVALID),
        .S00_ACLK(clk_wiz_0_clk_1x_out),
        .S00_ARESETN(proc_sys_reset_0_peripheral_reset),
        .S00_AXI_araddr(axi_protocol_convert_0_M_AXI_ARADDR),
        .S00_AXI_arprot(axi_protocol_convert_0_M_AXI_ARPROT),
        .S00_AXI_arready(axi_protocol_convert_0_M_AXI_ARREADY),
        .S00_AXI_arvalid(axi_protocol_convert_0_M_AXI_ARVALID),
        .S00_AXI_awaddr(axi_protocol_convert_0_M_AXI_AWADDR),
        .S00_AXI_awprot(axi_protocol_convert_0_M_AXI_AWPROT),
        .S00_AXI_awready(axi_protocol_convert_0_M_AXI_AWREADY),
        .S00_AXI_awvalid(axi_protocol_convert_0_M_AXI_AWVALID),
        .S00_AXI_bready(axi_protocol_convert_0_M_AXI_BREADY),
        .S00_AXI_bresp(axi_protocol_convert_0_M_AXI_BRESP),
        .S00_AXI_bvalid(axi_protocol_convert_0_M_AXI_BVALID),
        .S00_AXI_rdata(axi_protocol_convert_0_M_AXI_RDATA),
        .S00_AXI_rready(axi_protocol_convert_0_M_AXI_RREADY),
        .S00_AXI_rresp(axi_protocol_convert_0_M_AXI_RRESP),
        .S00_AXI_rvalid(axi_protocol_convert_0_M_AXI_RVALID),
        .S00_AXI_wdata(axi_protocol_convert_0_M_AXI_WDATA),
        .S00_AXI_wready(axi_protocol_convert_0_M_AXI_WREADY),
        .S00_AXI_wstrb(axi_protocol_convert_0_M_AXI_WSTRB),
        .S00_AXI_wvalid(axi_protocol_convert_0_M_AXI_WVALID));
  dpd_jesd_axi_protocol_convert_0_0 axi_protocol_convert_0
       (.aclk(clk_wiz_0_clk_1x_out),
        .aresetn(proc_sys_reset_0_peripheral_aresetn),
        .m_axi_araddr(axi_protocol_convert_0_M_AXI_ARADDR),
        .m_axi_arprot(axi_protocol_convert_0_M_AXI_ARPROT),
        .m_axi_arready(axi_protocol_convert_0_M_AXI_ARREADY),
        .m_axi_arvalid(axi_protocol_convert_0_M_AXI_ARVALID),
        .m_axi_awaddr(axi_protocol_convert_0_M_AXI_AWADDR),
        .m_axi_awprot(axi_protocol_convert_0_M_AXI_AWPROT),
        .m_axi_awready(axi_protocol_convert_0_M_AXI_AWREADY),
        .m_axi_awvalid(axi_protocol_convert_0_M_AXI_AWVALID),
        .m_axi_bready(axi_protocol_convert_0_M_AXI_BREADY),
        .m_axi_bresp(axi_protocol_convert_0_M_AXI_BRESP),
        .m_axi_bvalid(axi_protocol_convert_0_M_AXI_BVALID),
        .m_axi_rdata(axi_protocol_convert_0_M_AXI_RDATA),
        .m_axi_rready(axi_protocol_convert_0_M_AXI_RREADY),
        .m_axi_rresp(axi_protocol_convert_0_M_AXI_RRESP),
        .m_axi_rvalid(axi_protocol_convert_0_M_AXI_RVALID),
        .m_axi_wdata(axi_protocol_convert_0_M_AXI_WDATA),
        .m_axi_wready(axi_protocol_convert_0_M_AXI_WREADY),
        .m_axi_wstrb(axi_protocol_convert_0_M_AXI_WSTRB),
        .m_axi_wvalid(axi_protocol_convert_0_M_AXI_WVALID),
        .s_axi_araddr(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARADDR),
        .s_axi_arburst(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARBURST),
        .s_axi_arcache(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARCACHE),
        .s_axi_arid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARID),
        .s_axi_arlen(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARLEN),
        .s_axi_arlock(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARLOCK),
        .s_axi_arprot(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARPROT),
        .s_axi_arqos(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARQOS),
        .s_axi_arready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARREADY),
        .s_axi_arregion({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arsize(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARSIZE),
        .s_axi_arvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARVALID),
        .s_axi_awaddr(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWADDR),
        .s_axi_awburst(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWBURST),
        .s_axi_awcache(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWCACHE),
        .s_axi_awid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWID),
        .s_axi_awlen(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWLEN),
        .s_axi_awlock(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWLOCK),
        .s_axi_awprot(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWPROT),
        .s_axi_awqos(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWQOS),
        .s_axi_awready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWREADY),
        .s_axi_awregion({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awsize(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWSIZE),
        .s_axi_awvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWVALID),
        .s_axi_bid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BID),
        .s_axi_bready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BREADY),
        .s_axi_bresp(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BRESP),
        .s_axi_bvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BVALID),
        .s_axi_rdata(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RDATA),
        .s_axi_rid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RID),
        .s_axi_rlast(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RLAST),
        .s_axi_rready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RREADY),
        .s_axi_rresp(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RRESP),
        .s_axi_rvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RVALID),
        .s_axi_wdata(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WDATA),
        .s_axi_wlast(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WLAST),
        .s_axi_wready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WREADY),
        .s_axi_wstrb(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WSTRB),
        .s_axi_wvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WVALID));
  clk_rst_imp_1VPNNH4 clk_rst
       (.aux_reset_in(zynq_ultra_ps_e_0_pl_resetn0),
        .clk_122M(clk_wiz_1_clk_122M),
        .clk_15M(clk_wiz_1_clk_15M),
        .clk_1x_out(clk_wiz_0_clk_1x_out),
        .clk_245M(clk_wiz_1_clk_245M),
        .clk_491M(clk_wiz_1_clk_491M),
        .clk_in1(zynq_ultra_ps_e_0_pl_clk0),
        .interconnect_aresetn(proc_sys_reset_0_peripheral_reset),
        .interconnect_aresetn1(proc_sys_reset_1_interconnect_aresetn),
        .mb_debug_sys_rst(mb_debug_sys_rst_0_1),
        .mb_reset(proc_sys_reset_0_mb_reset),
        .nvme0_axi_lite_clk(clk_wiz_0_clk_out4),
        .nvme0_axi_lite_rstn(proc_sys_reset_2_peripheral_aresetn),
        .nvme0_clk(clk_wiz_0_clk_out5),
        .nvme0_srst(proc_sys_reset_3_peripheral_reset),
        .peripheral_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .peripheral_aresetn1(proc_sys_reset_1_peripheral_aresetn),
        .peripheral_aresetn2(clk_rst_peripheral_aresetn2),
        .peripheral_reset(proc_sys_reset_0_peripheral_reset1),
        .refclk_122m(clk_in1_0_1),
        .sysrst(reset_0_1));
  ddr_subsystem_imp_5FFIA4 ddr_subsystem
       (.C0_SYS_CLK_0_clk_n(C0_SYS_CLK_0_1_CLK_N),
        .C0_SYS_CLK_0_clk_p(C0_SYS_CLK_0_1_CLK_P),
        .S_AXI_araddr(S_AXI_1_ARADDR),
        .S_AXI_arprot(S_AXI_1_ARPROT),
        .S_AXI_arready(S_AXI_1_ARREADY),
        .S_AXI_arvalid(S_AXI_1_ARVALID),
        .S_AXI_awaddr(S_AXI_1_AWADDR),
        .S_AXI_awprot(S_AXI_1_AWPROT),
        .S_AXI_awready(S_AXI_1_AWREADY),
        .S_AXI_awvalid(S_AXI_1_AWVALID),
        .S_AXI_bready(S_AXI_1_BREADY),
        .S_AXI_bresp(S_AXI_1_BRESP),
        .S_AXI_bvalid(S_AXI_1_BVALID),
        .S_AXI_rdata(S_AXI_1_RDATA),
        .S_AXI_rready(S_AXI_1_RREADY),
        .S_AXI_rresp(S_AXI_1_RRESP),
        .S_AXI_rvalid(S_AXI_1_RVALID),
        .S_AXI_wdata(S_AXI_1_WDATA),
        .S_AXI_wready(S_AXI_1_WREADY),
        .S_AXI_wstrb(S_AXI_1_WSTRB),
        .S_AXI_wvalid(S_AXI_1_WVALID),
        .aresetn(proc_sys_reset_0_peripheral_reset),
        .c0_ddr4_act_n(ddr4_0_C0_DDR4_ACT_N),
        .c0_ddr4_adr(ddr4_0_C0_DDR4_ADR),
        .c0_ddr4_ba(ddr4_0_C0_DDR4_BA),
        .c0_ddr4_bg(ddr4_0_C0_DDR4_BG),
        .c0_ddr4_ck_c(ddr4_0_C0_DDR4_CK_C),
        .c0_ddr4_ck_t(ddr4_0_C0_DDR4_CK_T),
        .c0_ddr4_cke(ddr4_0_C0_DDR4_CKE),
        .c0_ddr4_cs_n(ddr4_0_C0_DDR4_CS_N),
        .c0_ddr4_dm_n(c0_ddr4_dm_n[3:0]),
        .c0_ddr4_dq(c0_ddr4_dq[31:0]),
        .c0_ddr4_dqs_c(c0_ddr4_dqs_c[3:0]),
        .c0_ddr4_dqs_t(c0_ddr4_dqs_t[3:0]),
        .c0_ddr4_odt(ddr4_0_C0_DDR4_ODT),
        .c0_ddr4_reset_n(ddr4_0_C0_DDR4_RESET_N),
        .clk_1x_out(clk_wiz_0_clk_1x_out),
        .ddr4_araddr(S00_AXI_0_1_ARADDR),
        .ddr4_arburst(S00_AXI_0_1_ARBURST),
        .ddr4_arcache(S00_AXI_0_1_ARCACHE),
        .ddr4_aresetn(util_vector_logic_0_Res),
        .ddr4_arid(S00_AXI_0_1_ARID),
        .ddr4_arlen(S00_AXI_0_1_ARLEN),
        .ddr4_arlock(S00_AXI_0_1_ARLOCK),
        .ddr4_arprot(S00_AXI_0_1_ARPROT),
        .ddr4_arqos(S00_AXI_0_1_ARQOS),
        .ddr4_arready(S00_AXI_0_1_ARREADY),
        .ddr4_arregion(S00_AXI_0_1_ARREGION),
        .ddr4_arsize(S00_AXI_0_1_ARSIZE),
        .ddr4_arvalid(S00_AXI_0_1_ARVALID),
        .ddr4_awaddr(S00_AXI_0_1_AWADDR),
        .ddr4_awburst(S00_AXI_0_1_AWBURST),
        .ddr4_awcache(S00_AXI_0_1_AWCACHE),
        .ddr4_awid(S00_AXI_0_1_AWID),
        .ddr4_awlen(S00_AXI_0_1_AWLEN),
        .ddr4_awlock(S00_AXI_0_1_AWLOCK),
        .ddr4_awprot(S00_AXI_0_1_AWPROT),
        .ddr4_awqos(S00_AXI_0_1_AWQOS),
        .ddr4_awready(S00_AXI_0_1_AWREADY),
        .ddr4_awregion(S00_AXI_0_1_AWREGION),
        .ddr4_awsize(S00_AXI_0_1_AWSIZE),
        .ddr4_awvalid(S00_AXI_0_1_AWVALID),
        .ddr4_bid(S00_AXI_0_1_BID),
        .ddr4_bready(S00_AXI_0_1_BREADY),
        .ddr4_bresp(S00_AXI_0_1_BRESP),
        .ddr4_bvalid(S00_AXI_0_1_BVALID),
        .ddr4_clk(ddr4_0_c0_ddr4_ui_clk),
        .ddr4_rdata(S00_AXI_0_1_RDATA),
        .ddr4_rid(S00_AXI_0_1_RID),
        .ddr4_rlast(S00_AXI_0_1_RLAST),
        .ddr4_rready(S00_AXI_0_1_RREADY),
        .ddr4_rresp(S00_AXI_0_1_RRESP),
        .ddr4_rvalid(S00_AXI_0_1_RVALID),
        .ddr4_wdata(S00_AXI_0_1_WDATA),
        .ddr4_wlast(S00_AXI_0_1_WLAST),
        .ddr4_wready(S00_AXI_0_1_WREADY),
        .ddr4_wstrb(S00_AXI_0_1_WSTRB),
        .ddr4_wvalid(S00_AXI_0_1_WVALID),
        .init_calib_complete(ddr4_0_c0_init_calib_complete),
        .nvme0_axi_araddr(S01_AXI_0_1_ARADDR),
        .nvme0_axi_arburst(S01_AXI_0_1_ARBURST),
        .nvme0_axi_arcache(S01_AXI_0_1_ARCACHE),
        .nvme0_axi_arid(S01_AXI_0_1_ARID),
        .nvme0_axi_arlen(S01_AXI_0_1_ARLEN),
        .nvme0_axi_arlock(S01_AXI_0_1_ARLOCK),
        .nvme0_axi_arprot(S01_AXI_0_1_ARPROT),
        .nvme0_axi_arqos(S01_AXI_0_1_ARQOS),
        .nvme0_axi_arready(S01_AXI_0_1_ARREADY),
        .nvme0_axi_arregion(S01_AXI_0_1_ARREGION),
        .nvme0_axi_arsize(S01_AXI_0_1_ARSIZE),
        .nvme0_axi_arvalid(S01_AXI_0_1_ARVALID),
        .nvme0_axi_awaddr(S01_AXI_0_1_AWADDR),
        .nvme0_axi_awburst(S01_AXI_0_1_AWBURST),
        .nvme0_axi_awcache(S01_AXI_0_1_AWCACHE),
        .nvme0_axi_awid(S01_AXI_0_1_AWID),
        .nvme0_axi_awlen(S01_AXI_0_1_AWLEN),
        .nvme0_axi_awlock(S01_AXI_0_1_AWLOCK),
        .nvme0_axi_awprot(S01_AXI_0_1_AWPROT),
        .nvme0_axi_awqos(S01_AXI_0_1_AWQOS),
        .nvme0_axi_awready(S01_AXI_0_1_AWREADY),
        .nvme0_axi_awregion(S01_AXI_0_1_AWREGION),
        .nvme0_axi_awsize(S01_AXI_0_1_AWSIZE),
        .nvme0_axi_awvalid(S01_AXI_0_1_AWVALID),
        .nvme0_axi_bid(S01_AXI_0_1_BID),
        .nvme0_axi_bready(S01_AXI_0_1_BREADY),
        .nvme0_axi_bresp(S01_AXI_0_1_BRESP),
        .nvme0_axi_bvalid(S01_AXI_0_1_BVALID),
        .nvme0_axi_rdata(S01_AXI_0_1_RDATA),
        .nvme0_axi_rid(S01_AXI_0_1_RID),
        .nvme0_axi_rlast(S01_AXI_0_1_RLAST),
        .nvme0_axi_rready(S01_AXI_0_1_RREADY),
        .nvme0_axi_rresp(S01_AXI_0_1_RRESP),
        .nvme0_axi_rvalid(S01_AXI_0_1_RVALID),
        .nvme0_axi_wdata(S01_AXI_0_1_WDATA),
        .nvme0_axi_wlast(S01_AXI_0_1_WLAST),
        .nvme0_axi_wready(S01_AXI_0_1_WREADY),
        .nvme0_axi_wstrb(S01_AXI_0_1_WSTRB),
        .nvme0_axi_wvalid(S01_AXI_0_1_WVALID),
        .sys_rst_0(reset_0_1),
        .ten_gb_axi_araddr(S_AXI_0_1_ARADDR),
        .ten_gb_axi_arburst(S_AXI_0_1_ARBURST),
        .ten_gb_axi_arcache(S_AXI_0_1_ARCACHE),
        .ten_gb_axi_arid(S_AXI_0_1_ARID),
        .ten_gb_axi_arlen(S_AXI_0_1_ARLEN),
        .ten_gb_axi_arlock(S_AXI_0_1_ARLOCK),
        .ten_gb_axi_arprot(S_AXI_0_1_ARPROT),
        .ten_gb_axi_arqos(S_AXI_0_1_ARQOS),
        .ten_gb_axi_arready(S_AXI_0_1_ARREADY),
        .ten_gb_axi_arregion(S_AXI_0_1_ARREGION),
        .ten_gb_axi_arsize(S_AXI_0_1_ARSIZE),
        .ten_gb_axi_arvalid(S_AXI_0_1_ARVALID),
        .ten_gb_axi_awaddr(S_AXI_0_1_AWADDR),
        .ten_gb_axi_awburst(S_AXI_0_1_AWBURST),
        .ten_gb_axi_awcache(S_AXI_0_1_AWCACHE),
        .ten_gb_axi_awid(S_AXI_0_1_AWID),
        .ten_gb_axi_awlen(S_AXI_0_1_AWLEN),
        .ten_gb_axi_awlock(S_AXI_0_1_AWLOCK),
        .ten_gb_axi_awprot(S_AXI_0_1_AWPROT),
        .ten_gb_axi_awqos(S_AXI_0_1_AWQOS),
        .ten_gb_axi_awready(S_AXI_0_1_AWREADY),
        .ten_gb_axi_awregion(S_AXI_0_1_AWREGION),
        .ten_gb_axi_awsize(S_AXI_0_1_AWSIZE),
        .ten_gb_axi_awvalid(S_AXI_0_1_AWVALID),
        .ten_gb_axi_bid(S_AXI_0_1_BID),
        .ten_gb_axi_bready(S_AXI_0_1_BREADY),
        .ten_gb_axi_bresp(S_AXI_0_1_BRESP),
        .ten_gb_axi_bvalid(S_AXI_0_1_BVALID),
        .ten_gb_axi_rdata(S_AXI_0_1_RDATA),
        .ten_gb_axi_rid(S_AXI_0_1_RID),
        .ten_gb_axi_rlast(S_AXI_0_1_RLAST),
        .ten_gb_axi_rready(S_AXI_0_1_RREADY),
        .ten_gb_axi_rresp(S_AXI_0_1_RRESP),
        .ten_gb_axi_rvalid(S_AXI_0_1_RVALID),
        .ten_gb_axi_wdata(S_AXI_0_1_WDATA),
        .ten_gb_axi_wlast(S_AXI_0_1_WLAST),
        .ten_gb_axi_wready(S_AXI_0_1_WREADY),
        .ten_gb_axi_wstrb(S_AXI_0_1_WSTRB),
        .ten_gb_axi_wvalid(S_AXI_0_1_WVALID));
  dma_subsystem_imp_PB73MJ dma_subsystem
       (.BRAM_PORTA_0_addr(dma_subsystem_BRAM_PORTA_0_ADDR),
        .BRAM_PORTA_0_clk(dma_subsystem_BRAM_PORTA_0_CLK),
        .BRAM_PORTA_0_din(dma_subsystem_BRAM_PORTA_0_DIN),
        .BRAM_PORTA_0_dout(dma_subsystem_BRAM_PORTA_0_DOUT),
        .BRAM_PORTA_0_en(dma_subsystem_BRAM_PORTA_0_EN),
        .BRAM_PORTA_0_rst(dma_subsystem_BRAM_PORTA_0_RST),
        .BRAM_PORTA_0_we(dma_subsystem_BRAM_PORTA_0_WE),
        .M00_AXI_araddr(axi_smc_M00_AXI_ARADDR),
        .M00_AXI_arburst(axi_smc_M00_AXI_ARBURST),
        .M00_AXI_arlen(axi_smc_M00_AXI_ARLEN),
        .M00_AXI_arlock(axi_smc_M00_AXI_ARLOCK),
        .M00_AXI_arqos(axi_smc_M00_AXI_ARQOS),
        .M00_AXI_arready(axi_smc_M00_AXI_ARREADY),
        .M00_AXI_arsize(axi_smc_M00_AXI_ARSIZE),
        .M00_AXI_arvalid(axi_smc_M00_AXI_ARVALID),
        .M00_AXI_awaddr(axi_smc_M00_AXI_AWADDR),
        .M00_AXI_awburst(axi_smc_M00_AXI_AWBURST),
        .M00_AXI_awlen(axi_smc_M00_AXI_AWLEN),
        .M00_AXI_awlock(axi_smc_M00_AXI_AWLOCK),
        .M00_AXI_awqos(axi_smc_M00_AXI_AWQOS),
        .M00_AXI_awready(axi_smc_M00_AXI_AWREADY),
        .M00_AXI_awsize(axi_smc_M00_AXI_AWSIZE),
        .M00_AXI_awvalid(axi_smc_M00_AXI_AWVALID),
        .M00_AXI_bready(axi_smc_M00_AXI_BREADY),
        .M00_AXI_bresp(axi_smc_M00_AXI_BRESP),
        .M00_AXI_bvalid(axi_smc_M00_AXI_BVALID),
        .M00_AXI_rdata(axi_smc_M00_AXI_RDATA),
        .M00_AXI_rlast(axi_smc_M00_AXI_RLAST),
        .M00_AXI_rready(axi_smc_M00_AXI_RREADY),
        .M00_AXI_rresp(axi_smc_M00_AXI_RRESP),
        .M00_AXI_rvalid(axi_smc_M00_AXI_RVALID),
        .M00_AXI_wdata(axi_smc_M00_AXI_WDATA),
        .M00_AXI_wlast(axi_smc_M00_AXI_WLAST),
        .M00_AXI_wready(axi_smc_M00_AXI_WREADY),
        .M00_AXI_wstrb(axi_smc_M00_AXI_WSTRB),
        .M00_AXI_wvalid(axi_smc_M00_AXI_WVALID),
        .M_AXIS_MM2S_tdata(axi_dma_0_M_AXIS_MM2S_TDATA),
        .M_AXIS_MM2S_tkeep(axi_dma_0_M_AXIS_MM2S_TKEEP),
        .M_AXIS_MM2S_tlast(axi_dma_0_M_AXIS_MM2S_TLAST),
        .M_AXIS_MM2S_tready(axi_dma_0_M_AXIS_MM2S_TREADY),
        .M_AXIS_MM2S_tvalid(axi_dma_0_M_AXIS_MM2S_TVALID),
        .S00_AXI_araddr(zynq_ultra_ps_M_AXI_HPM1_FPD_ARADDR),
        .S00_AXI_arburst(zynq_ultra_ps_M_AXI_HPM1_FPD_ARBURST),
        .S00_AXI_arcache(zynq_ultra_ps_M_AXI_HPM1_FPD_ARCACHE),
        .S00_AXI_arid(zynq_ultra_ps_M_AXI_HPM1_FPD_ARID),
        .S00_AXI_arlen(zynq_ultra_ps_M_AXI_HPM1_FPD_ARLEN),
        .S00_AXI_arlock(zynq_ultra_ps_M_AXI_HPM1_FPD_ARLOCK),
        .S00_AXI_arprot(zynq_ultra_ps_M_AXI_HPM1_FPD_ARPROT),
        .S00_AXI_arqos(zynq_ultra_ps_M_AXI_HPM1_FPD_ARQOS),
        .S00_AXI_arready(zynq_ultra_ps_M_AXI_HPM1_FPD_ARREADY),
        .S00_AXI_arsize(zynq_ultra_ps_M_AXI_HPM1_FPD_ARSIZE),
        .S00_AXI_aruser(zynq_ultra_ps_M_AXI_HPM1_FPD_ARUSER),
        .S00_AXI_arvalid(zynq_ultra_ps_M_AXI_HPM1_FPD_ARVALID),
        .S00_AXI_awaddr(zynq_ultra_ps_M_AXI_HPM1_FPD_AWADDR),
        .S00_AXI_awburst(zynq_ultra_ps_M_AXI_HPM1_FPD_AWBURST),
        .S00_AXI_awcache(zynq_ultra_ps_M_AXI_HPM1_FPD_AWCACHE),
        .S00_AXI_awid(zynq_ultra_ps_M_AXI_HPM1_FPD_AWID),
        .S00_AXI_awlen(zynq_ultra_ps_M_AXI_HPM1_FPD_AWLEN),
        .S00_AXI_awlock(zynq_ultra_ps_M_AXI_HPM1_FPD_AWLOCK),
        .S00_AXI_awprot(zynq_ultra_ps_M_AXI_HPM1_FPD_AWPROT),
        .S00_AXI_awqos(zynq_ultra_ps_M_AXI_HPM1_FPD_AWQOS),
        .S00_AXI_awready(zynq_ultra_ps_M_AXI_HPM1_FPD_AWREADY),
        .S00_AXI_awsize(zynq_ultra_ps_M_AXI_HPM1_FPD_AWSIZE),
        .S00_AXI_awuser(zynq_ultra_ps_M_AXI_HPM1_FPD_AWUSER),
        .S00_AXI_awvalid(zynq_ultra_ps_M_AXI_HPM1_FPD_AWVALID),
        .S00_AXI_bid(zynq_ultra_ps_M_AXI_HPM1_FPD_BID),
        .S00_AXI_bready(zynq_ultra_ps_M_AXI_HPM1_FPD_BREADY),
        .S00_AXI_bresp(zynq_ultra_ps_M_AXI_HPM1_FPD_BRESP),
        .S00_AXI_bvalid(zynq_ultra_ps_M_AXI_HPM1_FPD_BVALID),
        .S00_AXI_rdata(zynq_ultra_ps_M_AXI_HPM1_FPD_RDATA),
        .S00_AXI_rid(zynq_ultra_ps_M_AXI_HPM1_FPD_RID),
        .S00_AXI_rlast(zynq_ultra_ps_M_AXI_HPM1_FPD_RLAST),
        .S00_AXI_rready(zynq_ultra_ps_M_AXI_HPM1_FPD_RREADY),
        .S00_AXI_rresp(zynq_ultra_ps_M_AXI_HPM1_FPD_RRESP),
        .S00_AXI_rvalid(zynq_ultra_ps_M_AXI_HPM1_FPD_RVALID),
        .S00_AXI_wdata(zynq_ultra_ps_M_AXI_HPM1_FPD_WDATA),
        .S00_AXI_wlast(zynq_ultra_ps_M_AXI_HPM1_FPD_WLAST),
        .S00_AXI_wready(zynq_ultra_ps_M_AXI_HPM1_FPD_WREADY),
        .S00_AXI_wstrb(zynq_ultra_ps_M_AXI_HPM1_FPD_WSTRB),
        .S00_AXI_wvalid(zynq_ultra_ps_M_AXI_HPM1_FPD_WVALID),
        .S_AXIS_S2MM_tdata(S_AXIS_S2MM_1_TDATA),
        .S_AXIS_S2MM_tkeep(S_AXIS_S2MM_1_TKEEP),
        .S_AXIS_S2MM_tlast(S_AXIS_S2MM_1_TLAST),
        .S_AXIS_S2MM_tready(S_AXIS_S2MM_1_TREADY),
        .S_AXIS_S2MM_tvalid(S_AXIS_S2MM_1_TVALID),
        .aresetn(proc_sys_reset_1_interconnect_aresetn),
        .aresetn1(proc_sys_reset_1_peripheral_aresetn),
        .clk_245M(clk_wiz_1_clk_245M),
        .dout(intr_comb_dout),
        .dout1(axcache_coherent_dout),
        .dout2(xlconstant_1_dout),
        .mm2s_reset_n(axi_dma_0_mm2s_prmry_reset_out_n),
        .nvme0_irq(In3_0_1),
        .s2mm_reset_n(axi_dma_0_s2mm_prmry_reset_out_n));
  rf_subsystem_imp_16V1NTK rf_subsystem
       (.S_AXI1_araddr(axi_interconnect_0_M00_AXI_ARADDR),
        .S_AXI1_arprot(axi_interconnect_0_M00_AXI_ARPROT),
        .S_AXI1_arready(axi_interconnect_0_M00_AXI_ARREADY),
        .S_AXI1_arvalid(axi_interconnect_0_M00_AXI_ARVALID),
        .S_AXI1_awaddr(axi_interconnect_0_M00_AXI_AWADDR),
        .S_AXI1_awprot(axi_interconnect_0_M00_AXI_AWPROT),
        .S_AXI1_awready(axi_interconnect_0_M00_AXI_AWREADY),
        .S_AXI1_awvalid(axi_interconnect_0_M00_AXI_AWVALID),
        .S_AXI1_bready(axi_interconnect_0_M00_AXI_BREADY),
        .S_AXI1_bresp(axi_interconnect_0_M00_AXI_BRESP),
        .S_AXI1_bvalid(axi_interconnect_0_M00_AXI_BVALID),
        .S_AXI1_rdata(axi_interconnect_0_M00_AXI_RDATA),
        .S_AXI1_rready(axi_interconnect_0_M00_AXI_RREADY),
        .S_AXI1_rresp(axi_interconnect_0_M00_AXI_RRESP),
        .S_AXI1_rvalid(axi_interconnect_0_M00_AXI_RVALID),
        .S_AXI1_wdata(axi_interconnect_0_M00_AXI_WDATA),
        .S_AXI1_wready(axi_interconnect_0_M00_AXI_WREADY),
        .S_AXI1_wstrb(axi_interconnect_0_M00_AXI_WSTRB),
        .S_AXI1_wvalid(axi_interconnect_0_M00_AXI_WVALID),
        .S_AXI2_araddr(axi_interconnect_0_M02_AXI_ARADDR),
        .S_AXI2_arprot(axi_interconnect_0_M02_AXI_ARPROT),
        .S_AXI2_arready(axi_interconnect_0_M02_AXI_ARREADY),
        .S_AXI2_arvalid(axi_interconnect_0_M02_AXI_ARVALID),
        .S_AXI2_awaddr(axi_interconnect_0_M02_AXI_AWADDR),
        .S_AXI2_awprot(axi_interconnect_0_M02_AXI_AWPROT),
        .S_AXI2_awready(axi_interconnect_0_M02_AXI_AWREADY),
        .S_AXI2_awvalid(axi_interconnect_0_M02_AXI_AWVALID),
        .S_AXI2_bready(axi_interconnect_0_M02_AXI_BREADY),
        .S_AXI2_bresp(axi_interconnect_0_M02_AXI_BRESP),
        .S_AXI2_bvalid(axi_interconnect_0_M02_AXI_BVALID),
        .S_AXI2_rdata(axi_interconnect_0_M02_AXI_RDATA),
        .S_AXI2_rready(axi_interconnect_0_M02_AXI_RREADY),
        .S_AXI2_rresp(axi_interconnect_0_M02_AXI_RRESP),
        .S_AXI2_rvalid(axi_interconnect_0_M02_AXI_RVALID),
        .S_AXI2_wdata(axi_interconnect_0_M02_AXI_WDATA),
        .S_AXI2_wready(axi_interconnect_0_M02_AXI_WREADY),
        .S_AXI2_wstrb(axi_interconnect_0_M02_AXI_WSTRB),
        .S_AXI2_wvalid(axi_interconnect_0_M02_AXI_WVALID),
        .S_AXI_araddr(axi_interconnect_0_M01_AXI_ARADDR),
        .S_AXI_arprot(axi_interconnect_0_M01_AXI_ARPROT),
        .S_AXI_arready(axi_interconnect_0_M01_AXI_ARREADY),
        .S_AXI_arvalid(axi_interconnect_0_M01_AXI_ARVALID),
        .S_AXI_awaddr(axi_interconnect_0_M01_AXI_AWADDR),
        .S_AXI_awprot(axi_interconnect_0_M01_AXI_AWPROT),
        .S_AXI_awready(axi_interconnect_0_M01_AXI_AWREADY),
        .S_AXI_awvalid(axi_interconnect_0_M01_AXI_AWVALID),
        .S_AXI_bready(axi_interconnect_0_M01_AXI_BREADY),
        .S_AXI_bresp(axi_interconnect_0_M01_AXI_BRESP),
        .S_AXI_bvalid(axi_interconnect_0_M01_AXI_BVALID),
        .S_AXI_rdata(axi_interconnect_0_M01_AXI_RDATA),
        .S_AXI_rready(axi_interconnect_0_M01_AXI_RREADY),
        .S_AXI_rresp(axi_interconnect_0_M01_AXI_RRESP),
        .S_AXI_rvalid(axi_interconnect_0_M01_AXI_RVALID),
        .S_AXI_wdata(axi_interconnect_0_M01_AXI_WDATA),
        .S_AXI_wready(axi_interconnect_0_M01_AXI_WREADY),
        .S_AXI_wstrb(axi_interconnect_0_M01_AXI_WSTRB),
        .S_AXI_wvalid(axi_interconnect_0_M01_AXI_WVALID),
        .aresetn(proc_sys_reset_0_peripheral_reset),
        .cfr_axis_tdata(s_axis_din_0_1_TDATA),
        .cfr_axis_tlast(s_axis_din_0_1_TLAST),
        .cfr_axis_tready(s_axis_din_0_1_TREADY),
        .cfr_axis_tuser(s_axis_din_0_1_TUSER),
        .cfr_axis_tvalid(s_axis_din_0_1_TVALID),
        .clk_1x_out(clk_wiz_0_clk_1x_out),
        .clk_245M(clk_wiz_1_clk_245M),
        .clk_491M(clk_wiz_1_clk_491M),
        .cpll_refclk_0(cpll_refclk_0_1),
        .fb_ctrl(orx_conver_top_0_fb_ctrl),
        .fre_modfy_flag(fre_modfy_flag_0_1),
        .gt_powergood(jesd204_phy_0_gt_powergood),
        .jesd_rx_err(rx_conver_top_jesd_rx_err),
        .led_test_0(s_axi_lite_0_led_test),
        .orx_0_flag(orx_0_flag_0_1),
        .orx_1_ctrl(orx_conver_top_0_orx_1_ctrl),
        .orx_1_enable(orx_conver_top_0_orx_1_enable),
        .orx_1_select(orx_conver_top_0_orx_1_select),
        .orx_3_enable(orx_conver_top_0_orx_3_enable),
        .orx_3_select(orx_conver_top_0_orx_3_select),
        .orx_axis_tdata(orx_conver_top_0_axis_srx_TDATA),
        .orx_axis_tready(orx_conver_top_0_axis_srx_TREADY),
        .orx_axis_tuser(orx_conver_top_0_axis_srx_TUSER),
        .orx_axis_tvalid(orx_conver_top_0_axis_srx_TVALID),
        .pwr_orx_data(orx_conver_top_0_pwr_orx_data),
        .pwr_sts_flag(orx_conver_top_0_pwr_sts_flag),
        .pwr_sts_infor(orx_conver_top_0_pwr_sts_infor),
        .pwr_tx_data(tx_conver_top_0_pwr_tx_data),
        .qpll0_refclk_0(qpll0_refclk_0_1),
        .qpll1_refclk_0(qpll1_refclk_0_1),
        .rd_data(rd_data_0_1),
        .rd_vld(rd_vld_0_1),
        .rst_sync(rst_sync_0_1),
        .rx_core_clk(rx_core_clk_0_1),
        .rx_meter_point(rx_meter_point_0_1),
        .rx_power_trigger(rx_power_trigger_0_1),
        .rx_sum_square(rx_conver_top_rx_sum_square),
        .rx_sum_square_vld(rx_conver_top_rx_sum_square_vld),
        .rx_sync(jesd204_rx_rx_sync),
        .rx_tx_enable(rx_tx_enable_0_1),
        .rxn_in_0(rxn_in_0_1),
        .rxoutclk(jesd204_phy_0_rxoutclk),
        .rxp_in_0(rxp_in_0_1),
        .s_axi_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .srx_cfg_user(s_axi_lite_0_srx_cfg_user),
        .srx_cfg_vld(s_axi_lite_0_srx_cfg_vld),
        .sysref(tx_sysref_0_1),
        .tx_core_clk(tx_core_clk_0_1),
        .tx_data(rx_conver_top_tx_data),
        .tx_orx_map(tx_orx_map_0_1),
        .tx_sync_0(tx_sync_0_1),
        .tx_valid(rx_conver_top_tx_valid),
        .txn_out_0(jesd204_phy_0_txn_out),
        .txoutclk(jesd204_phy_0_txoutclk),
        .txp_out_0(jesd204_phy_0_txp_out),
        .wr_rd_data(s_axi_lite_0_wr_rd_data),
        .wr_rd_vld(s_axi_lite_0_wr_rd_vld));
  dpd_jesd_zynq_ultra_ps_e_0_1 zynq_ultra_ps
       (.emio_gpio_i(emio_gpio_i_0_1),
        .emio_gpio_o(zynq_ultra_ps_emio_gpio_o),
        .emio_gpio_t(zynq_ultra_ps_emio_gpio_t),
        .maxigp0_araddr(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARADDR),
        .maxigp0_arburst(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARBURST),
        .maxigp0_arcache(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARCACHE),
        .maxigp0_arid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARID),
        .maxigp0_arlen(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARLEN),
        .maxigp0_arlock(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARLOCK),
        .maxigp0_arprot(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARPROT),
        .maxigp0_arqos(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARQOS),
        .maxigp0_arready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARREADY),
        .maxigp0_arsize(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARSIZE),
        .maxigp0_arvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARVALID),
        .maxigp0_awaddr(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWADDR),
        .maxigp0_awburst(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWBURST),
        .maxigp0_awcache(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWCACHE),
        .maxigp0_awid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWID),
        .maxigp0_awlen(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWLEN),
        .maxigp0_awlock(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWLOCK),
        .maxigp0_awprot(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWPROT),
        .maxigp0_awqos(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWQOS),
        .maxigp0_awready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWREADY),
        .maxigp0_awsize(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWSIZE),
        .maxigp0_awvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWVALID),
        .maxigp0_bid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BID),
        .maxigp0_bready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BREADY),
        .maxigp0_bresp(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BRESP),
        .maxigp0_bvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BVALID),
        .maxigp0_rdata(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RDATA),
        .maxigp0_rid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RID),
        .maxigp0_rlast(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RLAST),
        .maxigp0_rready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RREADY),
        .maxigp0_rresp(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RRESP),
        .maxigp0_rvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RVALID),
        .maxigp0_wdata(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WDATA),
        .maxigp0_wlast(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WLAST),
        .maxigp0_wready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WREADY),
        .maxigp0_wstrb(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WSTRB),
        .maxigp0_wvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WVALID),
        .maxigp1_araddr(zynq_ultra_ps_M_AXI_HPM1_FPD_ARADDR),
        .maxigp1_arburst(zynq_ultra_ps_M_AXI_HPM1_FPD_ARBURST),
        .maxigp1_arcache(zynq_ultra_ps_M_AXI_HPM1_FPD_ARCACHE),
        .maxigp1_arid(zynq_ultra_ps_M_AXI_HPM1_FPD_ARID),
        .maxigp1_arlen(zynq_ultra_ps_M_AXI_HPM1_FPD_ARLEN),
        .maxigp1_arlock(zynq_ultra_ps_M_AXI_HPM1_FPD_ARLOCK),
        .maxigp1_arprot(zynq_ultra_ps_M_AXI_HPM1_FPD_ARPROT),
        .maxigp1_arqos(zynq_ultra_ps_M_AXI_HPM1_FPD_ARQOS),
        .maxigp1_arready(zynq_ultra_ps_M_AXI_HPM1_FPD_ARREADY),
        .maxigp1_arsize(zynq_ultra_ps_M_AXI_HPM1_FPD_ARSIZE),
        .maxigp1_aruser(zynq_ultra_ps_M_AXI_HPM1_FPD_ARUSER),
        .maxigp1_arvalid(zynq_ultra_ps_M_AXI_HPM1_FPD_ARVALID),
        .maxigp1_awaddr(zynq_ultra_ps_M_AXI_HPM1_FPD_AWADDR),
        .maxigp1_awburst(zynq_ultra_ps_M_AXI_HPM1_FPD_AWBURST),
        .maxigp1_awcache(zynq_ultra_ps_M_AXI_HPM1_FPD_AWCACHE),
        .maxigp1_awid(zynq_ultra_ps_M_AXI_HPM1_FPD_AWID),
        .maxigp1_awlen(zynq_ultra_ps_M_AXI_HPM1_FPD_AWLEN),
        .maxigp1_awlock(zynq_ultra_ps_M_AXI_HPM1_FPD_AWLOCK),
        .maxigp1_awprot(zynq_ultra_ps_M_AXI_HPM1_FPD_AWPROT),
        .maxigp1_awqos(zynq_ultra_ps_M_AXI_HPM1_FPD_AWQOS),
        .maxigp1_awready(zynq_ultra_ps_M_AXI_HPM1_FPD_AWREADY),
        .maxigp1_awsize(zynq_ultra_ps_M_AXI_HPM1_FPD_AWSIZE),
        .maxigp1_awuser(zynq_ultra_ps_M_AXI_HPM1_FPD_AWUSER),
        .maxigp1_awvalid(zynq_ultra_ps_M_AXI_HPM1_FPD_AWVALID),
        .maxigp1_bid(zynq_ultra_ps_M_AXI_HPM1_FPD_BID),
        .maxigp1_bready(zynq_ultra_ps_M_AXI_HPM1_FPD_BREADY),
        .maxigp1_bresp(zynq_ultra_ps_M_AXI_HPM1_FPD_BRESP),
        .maxigp1_bvalid(zynq_ultra_ps_M_AXI_HPM1_FPD_BVALID),
        .maxigp1_rdata(zynq_ultra_ps_M_AXI_HPM1_FPD_RDATA),
        .maxigp1_rid(zynq_ultra_ps_M_AXI_HPM1_FPD_RID),
        .maxigp1_rlast(zynq_ultra_ps_M_AXI_HPM1_FPD_RLAST),
        .maxigp1_rready(zynq_ultra_ps_M_AXI_HPM1_FPD_RREADY),
        .maxigp1_rresp(zynq_ultra_ps_M_AXI_HPM1_FPD_RRESP),
        .maxigp1_rvalid(zynq_ultra_ps_M_AXI_HPM1_FPD_RVALID),
        .maxigp1_wdata(zynq_ultra_ps_M_AXI_HPM1_FPD_WDATA),
        .maxigp1_wlast(zynq_ultra_ps_M_AXI_HPM1_FPD_WLAST),
        .maxigp1_wready(zynq_ultra_ps_M_AXI_HPM1_FPD_WREADY),
        .maxigp1_wstrb(zynq_ultra_ps_M_AXI_HPM1_FPD_WSTRB),
        .maxigp1_wvalid(zynq_ultra_ps_M_AXI_HPM1_FPD_WVALID),
        .maxihpm0_fpd_aclk(clk_wiz_0_clk_1x_out),
        .maxihpm1_fpd_aclk(clk_wiz_1_clk_245M),
        .pl_clk0(zynq_ultra_ps_e_0_pl_clk0),
        .pl_ps_irq0(intr_comb_dout),
        .pl_resetn0(zynq_ultra_ps_e_0_pl_resetn0),
        .saxigp0_araddr(axi_smc_M00_AXI_ARADDR),
        .saxigp0_arburst(axi_smc_M00_AXI_ARBURST),
        .saxigp0_arcache(axcache_coherent_dout),
        .saxigp0_arid({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .saxigp0_arlen(axi_smc_M00_AXI_ARLEN),
        .saxigp0_arlock(axi_smc_M00_AXI_ARLOCK),
        .saxigp0_arprot(xlconstant_1_dout),
        .saxigp0_arqos(axi_smc_M00_AXI_ARQOS),
        .saxigp0_arready(axi_smc_M00_AXI_ARREADY),
        .saxigp0_arsize(axi_smc_M00_AXI_ARSIZE),
        .saxigp0_aruser(1'b0),
        .saxigp0_arvalid(axi_smc_M00_AXI_ARVALID),
        .saxigp0_awaddr(axi_smc_M00_AXI_AWADDR),
        .saxigp0_awburst(axi_smc_M00_AXI_AWBURST),
        .saxigp0_awcache(axcache_coherent_dout),
        .saxigp0_awid({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .saxigp0_awlen(axi_smc_M00_AXI_AWLEN),
        .saxigp0_awlock(axi_smc_M00_AXI_AWLOCK),
        .saxigp0_awprot(xlconstant_1_dout),
        .saxigp0_awqos(axi_smc_M00_AXI_AWQOS),
        .saxigp0_awready(axi_smc_M00_AXI_AWREADY),
        .saxigp0_awsize(axi_smc_M00_AXI_AWSIZE),
        .saxigp0_awuser(1'b0),
        .saxigp0_awvalid(axi_smc_M00_AXI_AWVALID),
        .saxigp0_bready(axi_smc_M00_AXI_BREADY),
        .saxigp0_bresp(axi_smc_M00_AXI_BRESP),
        .saxigp0_bvalid(axi_smc_M00_AXI_BVALID),
        .saxigp0_rdata(axi_smc_M00_AXI_RDATA),
        .saxigp0_rlast(axi_smc_M00_AXI_RLAST),
        .saxigp0_rready(axi_smc_M00_AXI_RREADY),
        .saxigp0_rresp(axi_smc_M00_AXI_RRESP),
        .saxigp0_rvalid(axi_smc_M00_AXI_RVALID),
        .saxigp0_wdata(axi_smc_M00_AXI_WDATA),
        .saxigp0_wlast(axi_smc_M00_AXI_WLAST),
        .saxigp0_wready(axi_smc_M00_AXI_WREADY),
        .saxigp0_wstrb(axi_smc_M00_AXI_WSTRB),
        .saxigp0_wvalid(axi_smc_M00_AXI_WVALID),
        .saxigp2_araddr(axi_s_1_ARADDR),
        .saxigp2_arburst(axi_s_1_ARBURST),
        .saxigp2_arcache(axi_s_1_ARCACHE),
        .saxigp2_arid(axi_s_1_ARID),
        .saxigp2_arlen(axi_s_1_ARLEN),
        .saxigp2_arlock(axi_s_1_ARLOCK),
        .saxigp2_arprot(axi_s_1_ARPROT),
        .saxigp2_arqos(axi_s_1_ARQOS),
        .saxigp2_arready(axi_s_1_ARREADY),
        .saxigp2_arsize(axi_s_1_ARSIZE),
        .saxigp2_aruser(axi_s_1_ARUSER),
        .saxigp2_arvalid(axi_s_1_ARVALID),
        .saxigp2_awaddr(axi_s_1_AWADDR),
        .saxigp2_awburst(axi_s_1_AWBURST),
        .saxigp2_awcache(axi_s_1_AWCACHE),
        .saxigp2_awid(axi_s_1_AWID),
        .saxigp2_awlen(axi_s_1_AWLEN),
        .saxigp2_awlock(axi_s_1_AWLOCK),
        .saxigp2_awprot(axi_s_1_AWPROT),
        .saxigp2_awqos(axi_s_1_AWQOS),
        .saxigp2_awready(axi_s_1_AWREADY),
        .saxigp2_awsize(axi_s_1_AWSIZE),
        .saxigp2_awuser(axi_s_1_AWUSER),
        .saxigp2_awvalid(axi_s_1_AWVALID),
        .saxigp2_bid(axi_s_1_BID),
        .saxigp2_bready(axi_s_1_BREADY),
        .saxigp2_bresp(axi_s_1_BRESP),
        .saxigp2_bvalid(axi_s_1_BVALID),
        .saxigp2_rdata(axi_s_1_RDATA),
        .saxigp2_rid(axi_s_1_RID),
        .saxigp2_rlast(axi_s_1_RLAST),
        .saxigp2_rready(axi_s_1_RREADY),
        .saxigp2_rresp(axi_s_1_RRESP),
        .saxigp2_rvalid(axi_s_1_RVALID),
        .saxigp2_wdata(axi_s_1_WDATA),
        .saxigp2_wlast(axi_s_1_WLAST),
        .saxigp2_wready(axi_s_1_WREADY),
        .saxigp2_wstrb(axi_s_1_WSTRB),
        .saxigp2_wvalid(axi_s_1_WVALID),
        .saxihp0_fpd_aclk(clk_wiz_1_clk_245M),
        .saxihpc0_fpd_aclk(clk_wiz_1_clk_245M));
endmodule

module dpd_jesd_axi_interconnect_0_0
   (ACLK,
    ARESETN,
    M00_ACLK,
    M00_ARESETN,
    M00_AXI_araddr,
    M00_AXI_arprot,
    M00_AXI_arready,
    M00_AXI_arvalid,
    M00_AXI_awaddr,
    M00_AXI_awprot,
    M00_AXI_awready,
    M00_AXI_awvalid,
    M00_AXI_bready,
    M00_AXI_bresp,
    M00_AXI_bvalid,
    M00_AXI_rdata,
    M00_AXI_rready,
    M00_AXI_rresp,
    M00_AXI_rvalid,
    M00_AXI_wdata,
    M00_AXI_wready,
    M00_AXI_wstrb,
    M00_AXI_wvalid,
    M01_ACLK,
    M01_ARESETN,
    M01_AXI_araddr,
    M01_AXI_arprot,
    M01_AXI_arready,
    M01_AXI_arvalid,
    M01_AXI_awaddr,
    M01_AXI_awprot,
    M01_AXI_awready,
    M01_AXI_awvalid,
    M01_AXI_bready,
    M01_AXI_bresp,
    M01_AXI_bvalid,
    M01_AXI_rdata,
    M01_AXI_rready,
    M01_AXI_rresp,
    M01_AXI_rvalid,
    M01_AXI_wdata,
    M01_AXI_wready,
    M01_AXI_wstrb,
    M01_AXI_wvalid,
    M02_ACLK,
    M02_ARESETN,
    M02_AXI_araddr,
    M02_AXI_arprot,
    M02_AXI_arready,
    M02_AXI_arvalid,
    M02_AXI_awaddr,
    M02_AXI_awprot,
    M02_AXI_awready,
    M02_AXI_awvalid,
    M02_AXI_bready,
    M02_AXI_bresp,
    M02_AXI_bvalid,
    M02_AXI_rdata,
    M02_AXI_rready,
    M02_AXI_rresp,
    M02_AXI_rvalid,
    M02_AXI_wdata,
    M02_AXI_wready,
    M02_AXI_wstrb,
    M02_AXI_wvalid,
    M03_ACLK,
    M03_ARESETN,
    M03_AXI_araddr,
    M03_AXI_arprot,
    M03_AXI_arready,
    M03_AXI_arvalid,
    M03_AXI_awaddr,
    M03_AXI_awprot,
    M03_AXI_awready,
    M03_AXI_awvalid,
    M03_AXI_bready,
    M03_AXI_bresp,
    M03_AXI_bvalid,
    M03_AXI_rdata,
    M03_AXI_rready,
    M03_AXI_rresp,
    M03_AXI_rvalid,
    M03_AXI_wdata,
    M03_AXI_wready,
    M03_AXI_wstrb,
    M03_AXI_wvalid,
    M04_ACLK,
    M04_ARESETN,
    M04_AXI_araddr,
    M04_AXI_arprot,
    M04_AXI_arready,
    M04_AXI_arvalid,
    M04_AXI_awaddr,
    M04_AXI_awprot,
    M04_AXI_awready,
    M04_AXI_awvalid,
    M04_AXI_bready,
    M04_AXI_bresp,
    M04_AXI_bvalid,
    M04_AXI_rdata,
    M04_AXI_rready,
    M04_AXI_rresp,
    M04_AXI_rvalid,
    M04_AXI_wdata,
    M04_AXI_wready,
    M04_AXI_wstrb,
    M04_AXI_wvalid,
    S00_ACLK,
    S00_ARESETN,
    S00_AXI_araddr,
    S00_AXI_arprot,
    S00_AXI_arready,
    S00_AXI_arvalid,
    S00_AXI_awaddr,
    S00_AXI_awprot,
    S00_AXI_awready,
    S00_AXI_awvalid,
    S00_AXI_bready,
    S00_AXI_bresp,
    S00_AXI_bvalid,
    S00_AXI_rdata,
    S00_AXI_rready,
    S00_AXI_rresp,
    S00_AXI_rvalid,
    S00_AXI_wdata,
    S00_AXI_wready,
    S00_AXI_wstrb,
    S00_AXI_wvalid);
  input ACLK;
  input ARESETN;
  input M00_ACLK;
  input M00_ARESETN;
  output [39:0]M00_AXI_araddr;
  output [2:0]M00_AXI_arprot;
  input M00_AXI_arready;
  output M00_AXI_arvalid;
  output [39:0]M00_AXI_awaddr;
  output [2:0]M00_AXI_awprot;
  input M00_AXI_awready;
  output M00_AXI_awvalid;
  output M00_AXI_bready;
  input [1:0]M00_AXI_bresp;
  input M00_AXI_bvalid;
  input [31:0]M00_AXI_rdata;
  output M00_AXI_rready;
  input [1:0]M00_AXI_rresp;
  input M00_AXI_rvalid;
  output [31:0]M00_AXI_wdata;
  input M00_AXI_wready;
  output [3:0]M00_AXI_wstrb;
  output M00_AXI_wvalid;
  input M01_ACLK;
  input M01_ARESETN;
  output [39:0]M01_AXI_araddr;
  output [2:0]M01_AXI_arprot;
  input M01_AXI_arready;
  output M01_AXI_arvalid;
  output [39:0]M01_AXI_awaddr;
  output [2:0]M01_AXI_awprot;
  input M01_AXI_awready;
  output M01_AXI_awvalid;
  output M01_AXI_bready;
  input [1:0]M01_AXI_bresp;
  input M01_AXI_bvalid;
  input [31:0]M01_AXI_rdata;
  output M01_AXI_rready;
  input [1:0]M01_AXI_rresp;
  input M01_AXI_rvalid;
  output [31:0]M01_AXI_wdata;
  input M01_AXI_wready;
  output [3:0]M01_AXI_wstrb;
  output M01_AXI_wvalid;
  input M02_ACLK;
  input M02_ARESETN;
  output [39:0]M02_AXI_araddr;
  output [2:0]M02_AXI_arprot;
  input M02_AXI_arready;
  output M02_AXI_arvalid;
  output [39:0]M02_AXI_awaddr;
  output [2:0]M02_AXI_awprot;
  input M02_AXI_awready;
  output M02_AXI_awvalid;
  output M02_AXI_bready;
  input [1:0]M02_AXI_bresp;
  input M02_AXI_bvalid;
  input [31:0]M02_AXI_rdata;
  output M02_AXI_rready;
  input [1:0]M02_AXI_rresp;
  input M02_AXI_rvalid;
  output [31:0]M02_AXI_wdata;
  input M02_AXI_wready;
  output [3:0]M02_AXI_wstrb;
  output M02_AXI_wvalid;
  input M03_ACLK;
  input M03_ARESETN;
  output [31:0]M03_AXI_araddr;
  output [2:0]M03_AXI_arprot;
  input M03_AXI_arready;
  output M03_AXI_arvalid;
  output [31:0]M03_AXI_awaddr;
  output [2:0]M03_AXI_awprot;
  input M03_AXI_awready;
  output M03_AXI_awvalid;
  output M03_AXI_bready;
  input [1:0]M03_AXI_bresp;
  input M03_AXI_bvalid;
  input [31:0]M03_AXI_rdata;
  output M03_AXI_rready;
  input [1:0]M03_AXI_rresp;
  input M03_AXI_rvalid;
  output [31:0]M03_AXI_wdata;
  input M03_AXI_wready;
  output [3:0]M03_AXI_wstrb;
  output M03_AXI_wvalid;
  input M04_ACLK;
  input M04_ARESETN;
  output [39:0]M04_AXI_araddr;
  output [2:0]M04_AXI_arprot;
  input M04_AXI_arready;
  output M04_AXI_arvalid;
  output [39:0]M04_AXI_awaddr;
  output [2:0]M04_AXI_awprot;
  input M04_AXI_awready;
  output M04_AXI_awvalid;
  output M04_AXI_bready;
  input [1:0]M04_AXI_bresp;
  input M04_AXI_bvalid;
  input [31:0]M04_AXI_rdata;
  output M04_AXI_rready;
  input [1:0]M04_AXI_rresp;
  input M04_AXI_rvalid;
  output [31:0]M04_AXI_wdata;
  input M04_AXI_wready;
  output [3:0]M04_AXI_wstrb;
  output M04_AXI_wvalid;
  input S00_ACLK;
  input S00_ARESETN;
  input [39:0]S00_AXI_araddr;
  input [2:0]S00_AXI_arprot;
  output [0:0]S00_AXI_arready;
  input [0:0]S00_AXI_arvalid;
  input [39:0]S00_AXI_awaddr;
  input [2:0]S00_AXI_awprot;
  output [0:0]S00_AXI_awready;
  input [0:0]S00_AXI_awvalid;
  input [0:0]S00_AXI_bready;
  output [1:0]S00_AXI_bresp;
  output [0:0]S00_AXI_bvalid;
  output [31:0]S00_AXI_rdata;
  input [0:0]S00_AXI_rready;
  output [1:0]S00_AXI_rresp;
  output [0:0]S00_AXI_rvalid;
  input [31:0]S00_AXI_wdata;
  output [0:0]S00_AXI_wready;
  input [3:0]S00_AXI_wstrb;
  input [0:0]S00_AXI_wvalid;

  wire M00_ACLK_1;
  wire M00_ARESETN_1;
  wire M01_ACLK_1;
  wire M01_ARESETN_1;
  wire M02_ACLK_1;
  wire M02_ARESETN_1;
  wire M03_ACLK_1;
  wire M03_ARESETN_1;
  wire M04_ACLK_1;
  wire M04_ARESETN_1;
  wire S00_ACLK_1;
  wire S00_ARESETN_1;
  wire axi_interconnect_0_ACLK_net;
  wire axi_interconnect_0_ARESETN_net;
  wire [39:0]axi_interconnect_0_to_s00_couplers_ARADDR;
  wire [2:0]axi_interconnect_0_to_s00_couplers_ARPROT;
  wire [0:0]axi_interconnect_0_to_s00_couplers_ARREADY;
  wire [0:0]axi_interconnect_0_to_s00_couplers_ARVALID;
  wire [39:0]axi_interconnect_0_to_s00_couplers_AWADDR;
  wire [2:0]axi_interconnect_0_to_s00_couplers_AWPROT;
  wire [0:0]axi_interconnect_0_to_s00_couplers_AWREADY;
  wire [0:0]axi_interconnect_0_to_s00_couplers_AWVALID;
  wire [0:0]axi_interconnect_0_to_s00_couplers_BREADY;
  wire [1:0]axi_interconnect_0_to_s00_couplers_BRESP;
  wire [0:0]axi_interconnect_0_to_s00_couplers_BVALID;
  wire [31:0]axi_interconnect_0_to_s00_couplers_RDATA;
  wire [0:0]axi_interconnect_0_to_s00_couplers_RREADY;
  wire [1:0]axi_interconnect_0_to_s00_couplers_RRESP;
  wire [0:0]axi_interconnect_0_to_s00_couplers_RVALID;
  wire [31:0]axi_interconnect_0_to_s00_couplers_WDATA;
  wire [0:0]axi_interconnect_0_to_s00_couplers_WREADY;
  wire [3:0]axi_interconnect_0_to_s00_couplers_WSTRB;
  wire [0:0]axi_interconnect_0_to_s00_couplers_WVALID;
  wire [39:0]m00_couplers_to_axi_interconnect_0_ARADDR;
  wire [2:0]m00_couplers_to_axi_interconnect_0_ARPROT;
  wire m00_couplers_to_axi_interconnect_0_ARREADY;
  wire m00_couplers_to_axi_interconnect_0_ARVALID;
  wire [39:0]m00_couplers_to_axi_interconnect_0_AWADDR;
  wire [2:0]m00_couplers_to_axi_interconnect_0_AWPROT;
  wire m00_couplers_to_axi_interconnect_0_AWREADY;
  wire m00_couplers_to_axi_interconnect_0_AWVALID;
  wire m00_couplers_to_axi_interconnect_0_BREADY;
  wire [1:0]m00_couplers_to_axi_interconnect_0_BRESP;
  wire m00_couplers_to_axi_interconnect_0_BVALID;
  wire [31:0]m00_couplers_to_axi_interconnect_0_RDATA;
  wire m00_couplers_to_axi_interconnect_0_RREADY;
  wire [1:0]m00_couplers_to_axi_interconnect_0_RRESP;
  wire m00_couplers_to_axi_interconnect_0_RVALID;
  wire [31:0]m00_couplers_to_axi_interconnect_0_WDATA;
  wire m00_couplers_to_axi_interconnect_0_WREADY;
  wire [3:0]m00_couplers_to_axi_interconnect_0_WSTRB;
  wire m00_couplers_to_axi_interconnect_0_WVALID;
  wire [39:0]m01_couplers_to_axi_interconnect_0_ARADDR;
  wire [2:0]m01_couplers_to_axi_interconnect_0_ARPROT;
  wire m01_couplers_to_axi_interconnect_0_ARREADY;
  wire m01_couplers_to_axi_interconnect_0_ARVALID;
  wire [39:0]m01_couplers_to_axi_interconnect_0_AWADDR;
  wire [2:0]m01_couplers_to_axi_interconnect_0_AWPROT;
  wire m01_couplers_to_axi_interconnect_0_AWREADY;
  wire m01_couplers_to_axi_interconnect_0_AWVALID;
  wire m01_couplers_to_axi_interconnect_0_BREADY;
  wire [1:0]m01_couplers_to_axi_interconnect_0_BRESP;
  wire m01_couplers_to_axi_interconnect_0_BVALID;
  wire [31:0]m01_couplers_to_axi_interconnect_0_RDATA;
  wire m01_couplers_to_axi_interconnect_0_RREADY;
  wire [1:0]m01_couplers_to_axi_interconnect_0_RRESP;
  wire m01_couplers_to_axi_interconnect_0_RVALID;
  wire [31:0]m01_couplers_to_axi_interconnect_0_WDATA;
  wire m01_couplers_to_axi_interconnect_0_WREADY;
  wire [3:0]m01_couplers_to_axi_interconnect_0_WSTRB;
  wire m01_couplers_to_axi_interconnect_0_WVALID;
  wire [39:0]m02_couplers_to_axi_interconnect_0_ARADDR;
  wire [2:0]m02_couplers_to_axi_interconnect_0_ARPROT;
  wire m02_couplers_to_axi_interconnect_0_ARREADY;
  wire m02_couplers_to_axi_interconnect_0_ARVALID;
  wire [39:0]m02_couplers_to_axi_interconnect_0_AWADDR;
  wire [2:0]m02_couplers_to_axi_interconnect_0_AWPROT;
  wire m02_couplers_to_axi_interconnect_0_AWREADY;
  wire m02_couplers_to_axi_interconnect_0_AWVALID;
  wire m02_couplers_to_axi_interconnect_0_BREADY;
  wire [1:0]m02_couplers_to_axi_interconnect_0_BRESP;
  wire m02_couplers_to_axi_interconnect_0_BVALID;
  wire [31:0]m02_couplers_to_axi_interconnect_0_RDATA;
  wire m02_couplers_to_axi_interconnect_0_RREADY;
  wire [1:0]m02_couplers_to_axi_interconnect_0_RRESP;
  wire m02_couplers_to_axi_interconnect_0_RVALID;
  wire [31:0]m02_couplers_to_axi_interconnect_0_WDATA;
  wire m02_couplers_to_axi_interconnect_0_WREADY;
  wire [3:0]m02_couplers_to_axi_interconnect_0_WSTRB;
  wire m02_couplers_to_axi_interconnect_0_WVALID;
  wire [31:0]m03_couplers_to_axi_interconnect_0_ARADDR;
  wire [2:0]m03_couplers_to_axi_interconnect_0_ARPROT;
  wire m03_couplers_to_axi_interconnect_0_ARREADY;
  wire m03_couplers_to_axi_interconnect_0_ARVALID;
  wire [31:0]m03_couplers_to_axi_interconnect_0_AWADDR;
  wire [2:0]m03_couplers_to_axi_interconnect_0_AWPROT;
  wire m03_couplers_to_axi_interconnect_0_AWREADY;
  wire m03_couplers_to_axi_interconnect_0_AWVALID;
  wire m03_couplers_to_axi_interconnect_0_BREADY;
  wire [1:0]m03_couplers_to_axi_interconnect_0_BRESP;
  wire m03_couplers_to_axi_interconnect_0_BVALID;
  wire [31:0]m03_couplers_to_axi_interconnect_0_RDATA;
  wire m03_couplers_to_axi_interconnect_0_RREADY;
  wire [1:0]m03_couplers_to_axi_interconnect_0_RRESP;
  wire m03_couplers_to_axi_interconnect_0_RVALID;
  wire [31:0]m03_couplers_to_axi_interconnect_0_WDATA;
  wire m03_couplers_to_axi_interconnect_0_WREADY;
  wire [3:0]m03_couplers_to_axi_interconnect_0_WSTRB;
  wire m03_couplers_to_axi_interconnect_0_WVALID;
  wire [39:0]m04_couplers_to_axi_interconnect_0_ARADDR;
  wire [2:0]m04_couplers_to_axi_interconnect_0_ARPROT;
  wire m04_couplers_to_axi_interconnect_0_ARREADY;
  wire m04_couplers_to_axi_interconnect_0_ARVALID;
  wire [39:0]m04_couplers_to_axi_interconnect_0_AWADDR;
  wire [2:0]m04_couplers_to_axi_interconnect_0_AWPROT;
  wire m04_couplers_to_axi_interconnect_0_AWREADY;
  wire m04_couplers_to_axi_interconnect_0_AWVALID;
  wire m04_couplers_to_axi_interconnect_0_BREADY;
  wire [1:0]m04_couplers_to_axi_interconnect_0_BRESP;
  wire m04_couplers_to_axi_interconnect_0_BVALID;
  wire [31:0]m04_couplers_to_axi_interconnect_0_RDATA;
  wire m04_couplers_to_axi_interconnect_0_RREADY;
  wire [1:0]m04_couplers_to_axi_interconnect_0_RRESP;
  wire m04_couplers_to_axi_interconnect_0_RVALID;
  wire [31:0]m04_couplers_to_axi_interconnect_0_WDATA;
  wire m04_couplers_to_axi_interconnect_0_WREADY;
  wire [3:0]m04_couplers_to_axi_interconnect_0_WSTRB;
  wire m04_couplers_to_axi_interconnect_0_WVALID;
  wire [39:0]s00_couplers_to_xbar_ARADDR;
  wire [2:0]s00_couplers_to_xbar_ARPROT;
  wire [0:0]s00_couplers_to_xbar_ARREADY;
  wire [0:0]s00_couplers_to_xbar_ARVALID;
  wire [39:0]s00_couplers_to_xbar_AWADDR;
  wire [2:0]s00_couplers_to_xbar_AWPROT;
  wire [0:0]s00_couplers_to_xbar_AWREADY;
  wire [0:0]s00_couplers_to_xbar_AWVALID;
  wire [0:0]s00_couplers_to_xbar_BREADY;
  wire [1:0]s00_couplers_to_xbar_BRESP;
  wire [0:0]s00_couplers_to_xbar_BVALID;
  wire [31:0]s00_couplers_to_xbar_RDATA;
  wire [0:0]s00_couplers_to_xbar_RREADY;
  wire [1:0]s00_couplers_to_xbar_RRESP;
  wire [0:0]s00_couplers_to_xbar_RVALID;
  wire [31:0]s00_couplers_to_xbar_WDATA;
  wire [0:0]s00_couplers_to_xbar_WREADY;
  wire [3:0]s00_couplers_to_xbar_WSTRB;
  wire [0:0]s00_couplers_to_xbar_WVALID;
  wire [39:0]xbar_to_m00_couplers_ARADDR;
  wire [2:0]xbar_to_m00_couplers_ARPROT;
  wire xbar_to_m00_couplers_ARREADY;
  wire [0:0]xbar_to_m00_couplers_ARVALID;
  wire [39:0]xbar_to_m00_couplers_AWADDR;
  wire [2:0]xbar_to_m00_couplers_AWPROT;
  wire xbar_to_m00_couplers_AWREADY;
  wire [0:0]xbar_to_m00_couplers_AWVALID;
  wire [0:0]xbar_to_m00_couplers_BREADY;
  wire [1:0]xbar_to_m00_couplers_BRESP;
  wire xbar_to_m00_couplers_BVALID;
  wire [31:0]xbar_to_m00_couplers_RDATA;
  wire [0:0]xbar_to_m00_couplers_RREADY;
  wire [1:0]xbar_to_m00_couplers_RRESP;
  wire xbar_to_m00_couplers_RVALID;
  wire [31:0]xbar_to_m00_couplers_WDATA;
  wire xbar_to_m00_couplers_WREADY;
  wire [3:0]xbar_to_m00_couplers_WSTRB;
  wire [0:0]xbar_to_m00_couplers_WVALID;
  wire [79:40]xbar_to_m01_couplers_ARADDR;
  wire [5:3]xbar_to_m01_couplers_ARPROT;
  wire xbar_to_m01_couplers_ARREADY;
  wire [1:1]xbar_to_m01_couplers_ARVALID;
  wire [79:40]xbar_to_m01_couplers_AWADDR;
  wire [5:3]xbar_to_m01_couplers_AWPROT;
  wire xbar_to_m01_couplers_AWREADY;
  wire [1:1]xbar_to_m01_couplers_AWVALID;
  wire [1:1]xbar_to_m01_couplers_BREADY;
  wire [1:0]xbar_to_m01_couplers_BRESP;
  wire xbar_to_m01_couplers_BVALID;
  wire [31:0]xbar_to_m01_couplers_RDATA;
  wire [1:1]xbar_to_m01_couplers_RREADY;
  wire [1:0]xbar_to_m01_couplers_RRESP;
  wire xbar_to_m01_couplers_RVALID;
  wire [63:32]xbar_to_m01_couplers_WDATA;
  wire xbar_to_m01_couplers_WREADY;
  wire [7:4]xbar_to_m01_couplers_WSTRB;
  wire [1:1]xbar_to_m01_couplers_WVALID;
  wire [119:80]xbar_to_m02_couplers_ARADDR;
  wire [8:6]xbar_to_m02_couplers_ARPROT;
  wire xbar_to_m02_couplers_ARREADY;
  wire [2:2]xbar_to_m02_couplers_ARVALID;
  wire [119:80]xbar_to_m02_couplers_AWADDR;
  wire [8:6]xbar_to_m02_couplers_AWPROT;
  wire xbar_to_m02_couplers_AWREADY;
  wire [2:2]xbar_to_m02_couplers_AWVALID;
  wire [2:2]xbar_to_m02_couplers_BREADY;
  wire [1:0]xbar_to_m02_couplers_BRESP;
  wire xbar_to_m02_couplers_BVALID;
  wire [31:0]xbar_to_m02_couplers_RDATA;
  wire [2:2]xbar_to_m02_couplers_RREADY;
  wire [1:0]xbar_to_m02_couplers_RRESP;
  wire xbar_to_m02_couplers_RVALID;
  wire [95:64]xbar_to_m02_couplers_WDATA;
  wire xbar_to_m02_couplers_WREADY;
  wire [11:8]xbar_to_m02_couplers_WSTRB;
  wire [2:2]xbar_to_m02_couplers_WVALID;
  wire [159:120]xbar_to_m03_couplers_ARADDR;
  wire [11:9]xbar_to_m03_couplers_ARPROT;
  wire xbar_to_m03_couplers_ARREADY;
  wire [3:3]xbar_to_m03_couplers_ARVALID;
  wire [159:120]xbar_to_m03_couplers_AWADDR;
  wire [11:9]xbar_to_m03_couplers_AWPROT;
  wire xbar_to_m03_couplers_AWREADY;
  wire [3:3]xbar_to_m03_couplers_AWVALID;
  wire [3:3]xbar_to_m03_couplers_BREADY;
  wire [1:0]xbar_to_m03_couplers_BRESP;
  wire xbar_to_m03_couplers_BVALID;
  wire [31:0]xbar_to_m03_couplers_RDATA;
  wire [3:3]xbar_to_m03_couplers_RREADY;
  wire [1:0]xbar_to_m03_couplers_RRESP;
  wire xbar_to_m03_couplers_RVALID;
  wire [127:96]xbar_to_m03_couplers_WDATA;
  wire xbar_to_m03_couplers_WREADY;
  wire [15:12]xbar_to_m03_couplers_WSTRB;
  wire [3:3]xbar_to_m03_couplers_WVALID;
  wire [199:160]xbar_to_m04_couplers_ARADDR;
  wire [14:12]xbar_to_m04_couplers_ARPROT;
  wire xbar_to_m04_couplers_ARREADY;
  wire [4:4]xbar_to_m04_couplers_ARVALID;
  wire [199:160]xbar_to_m04_couplers_AWADDR;
  wire [14:12]xbar_to_m04_couplers_AWPROT;
  wire xbar_to_m04_couplers_AWREADY;
  wire [4:4]xbar_to_m04_couplers_AWVALID;
  wire [4:4]xbar_to_m04_couplers_BREADY;
  wire [1:0]xbar_to_m04_couplers_BRESP;
  wire xbar_to_m04_couplers_BVALID;
  wire [31:0]xbar_to_m04_couplers_RDATA;
  wire [4:4]xbar_to_m04_couplers_RREADY;
  wire [1:0]xbar_to_m04_couplers_RRESP;
  wire xbar_to_m04_couplers_RVALID;
  wire [159:128]xbar_to_m04_couplers_WDATA;
  wire xbar_to_m04_couplers_WREADY;
  wire [19:16]xbar_to_m04_couplers_WSTRB;
  wire [4:4]xbar_to_m04_couplers_WVALID;

  assign M00_ACLK_1 = M00_ACLK;
  assign M00_ARESETN_1 = M00_ARESETN;
  assign M00_AXI_araddr[39:0] = m00_couplers_to_axi_interconnect_0_ARADDR;
  assign M00_AXI_arprot[2:0] = m00_couplers_to_axi_interconnect_0_ARPROT;
  assign M00_AXI_arvalid = m00_couplers_to_axi_interconnect_0_ARVALID;
  assign M00_AXI_awaddr[39:0] = m00_couplers_to_axi_interconnect_0_AWADDR;
  assign M00_AXI_awprot[2:0] = m00_couplers_to_axi_interconnect_0_AWPROT;
  assign M00_AXI_awvalid = m00_couplers_to_axi_interconnect_0_AWVALID;
  assign M00_AXI_bready = m00_couplers_to_axi_interconnect_0_BREADY;
  assign M00_AXI_rready = m00_couplers_to_axi_interconnect_0_RREADY;
  assign M00_AXI_wdata[31:0] = m00_couplers_to_axi_interconnect_0_WDATA;
  assign M00_AXI_wstrb[3:0] = m00_couplers_to_axi_interconnect_0_WSTRB;
  assign M00_AXI_wvalid = m00_couplers_to_axi_interconnect_0_WVALID;
  assign M01_ACLK_1 = M01_ACLK;
  assign M01_ARESETN_1 = M01_ARESETN;
  assign M01_AXI_araddr[39:0] = m01_couplers_to_axi_interconnect_0_ARADDR;
  assign M01_AXI_arprot[2:0] = m01_couplers_to_axi_interconnect_0_ARPROT;
  assign M01_AXI_arvalid = m01_couplers_to_axi_interconnect_0_ARVALID;
  assign M01_AXI_awaddr[39:0] = m01_couplers_to_axi_interconnect_0_AWADDR;
  assign M01_AXI_awprot[2:0] = m01_couplers_to_axi_interconnect_0_AWPROT;
  assign M01_AXI_awvalid = m01_couplers_to_axi_interconnect_0_AWVALID;
  assign M01_AXI_bready = m01_couplers_to_axi_interconnect_0_BREADY;
  assign M01_AXI_rready = m01_couplers_to_axi_interconnect_0_RREADY;
  assign M01_AXI_wdata[31:0] = m01_couplers_to_axi_interconnect_0_WDATA;
  assign M01_AXI_wstrb[3:0] = m01_couplers_to_axi_interconnect_0_WSTRB;
  assign M01_AXI_wvalid = m01_couplers_to_axi_interconnect_0_WVALID;
  assign M02_ACLK_1 = M02_ACLK;
  assign M02_ARESETN_1 = M02_ARESETN;
  assign M02_AXI_araddr[39:0] = m02_couplers_to_axi_interconnect_0_ARADDR;
  assign M02_AXI_arprot[2:0] = m02_couplers_to_axi_interconnect_0_ARPROT;
  assign M02_AXI_arvalid = m02_couplers_to_axi_interconnect_0_ARVALID;
  assign M02_AXI_awaddr[39:0] = m02_couplers_to_axi_interconnect_0_AWADDR;
  assign M02_AXI_awprot[2:0] = m02_couplers_to_axi_interconnect_0_AWPROT;
  assign M02_AXI_awvalid = m02_couplers_to_axi_interconnect_0_AWVALID;
  assign M02_AXI_bready = m02_couplers_to_axi_interconnect_0_BREADY;
  assign M02_AXI_rready = m02_couplers_to_axi_interconnect_0_RREADY;
  assign M02_AXI_wdata[31:0] = m02_couplers_to_axi_interconnect_0_WDATA;
  assign M02_AXI_wstrb[3:0] = m02_couplers_to_axi_interconnect_0_WSTRB;
  assign M02_AXI_wvalid = m02_couplers_to_axi_interconnect_0_WVALID;
  assign M03_ACLK_1 = M03_ACLK;
  assign M03_ARESETN_1 = M03_ARESETN;
  assign M03_AXI_araddr[31:0] = m03_couplers_to_axi_interconnect_0_ARADDR;
  assign M03_AXI_arprot[2:0] = m03_couplers_to_axi_interconnect_0_ARPROT;
  assign M03_AXI_arvalid = m03_couplers_to_axi_interconnect_0_ARVALID;
  assign M03_AXI_awaddr[31:0] = m03_couplers_to_axi_interconnect_0_AWADDR;
  assign M03_AXI_awprot[2:0] = m03_couplers_to_axi_interconnect_0_AWPROT;
  assign M03_AXI_awvalid = m03_couplers_to_axi_interconnect_0_AWVALID;
  assign M03_AXI_bready = m03_couplers_to_axi_interconnect_0_BREADY;
  assign M03_AXI_rready = m03_couplers_to_axi_interconnect_0_RREADY;
  assign M03_AXI_wdata[31:0] = m03_couplers_to_axi_interconnect_0_WDATA;
  assign M03_AXI_wstrb[3:0] = m03_couplers_to_axi_interconnect_0_WSTRB;
  assign M03_AXI_wvalid = m03_couplers_to_axi_interconnect_0_WVALID;
  assign M04_ACLK_1 = M04_ACLK;
  assign M04_ARESETN_1 = M04_ARESETN;
  assign M04_AXI_araddr[39:0] = m04_couplers_to_axi_interconnect_0_ARADDR;
  assign M04_AXI_arprot[2:0] = m04_couplers_to_axi_interconnect_0_ARPROT;
  assign M04_AXI_arvalid = m04_couplers_to_axi_interconnect_0_ARVALID;
  assign M04_AXI_awaddr[39:0] = m04_couplers_to_axi_interconnect_0_AWADDR;
  assign M04_AXI_awprot[2:0] = m04_couplers_to_axi_interconnect_0_AWPROT;
  assign M04_AXI_awvalid = m04_couplers_to_axi_interconnect_0_AWVALID;
  assign M04_AXI_bready = m04_couplers_to_axi_interconnect_0_BREADY;
  assign M04_AXI_rready = m04_couplers_to_axi_interconnect_0_RREADY;
  assign M04_AXI_wdata[31:0] = m04_couplers_to_axi_interconnect_0_WDATA;
  assign M04_AXI_wstrb[3:0] = m04_couplers_to_axi_interconnect_0_WSTRB;
  assign M04_AXI_wvalid = m04_couplers_to_axi_interconnect_0_WVALID;
  assign S00_ACLK_1 = S00_ACLK;
  assign S00_ARESETN_1 = S00_ARESETN;
  assign S00_AXI_arready[0] = axi_interconnect_0_to_s00_couplers_ARREADY;
  assign S00_AXI_awready[0] = axi_interconnect_0_to_s00_couplers_AWREADY;
  assign S00_AXI_bresp[1:0] = axi_interconnect_0_to_s00_couplers_BRESP;
  assign S00_AXI_bvalid[0] = axi_interconnect_0_to_s00_couplers_BVALID;
  assign S00_AXI_rdata[31:0] = axi_interconnect_0_to_s00_couplers_RDATA;
  assign S00_AXI_rresp[1:0] = axi_interconnect_0_to_s00_couplers_RRESP;
  assign S00_AXI_rvalid[0] = axi_interconnect_0_to_s00_couplers_RVALID;
  assign S00_AXI_wready[0] = axi_interconnect_0_to_s00_couplers_WREADY;
  assign axi_interconnect_0_ACLK_net = ACLK;
  assign axi_interconnect_0_ARESETN_net = ARESETN;
  assign axi_interconnect_0_to_s00_couplers_ARADDR = S00_AXI_araddr[39:0];
  assign axi_interconnect_0_to_s00_couplers_ARPROT = S00_AXI_arprot[2:0];
  assign axi_interconnect_0_to_s00_couplers_ARVALID = S00_AXI_arvalid[0];
  assign axi_interconnect_0_to_s00_couplers_AWADDR = S00_AXI_awaddr[39:0];
  assign axi_interconnect_0_to_s00_couplers_AWPROT = S00_AXI_awprot[2:0];
  assign axi_interconnect_0_to_s00_couplers_AWVALID = S00_AXI_awvalid[0];
  assign axi_interconnect_0_to_s00_couplers_BREADY = S00_AXI_bready[0];
  assign axi_interconnect_0_to_s00_couplers_RREADY = S00_AXI_rready[0];
  assign axi_interconnect_0_to_s00_couplers_WDATA = S00_AXI_wdata[31:0];
  assign axi_interconnect_0_to_s00_couplers_WSTRB = S00_AXI_wstrb[3:0];
  assign axi_interconnect_0_to_s00_couplers_WVALID = S00_AXI_wvalid[0];
  assign m00_couplers_to_axi_interconnect_0_ARREADY = M00_AXI_arready;
  assign m00_couplers_to_axi_interconnect_0_AWREADY = M00_AXI_awready;
  assign m00_couplers_to_axi_interconnect_0_BRESP = M00_AXI_bresp[1:0];
  assign m00_couplers_to_axi_interconnect_0_BVALID = M00_AXI_bvalid;
  assign m00_couplers_to_axi_interconnect_0_RDATA = M00_AXI_rdata[31:0];
  assign m00_couplers_to_axi_interconnect_0_RRESP = M00_AXI_rresp[1:0];
  assign m00_couplers_to_axi_interconnect_0_RVALID = M00_AXI_rvalid;
  assign m00_couplers_to_axi_interconnect_0_WREADY = M00_AXI_wready;
  assign m01_couplers_to_axi_interconnect_0_ARREADY = M01_AXI_arready;
  assign m01_couplers_to_axi_interconnect_0_AWREADY = M01_AXI_awready;
  assign m01_couplers_to_axi_interconnect_0_BRESP = M01_AXI_bresp[1:0];
  assign m01_couplers_to_axi_interconnect_0_BVALID = M01_AXI_bvalid;
  assign m01_couplers_to_axi_interconnect_0_RDATA = M01_AXI_rdata[31:0];
  assign m01_couplers_to_axi_interconnect_0_RRESP = M01_AXI_rresp[1:0];
  assign m01_couplers_to_axi_interconnect_0_RVALID = M01_AXI_rvalid;
  assign m01_couplers_to_axi_interconnect_0_WREADY = M01_AXI_wready;
  assign m02_couplers_to_axi_interconnect_0_ARREADY = M02_AXI_arready;
  assign m02_couplers_to_axi_interconnect_0_AWREADY = M02_AXI_awready;
  assign m02_couplers_to_axi_interconnect_0_BRESP = M02_AXI_bresp[1:0];
  assign m02_couplers_to_axi_interconnect_0_BVALID = M02_AXI_bvalid;
  assign m02_couplers_to_axi_interconnect_0_RDATA = M02_AXI_rdata[31:0];
  assign m02_couplers_to_axi_interconnect_0_RRESP = M02_AXI_rresp[1:0];
  assign m02_couplers_to_axi_interconnect_0_RVALID = M02_AXI_rvalid;
  assign m02_couplers_to_axi_interconnect_0_WREADY = M02_AXI_wready;
  assign m03_couplers_to_axi_interconnect_0_ARREADY = M03_AXI_arready;
  assign m03_couplers_to_axi_interconnect_0_AWREADY = M03_AXI_awready;
  assign m03_couplers_to_axi_interconnect_0_BRESP = M03_AXI_bresp[1:0];
  assign m03_couplers_to_axi_interconnect_0_BVALID = M03_AXI_bvalid;
  assign m03_couplers_to_axi_interconnect_0_RDATA = M03_AXI_rdata[31:0];
  assign m03_couplers_to_axi_interconnect_0_RRESP = M03_AXI_rresp[1:0];
  assign m03_couplers_to_axi_interconnect_0_RVALID = M03_AXI_rvalid;
  assign m03_couplers_to_axi_interconnect_0_WREADY = M03_AXI_wready;
  assign m04_couplers_to_axi_interconnect_0_ARREADY = M04_AXI_arready;
  assign m04_couplers_to_axi_interconnect_0_AWREADY = M04_AXI_awready;
  assign m04_couplers_to_axi_interconnect_0_BRESP = M04_AXI_bresp[1:0];
  assign m04_couplers_to_axi_interconnect_0_BVALID = M04_AXI_bvalid;
  assign m04_couplers_to_axi_interconnect_0_RDATA = M04_AXI_rdata[31:0];
  assign m04_couplers_to_axi_interconnect_0_RRESP = M04_AXI_rresp[1:0];
  assign m04_couplers_to_axi_interconnect_0_RVALID = M04_AXI_rvalid;
  assign m04_couplers_to_axi_interconnect_0_WREADY = M04_AXI_wready;
  m00_couplers_imp_X43ZOB m00_couplers
       (.M_ACLK(M00_ACLK_1),
        .M_ARESETN(M00_ARESETN_1),
        .M_AXI_araddr(m00_couplers_to_axi_interconnect_0_ARADDR),
        .M_AXI_arprot(m00_couplers_to_axi_interconnect_0_ARPROT),
        .M_AXI_arready(m00_couplers_to_axi_interconnect_0_ARREADY),
        .M_AXI_arvalid(m00_couplers_to_axi_interconnect_0_ARVALID),
        .M_AXI_awaddr(m00_couplers_to_axi_interconnect_0_AWADDR),
        .M_AXI_awprot(m00_couplers_to_axi_interconnect_0_AWPROT),
        .M_AXI_awready(m00_couplers_to_axi_interconnect_0_AWREADY),
        .M_AXI_awvalid(m00_couplers_to_axi_interconnect_0_AWVALID),
        .M_AXI_bready(m00_couplers_to_axi_interconnect_0_BREADY),
        .M_AXI_bresp(m00_couplers_to_axi_interconnect_0_BRESP),
        .M_AXI_bvalid(m00_couplers_to_axi_interconnect_0_BVALID),
        .M_AXI_rdata(m00_couplers_to_axi_interconnect_0_RDATA),
        .M_AXI_rready(m00_couplers_to_axi_interconnect_0_RREADY),
        .M_AXI_rresp(m00_couplers_to_axi_interconnect_0_RRESP),
        .M_AXI_rvalid(m00_couplers_to_axi_interconnect_0_RVALID),
        .M_AXI_wdata(m00_couplers_to_axi_interconnect_0_WDATA),
        .M_AXI_wready(m00_couplers_to_axi_interconnect_0_WREADY),
        .M_AXI_wstrb(m00_couplers_to_axi_interconnect_0_WSTRB),
        .M_AXI_wvalid(m00_couplers_to_axi_interconnect_0_WVALID),
        .S_ACLK(axi_interconnect_0_ACLK_net),
        .S_ARESETN(axi_interconnect_0_ARESETN_net),
        .S_AXI_araddr(xbar_to_m00_couplers_ARADDR),
        .S_AXI_arprot(xbar_to_m00_couplers_ARPROT),
        .S_AXI_arready(xbar_to_m00_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m00_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m00_couplers_AWADDR),
        .S_AXI_awprot(xbar_to_m00_couplers_AWPROT),
        .S_AXI_awready(xbar_to_m00_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m00_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m00_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m00_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m00_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m00_couplers_RDATA),
        .S_AXI_rready(xbar_to_m00_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m00_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m00_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m00_couplers_WDATA),
        .S_AXI_wready(xbar_to_m00_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m00_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m00_couplers_WVALID));
  m01_couplers_imp_166PFP6 m01_couplers
       (.M_ACLK(M01_ACLK_1),
        .M_ARESETN(M01_ARESETN_1),
        .M_AXI_araddr(m01_couplers_to_axi_interconnect_0_ARADDR),
        .M_AXI_arprot(m01_couplers_to_axi_interconnect_0_ARPROT),
        .M_AXI_arready(m01_couplers_to_axi_interconnect_0_ARREADY),
        .M_AXI_arvalid(m01_couplers_to_axi_interconnect_0_ARVALID),
        .M_AXI_awaddr(m01_couplers_to_axi_interconnect_0_AWADDR),
        .M_AXI_awprot(m01_couplers_to_axi_interconnect_0_AWPROT),
        .M_AXI_awready(m01_couplers_to_axi_interconnect_0_AWREADY),
        .M_AXI_awvalid(m01_couplers_to_axi_interconnect_0_AWVALID),
        .M_AXI_bready(m01_couplers_to_axi_interconnect_0_BREADY),
        .M_AXI_bresp(m01_couplers_to_axi_interconnect_0_BRESP),
        .M_AXI_bvalid(m01_couplers_to_axi_interconnect_0_BVALID),
        .M_AXI_rdata(m01_couplers_to_axi_interconnect_0_RDATA),
        .M_AXI_rready(m01_couplers_to_axi_interconnect_0_RREADY),
        .M_AXI_rresp(m01_couplers_to_axi_interconnect_0_RRESP),
        .M_AXI_rvalid(m01_couplers_to_axi_interconnect_0_RVALID),
        .M_AXI_wdata(m01_couplers_to_axi_interconnect_0_WDATA),
        .M_AXI_wready(m01_couplers_to_axi_interconnect_0_WREADY),
        .M_AXI_wstrb(m01_couplers_to_axi_interconnect_0_WSTRB),
        .M_AXI_wvalid(m01_couplers_to_axi_interconnect_0_WVALID),
        .S_ACLK(axi_interconnect_0_ACLK_net),
        .S_ARESETN(axi_interconnect_0_ARESETN_net),
        .S_AXI_araddr(xbar_to_m01_couplers_ARADDR),
        .S_AXI_arprot(xbar_to_m01_couplers_ARPROT),
        .S_AXI_arready(xbar_to_m01_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m01_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m01_couplers_AWADDR),
        .S_AXI_awprot(xbar_to_m01_couplers_AWPROT),
        .S_AXI_awready(xbar_to_m01_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m01_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m01_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m01_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m01_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m01_couplers_RDATA),
        .S_AXI_rready(xbar_to_m01_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m01_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m01_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m01_couplers_WDATA),
        .S_AXI_wready(xbar_to_m01_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m01_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m01_couplers_WVALID));
  m02_couplers_imp_VS6H94 m02_couplers
       (.M_ACLK(M02_ACLK_1),
        .M_ARESETN(M02_ARESETN_1),
        .M_AXI_araddr(m02_couplers_to_axi_interconnect_0_ARADDR),
        .M_AXI_arprot(m02_couplers_to_axi_interconnect_0_ARPROT),
        .M_AXI_arready(m02_couplers_to_axi_interconnect_0_ARREADY),
        .M_AXI_arvalid(m02_couplers_to_axi_interconnect_0_ARVALID),
        .M_AXI_awaddr(m02_couplers_to_axi_interconnect_0_AWADDR),
        .M_AXI_awprot(m02_couplers_to_axi_interconnect_0_AWPROT),
        .M_AXI_awready(m02_couplers_to_axi_interconnect_0_AWREADY),
        .M_AXI_awvalid(m02_couplers_to_axi_interconnect_0_AWVALID),
        .M_AXI_bready(m02_couplers_to_axi_interconnect_0_BREADY),
        .M_AXI_bresp(m02_couplers_to_axi_interconnect_0_BRESP),
        .M_AXI_bvalid(m02_couplers_to_axi_interconnect_0_BVALID),
        .M_AXI_rdata(m02_couplers_to_axi_interconnect_0_RDATA),
        .M_AXI_rready(m02_couplers_to_axi_interconnect_0_RREADY),
        .M_AXI_rresp(m02_couplers_to_axi_interconnect_0_RRESP),
        .M_AXI_rvalid(m02_couplers_to_axi_interconnect_0_RVALID),
        .M_AXI_wdata(m02_couplers_to_axi_interconnect_0_WDATA),
        .M_AXI_wready(m02_couplers_to_axi_interconnect_0_WREADY),
        .M_AXI_wstrb(m02_couplers_to_axi_interconnect_0_WSTRB),
        .M_AXI_wvalid(m02_couplers_to_axi_interconnect_0_WVALID),
        .S_ACLK(axi_interconnect_0_ACLK_net),
        .S_ARESETN(axi_interconnect_0_ARESETN_net),
        .S_AXI_araddr(xbar_to_m02_couplers_ARADDR),
        .S_AXI_arprot(xbar_to_m02_couplers_ARPROT),
        .S_AXI_arready(xbar_to_m02_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m02_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m02_couplers_AWADDR),
        .S_AXI_awprot(xbar_to_m02_couplers_AWPROT),
        .S_AXI_awready(xbar_to_m02_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m02_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m02_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m02_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m02_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m02_couplers_RDATA),
        .S_AXI_rready(xbar_to_m02_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m02_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m02_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m02_couplers_WDATA),
        .S_AXI_wready(xbar_to_m02_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m02_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m02_couplers_WVALID));
  m03_couplers_imp_17SWZ7D m03_couplers
       (.M_ACLK(M03_ACLK_1),
        .M_ARESETN(M03_ARESETN_1),
        .M_AXI_araddr(m03_couplers_to_axi_interconnect_0_ARADDR),
        .M_AXI_arprot(m03_couplers_to_axi_interconnect_0_ARPROT),
        .M_AXI_arready(m03_couplers_to_axi_interconnect_0_ARREADY),
        .M_AXI_arvalid(m03_couplers_to_axi_interconnect_0_ARVALID),
        .M_AXI_awaddr(m03_couplers_to_axi_interconnect_0_AWADDR),
        .M_AXI_awprot(m03_couplers_to_axi_interconnect_0_AWPROT),
        .M_AXI_awready(m03_couplers_to_axi_interconnect_0_AWREADY),
        .M_AXI_awvalid(m03_couplers_to_axi_interconnect_0_AWVALID),
        .M_AXI_bready(m03_couplers_to_axi_interconnect_0_BREADY),
        .M_AXI_bresp(m03_couplers_to_axi_interconnect_0_BRESP),
        .M_AXI_bvalid(m03_couplers_to_axi_interconnect_0_BVALID),
        .M_AXI_rdata(m03_couplers_to_axi_interconnect_0_RDATA),
        .M_AXI_rready(m03_couplers_to_axi_interconnect_0_RREADY),
        .M_AXI_rresp(m03_couplers_to_axi_interconnect_0_RRESP),
        .M_AXI_rvalid(m03_couplers_to_axi_interconnect_0_RVALID),
        .M_AXI_wdata(m03_couplers_to_axi_interconnect_0_WDATA),
        .M_AXI_wready(m03_couplers_to_axi_interconnect_0_WREADY),
        .M_AXI_wstrb(m03_couplers_to_axi_interconnect_0_WSTRB),
        .M_AXI_wvalid(m03_couplers_to_axi_interconnect_0_WVALID),
        .S_ACLK(axi_interconnect_0_ACLK_net),
        .S_ARESETN(axi_interconnect_0_ARESETN_net),
        .S_AXI_araddr(xbar_to_m03_couplers_ARADDR),
        .S_AXI_arprot(xbar_to_m03_couplers_ARPROT),
        .S_AXI_arready(xbar_to_m03_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m03_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m03_couplers_AWADDR),
        .S_AXI_awprot(xbar_to_m03_couplers_AWPROT),
        .S_AXI_awready(xbar_to_m03_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m03_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m03_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m03_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m03_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m03_couplers_RDATA),
        .S_AXI_rready(xbar_to_m03_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m03_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m03_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m03_couplers_WDATA),
        .S_AXI_wready(xbar_to_m03_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m03_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m03_couplers_WVALID));
  m04_couplers_imp_YNZP0D m04_couplers
       (.M_ACLK(M04_ACLK_1),
        .M_ARESETN(M04_ARESETN_1),
        .M_AXI_araddr(m04_couplers_to_axi_interconnect_0_ARADDR),
        .M_AXI_arprot(m04_couplers_to_axi_interconnect_0_ARPROT),
        .M_AXI_arready(m04_couplers_to_axi_interconnect_0_ARREADY),
        .M_AXI_arvalid(m04_couplers_to_axi_interconnect_0_ARVALID),
        .M_AXI_awaddr(m04_couplers_to_axi_interconnect_0_AWADDR),
        .M_AXI_awprot(m04_couplers_to_axi_interconnect_0_AWPROT),
        .M_AXI_awready(m04_couplers_to_axi_interconnect_0_AWREADY),
        .M_AXI_awvalid(m04_couplers_to_axi_interconnect_0_AWVALID),
        .M_AXI_bready(m04_couplers_to_axi_interconnect_0_BREADY),
        .M_AXI_bresp(m04_couplers_to_axi_interconnect_0_BRESP),
        .M_AXI_bvalid(m04_couplers_to_axi_interconnect_0_BVALID),
        .M_AXI_rdata(m04_couplers_to_axi_interconnect_0_RDATA),
        .M_AXI_rready(m04_couplers_to_axi_interconnect_0_RREADY),
        .M_AXI_rresp(m04_couplers_to_axi_interconnect_0_RRESP),
        .M_AXI_rvalid(m04_couplers_to_axi_interconnect_0_RVALID),
        .M_AXI_wdata(m04_couplers_to_axi_interconnect_0_WDATA),
        .M_AXI_wready(m04_couplers_to_axi_interconnect_0_WREADY),
        .M_AXI_wstrb(m04_couplers_to_axi_interconnect_0_WSTRB),
        .M_AXI_wvalid(m04_couplers_to_axi_interconnect_0_WVALID),
        .S_ACLK(axi_interconnect_0_ACLK_net),
        .S_ARESETN(axi_interconnect_0_ARESETN_net),
        .S_AXI_araddr(xbar_to_m04_couplers_ARADDR),
        .S_AXI_arprot(xbar_to_m04_couplers_ARPROT),
        .S_AXI_arready(xbar_to_m04_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m04_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m04_couplers_AWADDR),
        .S_AXI_awprot(xbar_to_m04_couplers_AWPROT),
        .S_AXI_awready(xbar_to_m04_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m04_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m04_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m04_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m04_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m04_couplers_RDATA),
        .S_AXI_rready(xbar_to_m04_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m04_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m04_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m04_couplers_WDATA),
        .S_AXI_wready(xbar_to_m04_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m04_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m04_couplers_WVALID));
  s00_couplers_imp_13IEHP5 s00_couplers
       (.M_ACLK(axi_interconnect_0_ACLK_net),
        .M_ARESETN(axi_interconnect_0_ARESETN_net),
        .M_AXI_araddr(s00_couplers_to_xbar_ARADDR),
        .M_AXI_arprot(s00_couplers_to_xbar_ARPROT),
        .M_AXI_arready(s00_couplers_to_xbar_ARREADY),
        .M_AXI_arvalid(s00_couplers_to_xbar_ARVALID),
        .M_AXI_awaddr(s00_couplers_to_xbar_AWADDR),
        .M_AXI_awprot(s00_couplers_to_xbar_AWPROT),
        .M_AXI_awready(s00_couplers_to_xbar_AWREADY),
        .M_AXI_awvalid(s00_couplers_to_xbar_AWVALID),
        .M_AXI_bready(s00_couplers_to_xbar_BREADY),
        .M_AXI_bresp(s00_couplers_to_xbar_BRESP),
        .M_AXI_bvalid(s00_couplers_to_xbar_BVALID),
        .M_AXI_rdata(s00_couplers_to_xbar_RDATA),
        .M_AXI_rready(s00_couplers_to_xbar_RREADY),
        .M_AXI_rresp(s00_couplers_to_xbar_RRESP),
        .M_AXI_rvalid(s00_couplers_to_xbar_RVALID),
        .M_AXI_wdata(s00_couplers_to_xbar_WDATA),
        .M_AXI_wready(s00_couplers_to_xbar_WREADY),
        .M_AXI_wstrb(s00_couplers_to_xbar_WSTRB),
        .M_AXI_wvalid(s00_couplers_to_xbar_WVALID),
        .S_ACLK(S00_ACLK_1),
        .S_ARESETN(S00_ARESETN_1),
        .S_AXI_araddr(axi_interconnect_0_to_s00_couplers_ARADDR),
        .S_AXI_arprot(axi_interconnect_0_to_s00_couplers_ARPROT),
        .S_AXI_arready(axi_interconnect_0_to_s00_couplers_ARREADY),
        .S_AXI_arvalid(axi_interconnect_0_to_s00_couplers_ARVALID),
        .S_AXI_awaddr(axi_interconnect_0_to_s00_couplers_AWADDR),
        .S_AXI_awprot(axi_interconnect_0_to_s00_couplers_AWPROT),
        .S_AXI_awready(axi_interconnect_0_to_s00_couplers_AWREADY),
        .S_AXI_awvalid(axi_interconnect_0_to_s00_couplers_AWVALID),
        .S_AXI_bready(axi_interconnect_0_to_s00_couplers_BREADY),
        .S_AXI_bresp(axi_interconnect_0_to_s00_couplers_BRESP),
        .S_AXI_bvalid(axi_interconnect_0_to_s00_couplers_BVALID),
        .S_AXI_rdata(axi_interconnect_0_to_s00_couplers_RDATA),
        .S_AXI_rready(axi_interconnect_0_to_s00_couplers_RREADY),
        .S_AXI_rresp(axi_interconnect_0_to_s00_couplers_RRESP),
        .S_AXI_rvalid(axi_interconnect_0_to_s00_couplers_RVALID),
        .S_AXI_wdata(axi_interconnect_0_to_s00_couplers_WDATA),
        .S_AXI_wready(axi_interconnect_0_to_s00_couplers_WREADY),
        .S_AXI_wstrb(axi_interconnect_0_to_s00_couplers_WSTRB),
        .S_AXI_wvalid(axi_interconnect_0_to_s00_couplers_WVALID));
  dpd_jesd_xbar_0 xbar
       (.aclk(axi_interconnect_0_ACLK_net),
        .aresetn(axi_interconnect_0_ARESETN_net),
        .m_axi_araddr({xbar_to_m04_couplers_ARADDR,xbar_to_m03_couplers_ARADDR,xbar_to_m02_couplers_ARADDR,xbar_to_m01_couplers_ARADDR,xbar_to_m00_couplers_ARADDR}),
        .m_axi_arprot({xbar_to_m04_couplers_ARPROT,xbar_to_m03_couplers_ARPROT,xbar_to_m02_couplers_ARPROT,xbar_to_m01_couplers_ARPROT,xbar_to_m00_couplers_ARPROT}),
        .m_axi_arready({xbar_to_m04_couplers_ARREADY,xbar_to_m03_couplers_ARREADY,xbar_to_m02_couplers_ARREADY,xbar_to_m01_couplers_ARREADY,xbar_to_m00_couplers_ARREADY}),
        .m_axi_arvalid({xbar_to_m04_couplers_ARVALID,xbar_to_m03_couplers_ARVALID,xbar_to_m02_couplers_ARVALID,xbar_to_m01_couplers_ARVALID,xbar_to_m00_couplers_ARVALID}),
        .m_axi_awaddr({xbar_to_m04_couplers_AWADDR,xbar_to_m03_couplers_AWADDR,xbar_to_m02_couplers_AWADDR,xbar_to_m01_couplers_AWADDR,xbar_to_m00_couplers_AWADDR}),
        .m_axi_awprot({xbar_to_m04_couplers_AWPROT,xbar_to_m03_couplers_AWPROT,xbar_to_m02_couplers_AWPROT,xbar_to_m01_couplers_AWPROT,xbar_to_m00_couplers_AWPROT}),
        .m_axi_awready({xbar_to_m04_couplers_AWREADY,xbar_to_m03_couplers_AWREADY,xbar_to_m02_couplers_AWREADY,xbar_to_m01_couplers_AWREADY,xbar_to_m00_couplers_AWREADY}),
        .m_axi_awvalid({xbar_to_m04_couplers_AWVALID,xbar_to_m03_couplers_AWVALID,xbar_to_m02_couplers_AWVALID,xbar_to_m01_couplers_AWVALID,xbar_to_m00_couplers_AWVALID}),
        .m_axi_bready({xbar_to_m04_couplers_BREADY,xbar_to_m03_couplers_BREADY,xbar_to_m02_couplers_BREADY,xbar_to_m01_couplers_BREADY,xbar_to_m00_couplers_BREADY}),
        .m_axi_bresp({xbar_to_m04_couplers_BRESP,xbar_to_m03_couplers_BRESP,xbar_to_m02_couplers_BRESP,xbar_to_m01_couplers_BRESP,xbar_to_m00_couplers_BRESP}),
        .m_axi_bvalid({xbar_to_m04_couplers_BVALID,xbar_to_m03_couplers_BVALID,xbar_to_m02_couplers_BVALID,xbar_to_m01_couplers_BVALID,xbar_to_m00_couplers_BVALID}),
        .m_axi_rdata({xbar_to_m04_couplers_RDATA,xbar_to_m03_couplers_RDATA,xbar_to_m02_couplers_RDATA,xbar_to_m01_couplers_RDATA,xbar_to_m00_couplers_RDATA}),
        .m_axi_rready({xbar_to_m04_couplers_RREADY,xbar_to_m03_couplers_RREADY,xbar_to_m02_couplers_RREADY,xbar_to_m01_couplers_RREADY,xbar_to_m00_couplers_RREADY}),
        .m_axi_rresp({xbar_to_m04_couplers_RRESP,xbar_to_m03_couplers_RRESP,xbar_to_m02_couplers_RRESP,xbar_to_m01_couplers_RRESP,xbar_to_m00_couplers_RRESP}),
        .m_axi_rvalid({xbar_to_m04_couplers_RVALID,xbar_to_m03_couplers_RVALID,xbar_to_m02_couplers_RVALID,xbar_to_m01_couplers_RVALID,xbar_to_m00_couplers_RVALID}),
        .m_axi_wdata({xbar_to_m04_couplers_WDATA,xbar_to_m03_couplers_WDATA,xbar_to_m02_couplers_WDATA,xbar_to_m01_couplers_WDATA,xbar_to_m00_couplers_WDATA}),
        .m_axi_wready({xbar_to_m04_couplers_WREADY,xbar_to_m03_couplers_WREADY,xbar_to_m02_couplers_WREADY,xbar_to_m01_couplers_WREADY,xbar_to_m00_couplers_WREADY}),
        .m_axi_wstrb({xbar_to_m04_couplers_WSTRB,xbar_to_m03_couplers_WSTRB,xbar_to_m02_couplers_WSTRB,xbar_to_m01_couplers_WSTRB,xbar_to_m00_couplers_WSTRB}),
        .m_axi_wvalid({xbar_to_m04_couplers_WVALID,xbar_to_m03_couplers_WVALID,xbar_to_m02_couplers_WVALID,xbar_to_m01_couplers_WVALID,xbar_to_m00_couplers_WVALID}),
        .s_axi_araddr(s00_couplers_to_xbar_ARADDR),
        .s_axi_arprot(s00_couplers_to_xbar_ARPROT),
        .s_axi_arready(s00_couplers_to_xbar_ARREADY),
        .s_axi_arvalid(s00_couplers_to_xbar_ARVALID),
        .s_axi_awaddr(s00_couplers_to_xbar_AWADDR),
        .s_axi_awprot(s00_couplers_to_xbar_AWPROT),
        .s_axi_awready(s00_couplers_to_xbar_AWREADY),
        .s_axi_awvalid(s00_couplers_to_xbar_AWVALID),
        .s_axi_bready(s00_couplers_to_xbar_BREADY),
        .s_axi_bresp(s00_couplers_to_xbar_BRESP),
        .s_axi_bvalid(s00_couplers_to_xbar_BVALID),
        .s_axi_rdata(s00_couplers_to_xbar_RDATA),
        .s_axi_rready(s00_couplers_to_xbar_RREADY),
        .s_axi_rresp(s00_couplers_to_xbar_RRESP),
        .s_axi_rvalid(s00_couplers_to_xbar_RVALID),
        .s_axi_wdata(s00_couplers_to_xbar_WDATA),
        .s_axi_wready(s00_couplers_to_xbar_WREADY),
        .s_axi_wstrb(s00_couplers_to_xbar_WSTRB),
        .s_axi_wvalid(s00_couplers_to_xbar_WVALID));
endmodule

module dpd_jesd_axi_interconnect_1_0
   (ACLK,
    ARESETN,
    M00_ACLK,
    M00_ARESETN,
    M00_AXI_araddr,
    M00_AXI_arburst,
    M00_AXI_arcache,
    M00_AXI_arid,
    M00_AXI_arlen,
    M00_AXI_arlock,
    M00_AXI_arprot,
    M00_AXI_arqos,
    M00_AXI_arready,
    M00_AXI_arsize,
    M00_AXI_arvalid,
    M00_AXI_awaddr,
    M00_AXI_awburst,
    M00_AXI_awcache,
    M00_AXI_awid,
    M00_AXI_awlen,
    M00_AXI_awlock,
    M00_AXI_awprot,
    M00_AXI_awqos,
    M00_AXI_awready,
    M00_AXI_awsize,
    M00_AXI_awvalid,
    M00_AXI_bid,
    M00_AXI_bready,
    M00_AXI_bresp,
    M00_AXI_bvalid,
    M00_AXI_rdata,
    M00_AXI_rid,
    M00_AXI_rlast,
    M00_AXI_rready,
    M00_AXI_rresp,
    M00_AXI_rvalid,
    M00_AXI_wdata,
    M00_AXI_wlast,
    M00_AXI_wready,
    M00_AXI_wstrb,
    M00_AXI_wvalid,
    S00_ACLK,
    S00_ARESETN,
    S00_AXI_araddr,
    S00_AXI_arburst,
    S00_AXI_arcache,
    S00_AXI_arid,
    S00_AXI_arlen,
    S00_AXI_arlock,
    S00_AXI_arprot,
    S00_AXI_arqos,
    S00_AXI_arready,
    S00_AXI_arregion,
    S00_AXI_arsize,
    S00_AXI_arvalid,
    S00_AXI_awaddr,
    S00_AXI_awburst,
    S00_AXI_awcache,
    S00_AXI_awid,
    S00_AXI_awlen,
    S00_AXI_awlock,
    S00_AXI_awprot,
    S00_AXI_awqos,
    S00_AXI_awready,
    S00_AXI_awregion,
    S00_AXI_awsize,
    S00_AXI_awvalid,
    S00_AXI_bid,
    S00_AXI_bready,
    S00_AXI_bresp,
    S00_AXI_bvalid,
    S00_AXI_rdata,
    S00_AXI_rid,
    S00_AXI_rlast,
    S00_AXI_rready,
    S00_AXI_rresp,
    S00_AXI_rvalid,
    S00_AXI_wdata,
    S00_AXI_wlast,
    S00_AXI_wready,
    S00_AXI_wstrb,
    S00_AXI_wvalid,
    S01_ACLK,
    S01_ARESETN,
    S01_AXI_araddr,
    S01_AXI_arburst,
    S01_AXI_arcache,
    S01_AXI_arid,
    S01_AXI_arlen,
    S01_AXI_arlock,
    S01_AXI_arprot,
    S01_AXI_arqos,
    S01_AXI_arready,
    S01_AXI_arregion,
    S01_AXI_arsize,
    S01_AXI_arvalid,
    S01_AXI_awaddr,
    S01_AXI_awburst,
    S01_AXI_awcache,
    S01_AXI_awid,
    S01_AXI_awlen,
    S01_AXI_awlock,
    S01_AXI_awprot,
    S01_AXI_awqos,
    S01_AXI_awready,
    S01_AXI_awregion,
    S01_AXI_awsize,
    S01_AXI_awvalid,
    S01_AXI_bid,
    S01_AXI_bready,
    S01_AXI_bresp,
    S01_AXI_bvalid,
    S01_AXI_rdata,
    S01_AXI_rid,
    S01_AXI_rlast,
    S01_AXI_rready,
    S01_AXI_rresp,
    S01_AXI_rvalid,
    S01_AXI_wdata,
    S01_AXI_wlast,
    S01_AXI_wready,
    S01_AXI_wstrb,
    S01_AXI_wvalid,
    S02_ACLK,
    S02_ARESETN,
    S02_AXI_araddr,
    S02_AXI_arburst,
    S02_AXI_arcache,
    S02_AXI_arlen,
    S02_AXI_arlock,
    S02_AXI_arprot,
    S02_AXI_arqos,
    S02_AXI_arready,
    S02_AXI_arregion,
    S02_AXI_arsize,
    S02_AXI_arvalid,
    S02_AXI_awaddr,
    S02_AXI_awburst,
    S02_AXI_awcache,
    S02_AXI_awlen,
    S02_AXI_awlock,
    S02_AXI_awprot,
    S02_AXI_awqos,
    S02_AXI_awready,
    S02_AXI_awregion,
    S02_AXI_awsize,
    S02_AXI_awvalid,
    S02_AXI_bready,
    S02_AXI_bresp,
    S02_AXI_bvalid,
    S02_AXI_rdata,
    S02_AXI_rlast,
    S02_AXI_rready,
    S02_AXI_rresp,
    S02_AXI_rvalid,
    S02_AXI_wdata,
    S02_AXI_wlast,
    S02_AXI_wready,
    S02_AXI_wstrb,
    S02_AXI_wvalid,
    S03_ACLK,
    S03_ARESETN,
    S03_AXI_araddr,
    S03_AXI_arburst,
    S03_AXI_arcache,
    S03_AXI_arlen,
    S03_AXI_arlock,
    S03_AXI_arprot,
    S03_AXI_arqos,
    S03_AXI_arready,
    S03_AXI_arregion,
    S03_AXI_arsize,
    S03_AXI_arvalid,
    S03_AXI_awaddr,
    S03_AXI_awburst,
    S03_AXI_awcache,
    S03_AXI_awlen,
    S03_AXI_awlock,
    S03_AXI_awprot,
    S03_AXI_awqos,
    S03_AXI_awready,
    S03_AXI_awregion,
    S03_AXI_awsize,
    S03_AXI_awvalid,
    S03_AXI_bready,
    S03_AXI_bresp,
    S03_AXI_bvalid,
    S03_AXI_rdata,
    S03_AXI_rlast,
    S03_AXI_rready,
    S03_AXI_rresp,
    S03_AXI_rvalid,
    S03_AXI_wdata,
    S03_AXI_wlast,
    S03_AXI_wready,
    S03_AXI_wstrb,
    S03_AXI_wvalid);
  input ACLK;
  input ARESETN;
  input M00_ACLK;
  input M00_ARESETN;
  output [30:0]M00_AXI_araddr;
  output [1:0]M00_AXI_arburst;
  output [3:0]M00_AXI_arcache;
  output [5:0]M00_AXI_arid;
  output [7:0]M00_AXI_arlen;
  output [0:0]M00_AXI_arlock;
  output [2:0]M00_AXI_arprot;
  output [3:0]M00_AXI_arqos;
  input M00_AXI_arready;
  output [2:0]M00_AXI_arsize;
  output M00_AXI_arvalid;
  output [30:0]M00_AXI_awaddr;
  output [1:0]M00_AXI_awburst;
  output [3:0]M00_AXI_awcache;
  output [5:0]M00_AXI_awid;
  output [7:0]M00_AXI_awlen;
  output [0:0]M00_AXI_awlock;
  output [2:0]M00_AXI_awprot;
  output [3:0]M00_AXI_awqos;
  input M00_AXI_awready;
  output [2:0]M00_AXI_awsize;
  output M00_AXI_awvalid;
  input [7:0]M00_AXI_bid;
  output M00_AXI_bready;
  input [1:0]M00_AXI_bresp;
  input M00_AXI_bvalid;
  input [255:0]M00_AXI_rdata;
  input [7:0]M00_AXI_rid;
  input M00_AXI_rlast;
  output M00_AXI_rready;
  input [1:0]M00_AXI_rresp;
  input M00_AXI_rvalid;
  output [255:0]M00_AXI_wdata;
  output M00_AXI_wlast;
  input M00_AXI_wready;
  output [31:0]M00_AXI_wstrb;
  output M00_AXI_wvalid;
  input S00_ACLK;
  input S00_ARESETN;
  input [63:0]S00_AXI_araddr;
  input [1:0]S00_AXI_arburst;
  input [3:0]S00_AXI_arcache;
  input [3:0]S00_AXI_arid;
  input [7:0]S00_AXI_arlen;
  input [0:0]S00_AXI_arlock;
  input [2:0]S00_AXI_arprot;
  input [3:0]S00_AXI_arqos;
  output S00_AXI_arready;
  input [3:0]S00_AXI_arregion;
  input [2:0]S00_AXI_arsize;
  input S00_AXI_arvalid;
  input [63:0]S00_AXI_awaddr;
  input [1:0]S00_AXI_awburst;
  input [3:0]S00_AXI_awcache;
  input [3:0]S00_AXI_awid;
  input [7:0]S00_AXI_awlen;
  input [0:0]S00_AXI_awlock;
  input [2:0]S00_AXI_awprot;
  input [3:0]S00_AXI_awqos;
  output S00_AXI_awready;
  input [3:0]S00_AXI_awregion;
  input [2:0]S00_AXI_awsize;
  input S00_AXI_awvalid;
  output [3:0]S00_AXI_bid;
  input S00_AXI_bready;
  output [1:0]S00_AXI_bresp;
  output S00_AXI_bvalid;
  output [255:0]S00_AXI_rdata;
  output [3:0]S00_AXI_rid;
  output S00_AXI_rlast;
  input S00_AXI_rready;
  output [1:0]S00_AXI_rresp;
  output S00_AXI_rvalid;
  input [255:0]S00_AXI_wdata;
  input S00_AXI_wlast;
  output S00_AXI_wready;
  input [31:0]S00_AXI_wstrb;
  input S00_AXI_wvalid;
  input S01_ACLK;
  input S01_ARESETN;
  input [63:0]S01_AXI_araddr;
  input [1:0]S01_AXI_arburst;
  input [3:0]S01_AXI_arcache;
  input [3:0]S01_AXI_arid;
  input [7:0]S01_AXI_arlen;
  input [0:0]S01_AXI_arlock;
  input [2:0]S01_AXI_arprot;
  input [3:0]S01_AXI_arqos;
  output S01_AXI_arready;
  input [3:0]S01_AXI_arregion;
  input [2:0]S01_AXI_arsize;
  input S01_AXI_arvalid;
  input [63:0]S01_AXI_awaddr;
  input [1:0]S01_AXI_awburst;
  input [3:0]S01_AXI_awcache;
  input [3:0]S01_AXI_awid;
  input [7:0]S01_AXI_awlen;
  input [0:0]S01_AXI_awlock;
  input [2:0]S01_AXI_awprot;
  input [3:0]S01_AXI_awqos;
  output S01_AXI_awready;
  input [3:0]S01_AXI_awregion;
  input [2:0]S01_AXI_awsize;
  input S01_AXI_awvalid;
  output [3:0]S01_AXI_bid;
  input S01_AXI_bready;
  output [1:0]S01_AXI_bresp;
  output S01_AXI_bvalid;
  output [255:0]S01_AXI_rdata;
  output [3:0]S01_AXI_rid;
  output S01_AXI_rlast;
  input S01_AXI_rready;
  output [1:0]S01_AXI_rresp;
  output S01_AXI_rvalid;
  input [255:0]S01_AXI_wdata;
  input S01_AXI_wlast;
  output S01_AXI_wready;
  input [31:0]S01_AXI_wstrb;
  input S01_AXI_wvalid;
  input S02_ACLK;
  input S02_ARESETN;
  input [39:0]S02_AXI_araddr;
  input [1:0]S02_AXI_arburst;
  input [3:0]S02_AXI_arcache;
  input [7:0]S02_AXI_arlen;
  input [0:0]S02_AXI_arlock;
  input [2:0]S02_AXI_arprot;
  input [3:0]S02_AXI_arqos;
  output S02_AXI_arready;
  input [3:0]S02_AXI_arregion;
  input [2:0]S02_AXI_arsize;
  input S02_AXI_arvalid;
  input [39:0]S02_AXI_awaddr;
  input [1:0]S02_AXI_awburst;
  input [3:0]S02_AXI_awcache;
  input [7:0]S02_AXI_awlen;
  input [0:0]S02_AXI_awlock;
  input [2:0]S02_AXI_awprot;
  input [3:0]S02_AXI_awqos;
  output S02_AXI_awready;
  input [3:0]S02_AXI_awregion;
  input [2:0]S02_AXI_awsize;
  input S02_AXI_awvalid;
  input S02_AXI_bready;
  output [1:0]S02_AXI_bresp;
  output S02_AXI_bvalid;
  output [255:0]S02_AXI_rdata;
  output S02_AXI_rlast;
  input S02_AXI_rready;
  output [1:0]S02_AXI_rresp;
  output S02_AXI_rvalid;
  input [255:0]S02_AXI_wdata;
  input S02_AXI_wlast;
  output S02_AXI_wready;
  input [31:0]S02_AXI_wstrb;
  input S02_AXI_wvalid;
  input S03_ACLK;
  input S03_ARESETN;
  input [63:0]S03_AXI_araddr;
  input [1:0]S03_AXI_arburst;
  input [3:0]S03_AXI_arcache;
  input [7:0]S03_AXI_arlen;
  input [0:0]S03_AXI_arlock;
  input [2:0]S03_AXI_arprot;
  input [3:0]S03_AXI_arqos;
  output S03_AXI_arready;
  input [3:0]S03_AXI_arregion;
  input [2:0]S03_AXI_arsize;
  input S03_AXI_arvalid;
  input [63:0]S03_AXI_awaddr;
  input [1:0]S03_AXI_awburst;
  input [3:0]S03_AXI_awcache;
  input [7:0]S03_AXI_awlen;
  input [0:0]S03_AXI_awlock;
  input [2:0]S03_AXI_awprot;
  input [3:0]S03_AXI_awqos;
  output S03_AXI_awready;
  input [3:0]S03_AXI_awregion;
  input [2:0]S03_AXI_awsize;
  input S03_AXI_awvalid;
  input S03_AXI_bready;
  output [1:0]S03_AXI_bresp;
  output S03_AXI_bvalid;
  output [255:0]S03_AXI_rdata;
  output S03_AXI_rlast;
  input S03_AXI_rready;
  output [1:0]S03_AXI_rresp;
  output S03_AXI_rvalid;
  input [255:0]S03_AXI_wdata;
  input S03_AXI_wlast;
  output S03_AXI_wready;
  input [31:0]S03_AXI_wstrb;
  input S03_AXI_wvalid;

  wire M00_ACLK_1;
  wire M00_ARESETN_1;
  wire S00_ACLK_1;
  wire S00_ARESETN_1;
  wire S01_ACLK_1;
  wire S01_ARESETN_1;
  wire S02_ACLK_1;
  wire S02_ARESETN_1;
  wire S03_ACLK_1;
  wire S03_ARESETN_1;
  wire axi_interconnect_0_ACLK_net;
  wire axi_interconnect_0_ARESETN_net;
  wire [63:0]axi_interconnect_0_to_s00_couplers_ARADDR;
  wire [1:0]axi_interconnect_0_to_s00_couplers_ARBURST;
  wire [3:0]axi_interconnect_0_to_s00_couplers_ARCACHE;
  wire [3:0]axi_interconnect_0_to_s00_couplers_ARID;
  wire [7:0]axi_interconnect_0_to_s00_couplers_ARLEN;
  wire [0:0]axi_interconnect_0_to_s00_couplers_ARLOCK;
  wire [2:0]axi_interconnect_0_to_s00_couplers_ARPROT;
  wire [3:0]axi_interconnect_0_to_s00_couplers_ARQOS;
  wire axi_interconnect_0_to_s00_couplers_ARREADY;
  wire [3:0]axi_interconnect_0_to_s00_couplers_ARREGION;
  wire [2:0]axi_interconnect_0_to_s00_couplers_ARSIZE;
  wire axi_interconnect_0_to_s00_couplers_ARVALID;
  wire [63:0]axi_interconnect_0_to_s00_couplers_AWADDR;
  wire [1:0]axi_interconnect_0_to_s00_couplers_AWBURST;
  wire [3:0]axi_interconnect_0_to_s00_couplers_AWCACHE;
  wire [3:0]axi_interconnect_0_to_s00_couplers_AWID;
  wire [7:0]axi_interconnect_0_to_s00_couplers_AWLEN;
  wire [0:0]axi_interconnect_0_to_s00_couplers_AWLOCK;
  wire [2:0]axi_interconnect_0_to_s00_couplers_AWPROT;
  wire [3:0]axi_interconnect_0_to_s00_couplers_AWQOS;
  wire axi_interconnect_0_to_s00_couplers_AWREADY;
  wire [3:0]axi_interconnect_0_to_s00_couplers_AWREGION;
  wire [2:0]axi_interconnect_0_to_s00_couplers_AWSIZE;
  wire axi_interconnect_0_to_s00_couplers_AWVALID;
  wire [3:0]axi_interconnect_0_to_s00_couplers_BID;
  wire axi_interconnect_0_to_s00_couplers_BREADY;
  wire [1:0]axi_interconnect_0_to_s00_couplers_BRESP;
  wire axi_interconnect_0_to_s00_couplers_BVALID;
  wire [255:0]axi_interconnect_0_to_s00_couplers_RDATA;
  wire [3:0]axi_interconnect_0_to_s00_couplers_RID;
  wire axi_interconnect_0_to_s00_couplers_RLAST;
  wire axi_interconnect_0_to_s00_couplers_RREADY;
  wire [1:0]axi_interconnect_0_to_s00_couplers_RRESP;
  wire axi_interconnect_0_to_s00_couplers_RVALID;
  wire [255:0]axi_interconnect_0_to_s00_couplers_WDATA;
  wire axi_interconnect_0_to_s00_couplers_WLAST;
  wire axi_interconnect_0_to_s00_couplers_WREADY;
  wire [31:0]axi_interconnect_0_to_s00_couplers_WSTRB;
  wire axi_interconnect_0_to_s00_couplers_WVALID;
  wire [63:0]axi_interconnect_0_to_s01_couplers_ARADDR;
  wire [1:0]axi_interconnect_0_to_s01_couplers_ARBURST;
  wire [3:0]axi_interconnect_0_to_s01_couplers_ARCACHE;
  wire [3:0]axi_interconnect_0_to_s01_couplers_ARID;
  wire [7:0]axi_interconnect_0_to_s01_couplers_ARLEN;
  wire [0:0]axi_interconnect_0_to_s01_couplers_ARLOCK;
  wire [2:0]axi_interconnect_0_to_s01_couplers_ARPROT;
  wire [3:0]axi_interconnect_0_to_s01_couplers_ARQOS;
  wire axi_interconnect_0_to_s01_couplers_ARREADY;
  wire [3:0]axi_interconnect_0_to_s01_couplers_ARREGION;
  wire [2:0]axi_interconnect_0_to_s01_couplers_ARSIZE;
  wire axi_interconnect_0_to_s01_couplers_ARVALID;
  wire [63:0]axi_interconnect_0_to_s01_couplers_AWADDR;
  wire [1:0]axi_interconnect_0_to_s01_couplers_AWBURST;
  wire [3:0]axi_interconnect_0_to_s01_couplers_AWCACHE;
  wire [3:0]axi_interconnect_0_to_s01_couplers_AWID;
  wire [7:0]axi_interconnect_0_to_s01_couplers_AWLEN;
  wire [0:0]axi_interconnect_0_to_s01_couplers_AWLOCK;
  wire [2:0]axi_interconnect_0_to_s01_couplers_AWPROT;
  wire [3:0]axi_interconnect_0_to_s01_couplers_AWQOS;
  wire axi_interconnect_0_to_s01_couplers_AWREADY;
  wire [3:0]axi_interconnect_0_to_s01_couplers_AWREGION;
  wire [2:0]axi_interconnect_0_to_s01_couplers_AWSIZE;
  wire axi_interconnect_0_to_s01_couplers_AWVALID;
  wire [3:0]axi_interconnect_0_to_s01_couplers_BID;
  wire axi_interconnect_0_to_s01_couplers_BREADY;
  wire [1:0]axi_interconnect_0_to_s01_couplers_BRESP;
  wire axi_interconnect_0_to_s01_couplers_BVALID;
  wire [255:0]axi_interconnect_0_to_s01_couplers_RDATA;
  wire [3:0]axi_interconnect_0_to_s01_couplers_RID;
  wire axi_interconnect_0_to_s01_couplers_RLAST;
  wire axi_interconnect_0_to_s01_couplers_RREADY;
  wire [1:0]axi_interconnect_0_to_s01_couplers_RRESP;
  wire axi_interconnect_0_to_s01_couplers_RVALID;
  wire [255:0]axi_interconnect_0_to_s01_couplers_WDATA;
  wire axi_interconnect_0_to_s01_couplers_WLAST;
  wire axi_interconnect_0_to_s01_couplers_WREADY;
  wire [31:0]axi_interconnect_0_to_s01_couplers_WSTRB;
  wire axi_interconnect_0_to_s01_couplers_WVALID;
  wire [39:0]axi_interconnect_0_to_s02_couplers_ARADDR;
  wire [1:0]axi_interconnect_0_to_s02_couplers_ARBURST;
  wire [3:0]axi_interconnect_0_to_s02_couplers_ARCACHE;
  wire [7:0]axi_interconnect_0_to_s02_couplers_ARLEN;
  wire [0:0]axi_interconnect_0_to_s02_couplers_ARLOCK;
  wire [2:0]axi_interconnect_0_to_s02_couplers_ARPROT;
  wire [3:0]axi_interconnect_0_to_s02_couplers_ARQOS;
  wire axi_interconnect_0_to_s02_couplers_ARREADY;
  wire [3:0]axi_interconnect_0_to_s02_couplers_ARREGION;
  wire [2:0]axi_interconnect_0_to_s02_couplers_ARSIZE;
  wire axi_interconnect_0_to_s02_couplers_ARVALID;
  wire [39:0]axi_interconnect_0_to_s02_couplers_AWADDR;
  wire [1:0]axi_interconnect_0_to_s02_couplers_AWBURST;
  wire [3:0]axi_interconnect_0_to_s02_couplers_AWCACHE;
  wire [7:0]axi_interconnect_0_to_s02_couplers_AWLEN;
  wire [0:0]axi_interconnect_0_to_s02_couplers_AWLOCK;
  wire [2:0]axi_interconnect_0_to_s02_couplers_AWPROT;
  wire [3:0]axi_interconnect_0_to_s02_couplers_AWQOS;
  wire axi_interconnect_0_to_s02_couplers_AWREADY;
  wire [3:0]axi_interconnect_0_to_s02_couplers_AWREGION;
  wire [2:0]axi_interconnect_0_to_s02_couplers_AWSIZE;
  wire axi_interconnect_0_to_s02_couplers_AWVALID;
  wire axi_interconnect_0_to_s02_couplers_BREADY;
  wire [1:0]axi_interconnect_0_to_s02_couplers_BRESP;
  wire axi_interconnect_0_to_s02_couplers_BVALID;
  wire [255:0]axi_interconnect_0_to_s02_couplers_RDATA;
  wire axi_interconnect_0_to_s02_couplers_RLAST;
  wire axi_interconnect_0_to_s02_couplers_RREADY;
  wire [1:0]axi_interconnect_0_to_s02_couplers_RRESP;
  wire axi_interconnect_0_to_s02_couplers_RVALID;
  wire [255:0]axi_interconnect_0_to_s02_couplers_WDATA;
  wire axi_interconnect_0_to_s02_couplers_WLAST;
  wire axi_interconnect_0_to_s02_couplers_WREADY;
  wire [31:0]axi_interconnect_0_to_s02_couplers_WSTRB;
  wire axi_interconnect_0_to_s02_couplers_WVALID;
  wire [63:0]axi_interconnect_0_to_s03_couplers_ARADDR;
  wire [1:0]axi_interconnect_0_to_s03_couplers_ARBURST;
  wire [3:0]axi_interconnect_0_to_s03_couplers_ARCACHE;
  wire [7:0]axi_interconnect_0_to_s03_couplers_ARLEN;
  wire [0:0]axi_interconnect_0_to_s03_couplers_ARLOCK;
  wire [2:0]axi_interconnect_0_to_s03_couplers_ARPROT;
  wire [3:0]axi_interconnect_0_to_s03_couplers_ARQOS;
  wire axi_interconnect_0_to_s03_couplers_ARREADY;
  wire [3:0]axi_interconnect_0_to_s03_couplers_ARREGION;
  wire [2:0]axi_interconnect_0_to_s03_couplers_ARSIZE;
  wire axi_interconnect_0_to_s03_couplers_ARVALID;
  wire [63:0]axi_interconnect_0_to_s03_couplers_AWADDR;
  wire [1:0]axi_interconnect_0_to_s03_couplers_AWBURST;
  wire [3:0]axi_interconnect_0_to_s03_couplers_AWCACHE;
  wire [7:0]axi_interconnect_0_to_s03_couplers_AWLEN;
  wire [0:0]axi_interconnect_0_to_s03_couplers_AWLOCK;
  wire [2:0]axi_interconnect_0_to_s03_couplers_AWPROT;
  wire [3:0]axi_interconnect_0_to_s03_couplers_AWQOS;
  wire axi_interconnect_0_to_s03_couplers_AWREADY;
  wire [3:0]axi_interconnect_0_to_s03_couplers_AWREGION;
  wire [2:0]axi_interconnect_0_to_s03_couplers_AWSIZE;
  wire axi_interconnect_0_to_s03_couplers_AWVALID;
  wire axi_interconnect_0_to_s03_couplers_BREADY;
  wire [1:0]axi_interconnect_0_to_s03_couplers_BRESP;
  wire axi_interconnect_0_to_s03_couplers_BVALID;
  wire [255:0]axi_interconnect_0_to_s03_couplers_RDATA;
  wire axi_interconnect_0_to_s03_couplers_RLAST;
  wire axi_interconnect_0_to_s03_couplers_RREADY;
  wire [1:0]axi_interconnect_0_to_s03_couplers_RRESP;
  wire axi_interconnect_0_to_s03_couplers_RVALID;
  wire [255:0]axi_interconnect_0_to_s03_couplers_WDATA;
  wire axi_interconnect_0_to_s03_couplers_WLAST;
  wire axi_interconnect_0_to_s03_couplers_WREADY;
  wire [31:0]axi_interconnect_0_to_s03_couplers_WSTRB;
  wire axi_interconnect_0_to_s03_couplers_WVALID;
  wire [30:0]m00_couplers_to_axi_interconnect_0_ARADDR;
  wire [1:0]m00_couplers_to_axi_interconnect_0_ARBURST;
  wire [3:0]m00_couplers_to_axi_interconnect_0_ARCACHE;
  wire [5:0]m00_couplers_to_axi_interconnect_0_ARID;
  wire [7:0]m00_couplers_to_axi_interconnect_0_ARLEN;
  wire [0:0]m00_couplers_to_axi_interconnect_0_ARLOCK;
  wire [2:0]m00_couplers_to_axi_interconnect_0_ARPROT;
  wire [3:0]m00_couplers_to_axi_interconnect_0_ARQOS;
  wire m00_couplers_to_axi_interconnect_0_ARREADY;
  wire [2:0]m00_couplers_to_axi_interconnect_0_ARSIZE;
  wire m00_couplers_to_axi_interconnect_0_ARVALID;
  wire [30:0]m00_couplers_to_axi_interconnect_0_AWADDR;
  wire [1:0]m00_couplers_to_axi_interconnect_0_AWBURST;
  wire [3:0]m00_couplers_to_axi_interconnect_0_AWCACHE;
  wire [5:0]m00_couplers_to_axi_interconnect_0_AWID;
  wire [7:0]m00_couplers_to_axi_interconnect_0_AWLEN;
  wire [0:0]m00_couplers_to_axi_interconnect_0_AWLOCK;
  wire [2:0]m00_couplers_to_axi_interconnect_0_AWPROT;
  wire [3:0]m00_couplers_to_axi_interconnect_0_AWQOS;
  wire m00_couplers_to_axi_interconnect_0_AWREADY;
  wire [2:0]m00_couplers_to_axi_interconnect_0_AWSIZE;
  wire m00_couplers_to_axi_interconnect_0_AWVALID;
  wire [7:0]m00_couplers_to_axi_interconnect_0_BID;
  wire m00_couplers_to_axi_interconnect_0_BREADY;
  wire [1:0]m00_couplers_to_axi_interconnect_0_BRESP;
  wire m00_couplers_to_axi_interconnect_0_BVALID;
  wire [255:0]m00_couplers_to_axi_interconnect_0_RDATA;
  wire [7:0]m00_couplers_to_axi_interconnect_0_RID;
  wire m00_couplers_to_axi_interconnect_0_RLAST;
  wire m00_couplers_to_axi_interconnect_0_RREADY;
  wire [1:0]m00_couplers_to_axi_interconnect_0_RRESP;
  wire m00_couplers_to_axi_interconnect_0_RVALID;
  wire [255:0]m00_couplers_to_axi_interconnect_0_WDATA;
  wire m00_couplers_to_axi_interconnect_0_WLAST;
  wire m00_couplers_to_axi_interconnect_0_WREADY;
  wire [31:0]m00_couplers_to_axi_interconnect_0_WSTRB;
  wire m00_couplers_to_axi_interconnect_0_WVALID;
  wire [63:0]s00_couplers_to_xbar_ARADDR;
  wire [1:0]s00_couplers_to_xbar_ARBURST;
  wire [3:0]s00_couplers_to_xbar_ARCACHE;
  wire [3:0]s00_couplers_to_xbar_ARID;
  wire [7:0]s00_couplers_to_xbar_ARLEN;
  wire [0:0]s00_couplers_to_xbar_ARLOCK;
  wire [2:0]s00_couplers_to_xbar_ARPROT;
  wire [3:0]s00_couplers_to_xbar_ARQOS;
  wire [0:0]s00_couplers_to_xbar_ARREADY;
  wire [2:0]s00_couplers_to_xbar_ARSIZE;
  wire s00_couplers_to_xbar_ARVALID;
  wire [63:0]s00_couplers_to_xbar_AWADDR;
  wire [1:0]s00_couplers_to_xbar_AWBURST;
  wire [3:0]s00_couplers_to_xbar_AWCACHE;
  wire [3:0]s00_couplers_to_xbar_AWID;
  wire [7:0]s00_couplers_to_xbar_AWLEN;
  wire [0:0]s00_couplers_to_xbar_AWLOCK;
  wire [2:0]s00_couplers_to_xbar_AWPROT;
  wire [3:0]s00_couplers_to_xbar_AWQOS;
  wire [0:0]s00_couplers_to_xbar_AWREADY;
  wire [2:0]s00_couplers_to_xbar_AWSIZE;
  wire s00_couplers_to_xbar_AWVALID;
  wire [5:0]s00_couplers_to_xbar_BID;
  wire s00_couplers_to_xbar_BREADY;
  wire [1:0]s00_couplers_to_xbar_BRESP;
  wire [0:0]s00_couplers_to_xbar_BVALID;
  wire [255:0]s00_couplers_to_xbar_RDATA;
  wire [5:0]s00_couplers_to_xbar_RID;
  wire [0:0]s00_couplers_to_xbar_RLAST;
  wire s00_couplers_to_xbar_RREADY;
  wire [1:0]s00_couplers_to_xbar_RRESP;
  wire [0:0]s00_couplers_to_xbar_RVALID;
  wire [255:0]s00_couplers_to_xbar_WDATA;
  wire s00_couplers_to_xbar_WLAST;
  wire [0:0]s00_couplers_to_xbar_WREADY;
  wire [31:0]s00_couplers_to_xbar_WSTRB;
  wire s00_couplers_to_xbar_WVALID;
  wire [63:0]s01_couplers_to_xbar_ARADDR;
  wire [1:0]s01_couplers_to_xbar_ARBURST;
  wire [3:0]s01_couplers_to_xbar_ARCACHE;
  wire [3:0]s01_couplers_to_xbar_ARID;
  wire [7:0]s01_couplers_to_xbar_ARLEN;
  wire [0:0]s01_couplers_to_xbar_ARLOCK;
  wire [2:0]s01_couplers_to_xbar_ARPROT;
  wire [3:0]s01_couplers_to_xbar_ARQOS;
  wire [1:1]s01_couplers_to_xbar_ARREADY;
  wire [2:0]s01_couplers_to_xbar_ARSIZE;
  wire s01_couplers_to_xbar_ARVALID;
  wire [63:0]s01_couplers_to_xbar_AWADDR;
  wire [1:0]s01_couplers_to_xbar_AWBURST;
  wire [3:0]s01_couplers_to_xbar_AWCACHE;
  wire [3:0]s01_couplers_to_xbar_AWID;
  wire [7:0]s01_couplers_to_xbar_AWLEN;
  wire [0:0]s01_couplers_to_xbar_AWLOCK;
  wire [2:0]s01_couplers_to_xbar_AWPROT;
  wire [3:0]s01_couplers_to_xbar_AWQOS;
  wire [1:1]s01_couplers_to_xbar_AWREADY;
  wire [2:0]s01_couplers_to_xbar_AWSIZE;
  wire s01_couplers_to_xbar_AWVALID;
  wire [11:6]s01_couplers_to_xbar_BID;
  wire s01_couplers_to_xbar_BREADY;
  wire [3:2]s01_couplers_to_xbar_BRESP;
  wire [1:1]s01_couplers_to_xbar_BVALID;
  wire [511:256]s01_couplers_to_xbar_RDATA;
  wire [11:6]s01_couplers_to_xbar_RID;
  wire [1:1]s01_couplers_to_xbar_RLAST;
  wire s01_couplers_to_xbar_RREADY;
  wire [3:2]s01_couplers_to_xbar_RRESP;
  wire [1:1]s01_couplers_to_xbar_RVALID;
  wire [255:0]s01_couplers_to_xbar_WDATA;
  wire s01_couplers_to_xbar_WLAST;
  wire [1:1]s01_couplers_to_xbar_WREADY;
  wire [31:0]s01_couplers_to_xbar_WSTRB;
  wire s01_couplers_to_xbar_WVALID;
  wire [39:0]s02_couplers_to_xbar_ARADDR;
  wire [1:0]s02_couplers_to_xbar_ARBURST;
  wire [3:0]s02_couplers_to_xbar_ARCACHE;
  wire [7:0]s02_couplers_to_xbar_ARLEN;
  wire [0:0]s02_couplers_to_xbar_ARLOCK;
  wire [2:0]s02_couplers_to_xbar_ARPROT;
  wire [3:0]s02_couplers_to_xbar_ARQOS;
  wire [2:2]s02_couplers_to_xbar_ARREADY;
  wire [2:0]s02_couplers_to_xbar_ARSIZE;
  wire s02_couplers_to_xbar_ARVALID;
  wire [39:0]s02_couplers_to_xbar_AWADDR;
  wire [1:0]s02_couplers_to_xbar_AWBURST;
  wire [3:0]s02_couplers_to_xbar_AWCACHE;
  wire [7:0]s02_couplers_to_xbar_AWLEN;
  wire [0:0]s02_couplers_to_xbar_AWLOCK;
  wire [2:0]s02_couplers_to_xbar_AWPROT;
  wire [3:0]s02_couplers_to_xbar_AWQOS;
  wire [2:2]s02_couplers_to_xbar_AWREADY;
  wire [2:0]s02_couplers_to_xbar_AWSIZE;
  wire s02_couplers_to_xbar_AWVALID;
  wire s02_couplers_to_xbar_BREADY;
  wire [5:4]s02_couplers_to_xbar_BRESP;
  wire [2:2]s02_couplers_to_xbar_BVALID;
  wire [767:512]s02_couplers_to_xbar_RDATA;
  wire [2:2]s02_couplers_to_xbar_RLAST;
  wire s02_couplers_to_xbar_RREADY;
  wire [5:4]s02_couplers_to_xbar_RRESP;
  wire [2:2]s02_couplers_to_xbar_RVALID;
  wire [255:0]s02_couplers_to_xbar_WDATA;
  wire s02_couplers_to_xbar_WLAST;
  wire [2:2]s02_couplers_to_xbar_WREADY;
  wire [31:0]s02_couplers_to_xbar_WSTRB;
  wire s02_couplers_to_xbar_WVALID;
  wire [63:0]s03_couplers_to_xbar_ARADDR;
  wire [1:0]s03_couplers_to_xbar_ARBURST;
  wire [3:0]s03_couplers_to_xbar_ARCACHE;
  wire [7:0]s03_couplers_to_xbar_ARLEN;
  wire [0:0]s03_couplers_to_xbar_ARLOCK;
  wire [2:0]s03_couplers_to_xbar_ARPROT;
  wire [3:0]s03_couplers_to_xbar_ARQOS;
  wire [3:3]s03_couplers_to_xbar_ARREADY;
  wire [2:0]s03_couplers_to_xbar_ARSIZE;
  wire s03_couplers_to_xbar_ARVALID;
  wire [63:0]s03_couplers_to_xbar_AWADDR;
  wire [1:0]s03_couplers_to_xbar_AWBURST;
  wire [3:0]s03_couplers_to_xbar_AWCACHE;
  wire [7:0]s03_couplers_to_xbar_AWLEN;
  wire [0:0]s03_couplers_to_xbar_AWLOCK;
  wire [2:0]s03_couplers_to_xbar_AWPROT;
  wire [3:0]s03_couplers_to_xbar_AWQOS;
  wire [3:3]s03_couplers_to_xbar_AWREADY;
  wire [2:0]s03_couplers_to_xbar_AWSIZE;
  wire s03_couplers_to_xbar_AWVALID;
  wire s03_couplers_to_xbar_BREADY;
  wire [7:6]s03_couplers_to_xbar_BRESP;
  wire [3:3]s03_couplers_to_xbar_BVALID;
  wire [1023:768]s03_couplers_to_xbar_RDATA;
  wire [3:3]s03_couplers_to_xbar_RLAST;
  wire s03_couplers_to_xbar_RREADY;
  wire [7:6]s03_couplers_to_xbar_RRESP;
  wire [3:3]s03_couplers_to_xbar_RVALID;
  wire [255:0]s03_couplers_to_xbar_WDATA;
  wire s03_couplers_to_xbar_WLAST;
  wire [3:3]s03_couplers_to_xbar_WREADY;
  wire [31:0]s03_couplers_to_xbar_WSTRB;
  wire s03_couplers_to_xbar_WVALID;
  wire [63:0]xbar_to_m00_couplers_ARADDR;
  wire [1:0]xbar_to_m00_couplers_ARBURST;
  wire [3:0]xbar_to_m00_couplers_ARCACHE;
  wire [5:0]xbar_to_m00_couplers_ARID;
  wire [7:0]xbar_to_m00_couplers_ARLEN;
  wire [0:0]xbar_to_m00_couplers_ARLOCK;
  wire [2:0]xbar_to_m00_couplers_ARPROT;
  wire [3:0]xbar_to_m00_couplers_ARQOS;
  wire xbar_to_m00_couplers_ARREADY;
  wire [3:0]xbar_to_m00_couplers_ARREGION;
  wire [2:0]xbar_to_m00_couplers_ARSIZE;
  wire [0:0]xbar_to_m00_couplers_ARVALID;
  wire [63:0]xbar_to_m00_couplers_AWADDR;
  wire [1:0]xbar_to_m00_couplers_AWBURST;
  wire [3:0]xbar_to_m00_couplers_AWCACHE;
  wire [5:0]xbar_to_m00_couplers_AWID;
  wire [7:0]xbar_to_m00_couplers_AWLEN;
  wire [0:0]xbar_to_m00_couplers_AWLOCK;
  wire [2:0]xbar_to_m00_couplers_AWPROT;
  wire [3:0]xbar_to_m00_couplers_AWQOS;
  wire xbar_to_m00_couplers_AWREADY;
  wire [3:0]xbar_to_m00_couplers_AWREGION;
  wire [2:0]xbar_to_m00_couplers_AWSIZE;
  wire [0:0]xbar_to_m00_couplers_AWVALID;
  wire [5:0]xbar_to_m00_couplers_BID;
  wire [0:0]xbar_to_m00_couplers_BREADY;
  wire [1:0]xbar_to_m00_couplers_BRESP;
  wire xbar_to_m00_couplers_BVALID;
  wire [255:0]xbar_to_m00_couplers_RDATA;
  wire [5:0]xbar_to_m00_couplers_RID;
  wire xbar_to_m00_couplers_RLAST;
  wire [0:0]xbar_to_m00_couplers_RREADY;
  wire [1:0]xbar_to_m00_couplers_RRESP;
  wire xbar_to_m00_couplers_RVALID;
  wire [255:0]xbar_to_m00_couplers_WDATA;
  wire [0:0]xbar_to_m00_couplers_WLAST;
  wire xbar_to_m00_couplers_WREADY;
  wire [31:0]xbar_to_m00_couplers_WSTRB;
  wire [0:0]xbar_to_m00_couplers_WVALID;

  assign M00_ACLK_1 = M00_ACLK;
  assign M00_ARESETN_1 = M00_ARESETN;
  assign M00_AXI_araddr[30:0] = m00_couplers_to_axi_interconnect_0_ARADDR;
  assign M00_AXI_arburst[1:0] = m00_couplers_to_axi_interconnect_0_ARBURST;
  assign M00_AXI_arcache[3:0] = m00_couplers_to_axi_interconnect_0_ARCACHE;
  assign M00_AXI_arid[5:0] = m00_couplers_to_axi_interconnect_0_ARID;
  assign M00_AXI_arlen[7:0] = m00_couplers_to_axi_interconnect_0_ARLEN;
  assign M00_AXI_arlock[0] = m00_couplers_to_axi_interconnect_0_ARLOCK;
  assign M00_AXI_arprot[2:0] = m00_couplers_to_axi_interconnect_0_ARPROT;
  assign M00_AXI_arqos[3:0] = m00_couplers_to_axi_interconnect_0_ARQOS;
  assign M00_AXI_arsize[2:0] = m00_couplers_to_axi_interconnect_0_ARSIZE;
  assign M00_AXI_arvalid = m00_couplers_to_axi_interconnect_0_ARVALID;
  assign M00_AXI_awaddr[30:0] = m00_couplers_to_axi_interconnect_0_AWADDR;
  assign M00_AXI_awburst[1:0] = m00_couplers_to_axi_interconnect_0_AWBURST;
  assign M00_AXI_awcache[3:0] = m00_couplers_to_axi_interconnect_0_AWCACHE;
  assign M00_AXI_awid[5:0] = m00_couplers_to_axi_interconnect_0_AWID;
  assign M00_AXI_awlen[7:0] = m00_couplers_to_axi_interconnect_0_AWLEN;
  assign M00_AXI_awlock[0] = m00_couplers_to_axi_interconnect_0_AWLOCK;
  assign M00_AXI_awprot[2:0] = m00_couplers_to_axi_interconnect_0_AWPROT;
  assign M00_AXI_awqos[3:0] = m00_couplers_to_axi_interconnect_0_AWQOS;
  assign M00_AXI_awsize[2:0] = m00_couplers_to_axi_interconnect_0_AWSIZE;
  assign M00_AXI_awvalid = m00_couplers_to_axi_interconnect_0_AWVALID;
  assign M00_AXI_bready = m00_couplers_to_axi_interconnect_0_BREADY;
  assign M00_AXI_rready = m00_couplers_to_axi_interconnect_0_RREADY;
  assign M00_AXI_wdata[255:0] = m00_couplers_to_axi_interconnect_0_WDATA;
  assign M00_AXI_wlast = m00_couplers_to_axi_interconnect_0_WLAST;
  assign M00_AXI_wstrb[31:0] = m00_couplers_to_axi_interconnect_0_WSTRB;
  assign M00_AXI_wvalid = m00_couplers_to_axi_interconnect_0_WVALID;
  assign S00_ACLK_1 = S00_ACLK;
  assign S00_ARESETN_1 = S00_ARESETN;
  assign S00_AXI_arready = axi_interconnect_0_to_s00_couplers_ARREADY;
  assign S00_AXI_awready = axi_interconnect_0_to_s00_couplers_AWREADY;
  assign S00_AXI_bid[3:0] = axi_interconnect_0_to_s00_couplers_BID;
  assign S00_AXI_bresp[1:0] = axi_interconnect_0_to_s00_couplers_BRESP;
  assign S00_AXI_bvalid = axi_interconnect_0_to_s00_couplers_BVALID;
  assign S00_AXI_rdata[255:0] = axi_interconnect_0_to_s00_couplers_RDATA;
  assign S00_AXI_rid[3:0] = axi_interconnect_0_to_s00_couplers_RID;
  assign S00_AXI_rlast = axi_interconnect_0_to_s00_couplers_RLAST;
  assign S00_AXI_rresp[1:0] = axi_interconnect_0_to_s00_couplers_RRESP;
  assign S00_AXI_rvalid = axi_interconnect_0_to_s00_couplers_RVALID;
  assign S00_AXI_wready = axi_interconnect_0_to_s00_couplers_WREADY;
  assign S01_ACLK_1 = S01_ACLK;
  assign S01_ARESETN_1 = S01_ARESETN;
  assign S01_AXI_arready = axi_interconnect_0_to_s01_couplers_ARREADY;
  assign S01_AXI_awready = axi_interconnect_0_to_s01_couplers_AWREADY;
  assign S01_AXI_bid[3:0] = axi_interconnect_0_to_s01_couplers_BID;
  assign S01_AXI_bresp[1:0] = axi_interconnect_0_to_s01_couplers_BRESP;
  assign S01_AXI_bvalid = axi_interconnect_0_to_s01_couplers_BVALID;
  assign S01_AXI_rdata[255:0] = axi_interconnect_0_to_s01_couplers_RDATA;
  assign S01_AXI_rid[3:0] = axi_interconnect_0_to_s01_couplers_RID;
  assign S01_AXI_rlast = axi_interconnect_0_to_s01_couplers_RLAST;
  assign S01_AXI_rresp[1:0] = axi_interconnect_0_to_s01_couplers_RRESP;
  assign S01_AXI_rvalid = axi_interconnect_0_to_s01_couplers_RVALID;
  assign S01_AXI_wready = axi_interconnect_0_to_s01_couplers_WREADY;
  assign S02_ACLK_1 = S02_ACLK;
  assign S02_ARESETN_1 = S02_ARESETN;
  assign S02_AXI_arready = axi_interconnect_0_to_s02_couplers_ARREADY;
  assign S02_AXI_awready = axi_interconnect_0_to_s02_couplers_AWREADY;
  assign S02_AXI_bresp[1:0] = axi_interconnect_0_to_s02_couplers_BRESP;
  assign S02_AXI_bvalid = axi_interconnect_0_to_s02_couplers_BVALID;
  assign S02_AXI_rdata[255:0] = axi_interconnect_0_to_s02_couplers_RDATA;
  assign S02_AXI_rlast = axi_interconnect_0_to_s02_couplers_RLAST;
  assign S02_AXI_rresp[1:0] = axi_interconnect_0_to_s02_couplers_RRESP;
  assign S02_AXI_rvalid = axi_interconnect_0_to_s02_couplers_RVALID;
  assign S02_AXI_wready = axi_interconnect_0_to_s02_couplers_WREADY;
  assign S03_ACLK_1 = S03_ACLK;
  assign S03_ARESETN_1 = S03_ARESETN;
  assign S03_AXI_arready = axi_interconnect_0_to_s03_couplers_ARREADY;
  assign S03_AXI_awready = axi_interconnect_0_to_s03_couplers_AWREADY;
  assign S03_AXI_bresp[1:0] = axi_interconnect_0_to_s03_couplers_BRESP;
  assign S03_AXI_bvalid = axi_interconnect_0_to_s03_couplers_BVALID;
  assign S03_AXI_rdata[255:0] = axi_interconnect_0_to_s03_couplers_RDATA;
  assign S03_AXI_rlast = axi_interconnect_0_to_s03_couplers_RLAST;
  assign S03_AXI_rresp[1:0] = axi_interconnect_0_to_s03_couplers_RRESP;
  assign S03_AXI_rvalid = axi_interconnect_0_to_s03_couplers_RVALID;
  assign S03_AXI_wready = axi_interconnect_0_to_s03_couplers_WREADY;
  assign axi_interconnect_0_ACLK_net = ACLK;
  assign axi_interconnect_0_ARESETN_net = ARESETN;
  assign axi_interconnect_0_to_s00_couplers_ARADDR = S00_AXI_araddr[63:0];
  assign axi_interconnect_0_to_s00_couplers_ARBURST = S00_AXI_arburst[1:0];
  assign axi_interconnect_0_to_s00_couplers_ARCACHE = S00_AXI_arcache[3:0];
  assign axi_interconnect_0_to_s00_couplers_ARID = S00_AXI_arid[3:0];
  assign axi_interconnect_0_to_s00_couplers_ARLEN = S00_AXI_arlen[7:0];
  assign axi_interconnect_0_to_s00_couplers_ARLOCK = S00_AXI_arlock[0];
  assign axi_interconnect_0_to_s00_couplers_ARPROT = S00_AXI_arprot[2:0];
  assign axi_interconnect_0_to_s00_couplers_ARQOS = S00_AXI_arqos[3:0];
  assign axi_interconnect_0_to_s00_couplers_ARREGION = S00_AXI_arregion[3:0];
  assign axi_interconnect_0_to_s00_couplers_ARSIZE = S00_AXI_arsize[2:0];
  assign axi_interconnect_0_to_s00_couplers_ARVALID = S00_AXI_arvalid;
  assign axi_interconnect_0_to_s00_couplers_AWADDR = S00_AXI_awaddr[63:0];
  assign axi_interconnect_0_to_s00_couplers_AWBURST = S00_AXI_awburst[1:0];
  assign axi_interconnect_0_to_s00_couplers_AWCACHE = S00_AXI_awcache[3:0];
  assign axi_interconnect_0_to_s00_couplers_AWID = S00_AXI_awid[3:0];
  assign axi_interconnect_0_to_s00_couplers_AWLEN = S00_AXI_awlen[7:0];
  assign axi_interconnect_0_to_s00_couplers_AWLOCK = S00_AXI_awlock[0];
  assign axi_interconnect_0_to_s00_couplers_AWPROT = S00_AXI_awprot[2:0];
  assign axi_interconnect_0_to_s00_couplers_AWQOS = S00_AXI_awqos[3:0];
  assign axi_interconnect_0_to_s00_couplers_AWREGION = S00_AXI_awregion[3:0];
  assign axi_interconnect_0_to_s00_couplers_AWSIZE = S00_AXI_awsize[2:0];
  assign axi_interconnect_0_to_s00_couplers_AWVALID = S00_AXI_awvalid;
  assign axi_interconnect_0_to_s00_couplers_BREADY = S00_AXI_bready;
  assign axi_interconnect_0_to_s00_couplers_RREADY = S00_AXI_rready;
  assign axi_interconnect_0_to_s00_couplers_WDATA = S00_AXI_wdata[255:0];
  assign axi_interconnect_0_to_s00_couplers_WLAST = S00_AXI_wlast;
  assign axi_interconnect_0_to_s00_couplers_WSTRB = S00_AXI_wstrb[31:0];
  assign axi_interconnect_0_to_s00_couplers_WVALID = S00_AXI_wvalid;
  assign axi_interconnect_0_to_s01_couplers_ARADDR = S01_AXI_araddr[63:0];
  assign axi_interconnect_0_to_s01_couplers_ARBURST = S01_AXI_arburst[1:0];
  assign axi_interconnect_0_to_s01_couplers_ARCACHE = S01_AXI_arcache[3:0];
  assign axi_interconnect_0_to_s01_couplers_ARID = S01_AXI_arid[3:0];
  assign axi_interconnect_0_to_s01_couplers_ARLEN = S01_AXI_arlen[7:0];
  assign axi_interconnect_0_to_s01_couplers_ARLOCK = S01_AXI_arlock[0];
  assign axi_interconnect_0_to_s01_couplers_ARPROT = S01_AXI_arprot[2:0];
  assign axi_interconnect_0_to_s01_couplers_ARQOS = S01_AXI_arqos[3:0];
  assign axi_interconnect_0_to_s01_couplers_ARREGION = S01_AXI_arregion[3:0];
  assign axi_interconnect_0_to_s01_couplers_ARSIZE = S01_AXI_arsize[2:0];
  assign axi_interconnect_0_to_s01_couplers_ARVALID = S01_AXI_arvalid;
  assign axi_interconnect_0_to_s01_couplers_AWADDR = S01_AXI_awaddr[63:0];
  assign axi_interconnect_0_to_s01_couplers_AWBURST = S01_AXI_awburst[1:0];
  assign axi_interconnect_0_to_s01_couplers_AWCACHE = S01_AXI_awcache[3:0];
  assign axi_interconnect_0_to_s01_couplers_AWID = S01_AXI_awid[3:0];
  assign axi_interconnect_0_to_s01_couplers_AWLEN = S01_AXI_awlen[7:0];
  assign axi_interconnect_0_to_s01_couplers_AWLOCK = S01_AXI_awlock[0];
  assign axi_interconnect_0_to_s01_couplers_AWPROT = S01_AXI_awprot[2:0];
  assign axi_interconnect_0_to_s01_couplers_AWQOS = S01_AXI_awqos[3:0];
  assign axi_interconnect_0_to_s01_couplers_AWREGION = S01_AXI_awregion[3:0];
  assign axi_interconnect_0_to_s01_couplers_AWSIZE = S01_AXI_awsize[2:0];
  assign axi_interconnect_0_to_s01_couplers_AWVALID = S01_AXI_awvalid;
  assign axi_interconnect_0_to_s01_couplers_BREADY = S01_AXI_bready;
  assign axi_interconnect_0_to_s01_couplers_RREADY = S01_AXI_rready;
  assign axi_interconnect_0_to_s01_couplers_WDATA = S01_AXI_wdata[255:0];
  assign axi_interconnect_0_to_s01_couplers_WLAST = S01_AXI_wlast;
  assign axi_interconnect_0_to_s01_couplers_WSTRB = S01_AXI_wstrb[31:0];
  assign axi_interconnect_0_to_s01_couplers_WVALID = S01_AXI_wvalid;
  assign axi_interconnect_0_to_s02_couplers_ARADDR = S02_AXI_araddr[39:0];
  assign axi_interconnect_0_to_s02_couplers_ARBURST = S02_AXI_arburst[1:0];
  assign axi_interconnect_0_to_s02_couplers_ARCACHE = S02_AXI_arcache[3:0];
  assign axi_interconnect_0_to_s02_couplers_ARLEN = S02_AXI_arlen[7:0];
  assign axi_interconnect_0_to_s02_couplers_ARLOCK = S02_AXI_arlock[0];
  assign axi_interconnect_0_to_s02_couplers_ARPROT = S02_AXI_arprot[2:0];
  assign axi_interconnect_0_to_s02_couplers_ARQOS = S02_AXI_arqos[3:0];
  assign axi_interconnect_0_to_s02_couplers_ARREGION = S02_AXI_arregion[3:0];
  assign axi_interconnect_0_to_s02_couplers_ARSIZE = S02_AXI_arsize[2:0];
  assign axi_interconnect_0_to_s02_couplers_ARVALID = S02_AXI_arvalid;
  assign axi_interconnect_0_to_s02_couplers_AWADDR = S02_AXI_awaddr[39:0];
  assign axi_interconnect_0_to_s02_couplers_AWBURST = S02_AXI_awburst[1:0];
  assign axi_interconnect_0_to_s02_couplers_AWCACHE = S02_AXI_awcache[3:0];
  assign axi_interconnect_0_to_s02_couplers_AWLEN = S02_AXI_awlen[7:0];
  assign axi_interconnect_0_to_s02_couplers_AWLOCK = S02_AXI_awlock[0];
  assign axi_interconnect_0_to_s02_couplers_AWPROT = S02_AXI_awprot[2:0];
  assign axi_interconnect_0_to_s02_couplers_AWQOS = S02_AXI_awqos[3:0];
  assign axi_interconnect_0_to_s02_couplers_AWREGION = S02_AXI_awregion[3:0];
  assign axi_interconnect_0_to_s02_couplers_AWSIZE = S02_AXI_awsize[2:0];
  assign axi_interconnect_0_to_s02_couplers_AWVALID = S02_AXI_awvalid;
  assign axi_interconnect_0_to_s02_couplers_BREADY = S02_AXI_bready;
  assign axi_interconnect_0_to_s02_couplers_RREADY = S02_AXI_rready;
  assign axi_interconnect_0_to_s02_couplers_WDATA = S02_AXI_wdata[255:0];
  assign axi_interconnect_0_to_s02_couplers_WLAST = S02_AXI_wlast;
  assign axi_interconnect_0_to_s02_couplers_WSTRB = S02_AXI_wstrb[31:0];
  assign axi_interconnect_0_to_s02_couplers_WVALID = S02_AXI_wvalid;
  assign axi_interconnect_0_to_s03_couplers_ARADDR = S03_AXI_araddr[63:0];
  assign axi_interconnect_0_to_s03_couplers_ARBURST = S03_AXI_arburst[1:0];
  assign axi_interconnect_0_to_s03_couplers_ARCACHE = S03_AXI_arcache[3:0];
  assign axi_interconnect_0_to_s03_couplers_ARLEN = S03_AXI_arlen[7:0];
  assign axi_interconnect_0_to_s03_couplers_ARLOCK = S03_AXI_arlock[0];
  assign axi_interconnect_0_to_s03_couplers_ARPROT = S03_AXI_arprot[2:0];
  assign axi_interconnect_0_to_s03_couplers_ARQOS = S03_AXI_arqos[3:0];
  assign axi_interconnect_0_to_s03_couplers_ARREGION = S03_AXI_arregion[3:0];
  assign axi_interconnect_0_to_s03_couplers_ARSIZE = S03_AXI_arsize[2:0];
  assign axi_interconnect_0_to_s03_couplers_ARVALID = S03_AXI_arvalid;
  assign axi_interconnect_0_to_s03_couplers_AWADDR = S03_AXI_awaddr[63:0];
  assign axi_interconnect_0_to_s03_couplers_AWBURST = S03_AXI_awburst[1:0];
  assign axi_interconnect_0_to_s03_couplers_AWCACHE = S03_AXI_awcache[3:0];
  assign axi_interconnect_0_to_s03_couplers_AWLEN = S03_AXI_awlen[7:0];
  assign axi_interconnect_0_to_s03_couplers_AWLOCK = S03_AXI_awlock[0];
  assign axi_interconnect_0_to_s03_couplers_AWPROT = S03_AXI_awprot[2:0];
  assign axi_interconnect_0_to_s03_couplers_AWQOS = S03_AXI_awqos[3:0];
  assign axi_interconnect_0_to_s03_couplers_AWREGION = S03_AXI_awregion[3:0];
  assign axi_interconnect_0_to_s03_couplers_AWSIZE = S03_AXI_awsize[2:0];
  assign axi_interconnect_0_to_s03_couplers_AWVALID = S03_AXI_awvalid;
  assign axi_interconnect_0_to_s03_couplers_BREADY = S03_AXI_bready;
  assign axi_interconnect_0_to_s03_couplers_RREADY = S03_AXI_rready;
  assign axi_interconnect_0_to_s03_couplers_WDATA = S03_AXI_wdata[255:0];
  assign axi_interconnect_0_to_s03_couplers_WLAST = S03_AXI_wlast;
  assign axi_interconnect_0_to_s03_couplers_WSTRB = S03_AXI_wstrb[31:0];
  assign axi_interconnect_0_to_s03_couplers_WVALID = S03_AXI_wvalid;
  assign m00_couplers_to_axi_interconnect_0_ARREADY = M00_AXI_arready;
  assign m00_couplers_to_axi_interconnect_0_AWREADY = M00_AXI_awready;
  assign m00_couplers_to_axi_interconnect_0_BID = M00_AXI_bid[7:0];
  assign m00_couplers_to_axi_interconnect_0_BRESP = M00_AXI_bresp[1:0];
  assign m00_couplers_to_axi_interconnect_0_BVALID = M00_AXI_bvalid;
  assign m00_couplers_to_axi_interconnect_0_RDATA = M00_AXI_rdata[255:0];
  assign m00_couplers_to_axi_interconnect_0_RID = M00_AXI_rid[7:0];
  assign m00_couplers_to_axi_interconnect_0_RLAST = M00_AXI_rlast;
  assign m00_couplers_to_axi_interconnect_0_RRESP = M00_AXI_rresp[1:0];
  assign m00_couplers_to_axi_interconnect_0_RVALID = M00_AXI_rvalid;
  assign m00_couplers_to_axi_interconnect_0_WREADY = M00_AXI_wready;
  m00_couplers_imp_1C6WDRB m00_couplers
       (.M_ACLK(M00_ACLK_1),
        .M_ARESETN(M00_ARESETN_1),
        .M_AXI_araddr(m00_couplers_to_axi_interconnect_0_ARADDR),
        .M_AXI_arburst(m00_couplers_to_axi_interconnect_0_ARBURST),
        .M_AXI_arcache(m00_couplers_to_axi_interconnect_0_ARCACHE),
        .M_AXI_arid(m00_couplers_to_axi_interconnect_0_ARID),
        .M_AXI_arlen(m00_couplers_to_axi_interconnect_0_ARLEN),
        .M_AXI_arlock(m00_couplers_to_axi_interconnect_0_ARLOCK),
        .M_AXI_arprot(m00_couplers_to_axi_interconnect_0_ARPROT),
        .M_AXI_arqos(m00_couplers_to_axi_interconnect_0_ARQOS),
        .M_AXI_arready(m00_couplers_to_axi_interconnect_0_ARREADY),
        .M_AXI_arsize(m00_couplers_to_axi_interconnect_0_ARSIZE),
        .M_AXI_arvalid(m00_couplers_to_axi_interconnect_0_ARVALID),
        .M_AXI_awaddr(m00_couplers_to_axi_interconnect_0_AWADDR),
        .M_AXI_awburst(m00_couplers_to_axi_interconnect_0_AWBURST),
        .M_AXI_awcache(m00_couplers_to_axi_interconnect_0_AWCACHE),
        .M_AXI_awid(m00_couplers_to_axi_interconnect_0_AWID),
        .M_AXI_awlen(m00_couplers_to_axi_interconnect_0_AWLEN),
        .M_AXI_awlock(m00_couplers_to_axi_interconnect_0_AWLOCK),
        .M_AXI_awprot(m00_couplers_to_axi_interconnect_0_AWPROT),
        .M_AXI_awqos(m00_couplers_to_axi_interconnect_0_AWQOS),
        .M_AXI_awready(m00_couplers_to_axi_interconnect_0_AWREADY),
        .M_AXI_awsize(m00_couplers_to_axi_interconnect_0_AWSIZE),
        .M_AXI_awvalid(m00_couplers_to_axi_interconnect_0_AWVALID),
        .M_AXI_bid(m00_couplers_to_axi_interconnect_0_BID),
        .M_AXI_bready(m00_couplers_to_axi_interconnect_0_BREADY),
        .M_AXI_bresp(m00_couplers_to_axi_interconnect_0_BRESP),
        .M_AXI_bvalid(m00_couplers_to_axi_interconnect_0_BVALID),
        .M_AXI_rdata(m00_couplers_to_axi_interconnect_0_RDATA),
        .M_AXI_rid(m00_couplers_to_axi_interconnect_0_RID),
        .M_AXI_rlast(m00_couplers_to_axi_interconnect_0_RLAST),
        .M_AXI_rready(m00_couplers_to_axi_interconnect_0_RREADY),
        .M_AXI_rresp(m00_couplers_to_axi_interconnect_0_RRESP),
        .M_AXI_rvalid(m00_couplers_to_axi_interconnect_0_RVALID),
        .M_AXI_wdata(m00_couplers_to_axi_interconnect_0_WDATA),
        .M_AXI_wlast(m00_couplers_to_axi_interconnect_0_WLAST),
        .M_AXI_wready(m00_couplers_to_axi_interconnect_0_WREADY),
        .M_AXI_wstrb(m00_couplers_to_axi_interconnect_0_WSTRB),
        .M_AXI_wvalid(m00_couplers_to_axi_interconnect_0_WVALID),
        .S_ACLK(axi_interconnect_0_ACLK_net),
        .S_ARESETN(axi_interconnect_0_ARESETN_net),
        .S_AXI_araddr(xbar_to_m00_couplers_ARADDR),
        .S_AXI_arburst(xbar_to_m00_couplers_ARBURST),
        .S_AXI_arcache(xbar_to_m00_couplers_ARCACHE),
        .S_AXI_arid(xbar_to_m00_couplers_ARID),
        .S_AXI_arlen(xbar_to_m00_couplers_ARLEN),
        .S_AXI_arlock(xbar_to_m00_couplers_ARLOCK),
        .S_AXI_arprot(xbar_to_m00_couplers_ARPROT),
        .S_AXI_arqos(xbar_to_m00_couplers_ARQOS),
        .S_AXI_arready(xbar_to_m00_couplers_ARREADY),
        .S_AXI_arregion(xbar_to_m00_couplers_ARREGION),
        .S_AXI_arsize(xbar_to_m00_couplers_ARSIZE),
        .S_AXI_arvalid(xbar_to_m00_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m00_couplers_AWADDR),
        .S_AXI_awburst(xbar_to_m00_couplers_AWBURST),
        .S_AXI_awcache(xbar_to_m00_couplers_AWCACHE),
        .S_AXI_awid(xbar_to_m00_couplers_AWID),
        .S_AXI_awlen(xbar_to_m00_couplers_AWLEN),
        .S_AXI_awlock(xbar_to_m00_couplers_AWLOCK),
        .S_AXI_awprot(xbar_to_m00_couplers_AWPROT),
        .S_AXI_awqos(xbar_to_m00_couplers_AWQOS),
        .S_AXI_awready(xbar_to_m00_couplers_AWREADY),
        .S_AXI_awregion(xbar_to_m00_couplers_AWREGION),
        .S_AXI_awsize(xbar_to_m00_couplers_AWSIZE),
        .S_AXI_awvalid(xbar_to_m00_couplers_AWVALID),
        .S_AXI_bid(xbar_to_m00_couplers_BID),
        .S_AXI_bready(xbar_to_m00_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m00_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m00_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m00_couplers_RDATA),
        .S_AXI_rid(xbar_to_m00_couplers_RID),
        .S_AXI_rlast(xbar_to_m00_couplers_RLAST),
        .S_AXI_rready(xbar_to_m00_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m00_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m00_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m00_couplers_WDATA),
        .S_AXI_wlast(xbar_to_m00_couplers_WLAST),
        .S_AXI_wready(xbar_to_m00_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m00_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m00_couplers_WVALID));
  s00_couplers_imp_NGQ7DX s00_couplers
       (.M_ACLK(axi_interconnect_0_ACLK_net),
        .M_ARESETN(axi_interconnect_0_ARESETN_net),
        .M_AXI_araddr(s00_couplers_to_xbar_ARADDR),
        .M_AXI_arburst(s00_couplers_to_xbar_ARBURST),
        .M_AXI_arcache(s00_couplers_to_xbar_ARCACHE),
        .M_AXI_arid(s00_couplers_to_xbar_ARID),
        .M_AXI_arlen(s00_couplers_to_xbar_ARLEN),
        .M_AXI_arlock(s00_couplers_to_xbar_ARLOCK),
        .M_AXI_arprot(s00_couplers_to_xbar_ARPROT),
        .M_AXI_arqos(s00_couplers_to_xbar_ARQOS),
        .M_AXI_arready(s00_couplers_to_xbar_ARREADY),
        .M_AXI_arsize(s00_couplers_to_xbar_ARSIZE),
        .M_AXI_arvalid(s00_couplers_to_xbar_ARVALID),
        .M_AXI_awaddr(s00_couplers_to_xbar_AWADDR),
        .M_AXI_awburst(s00_couplers_to_xbar_AWBURST),
        .M_AXI_awcache(s00_couplers_to_xbar_AWCACHE),
        .M_AXI_awid(s00_couplers_to_xbar_AWID),
        .M_AXI_awlen(s00_couplers_to_xbar_AWLEN),
        .M_AXI_awlock(s00_couplers_to_xbar_AWLOCK),
        .M_AXI_awprot(s00_couplers_to_xbar_AWPROT),
        .M_AXI_awqos(s00_couplers_to_xbar_AWQOS),
        .M_AXI_awready(s00_couplers_to_xbar_AWREADY),
        .M_AXI_awsize(s00_couplers_to_xbar_AWSIZE),
        .M_AXI_awvalid(s00_couplers_to_xbar_AWVALID),
        .M_AXI_bid(s00_couplers_to_xbar_BID),
        .M_AXI_bready(s00_couplers_to_xbar_BREADY),
        .M_AXI_bresp(s00_couplers_to_xbar_BRESP),
        .M_AXI_bvalid(s00_couplers_to_xbar_BVALID),
        .M_AXI_rdata(s00_couplers_to_xbar_RDATA),
        .M_AXI_rid(s00_couplers_to_xbar_RID),
        .M_AXI_rlast(s00_couplers_to_xbar_RLAST),
        .M_AXI_rready(s00_couplers_to_xbar_RREADY),
        .M_AXI_rresp(s00_couplers_to_xbar_RRESP),
        .M_AXI_rvalid(s00_couplers_to_xbar_RVALID),
        .M_AXI_wdata(s00_couplers_to_xbar_WDATA),
        .M_AXI_wlast(s00_couplers_to_xbar_WLAST),
        .M_AXI_wready(s00_couplers_to_xbar_WREADY),
        .M_AXI_wstrb(s00_couplers_to_xbar_WSTRB),
        .M_AXI_wvalid(s00_couplers_to_xbar_WVALID),
        .S_ACLK(S00_ACLK_1),
        .S_ARESETN(S00_ARESETN_1),
        .S_AXI_araddr(axi_interconnect_0_to_s00_couplers_ARADDR),
        .S_AXI_arburst(axi_interconnect_0_to_s00_couplers_ARBURST),
        .S_AXI_arcache(axi_interconnect_0_to_s00_couplers_ARCACHE),
        .S_AXI_arid(axi_interconnect_0_to_s00_couplers_ARID),
        .S_AXI_arlen(axi_interconnect_0_to_s00_couplers_ARLEN),
        .S_AXI_arlock(axi_interconnect_0_to_s00_couplers_ARLOCK),
        .S_AXI_arprot(axi_interconnect_0_to_s00_couplers_ARPROT),
        .S_AXI_arqos(axi_interconnect_0_to_s00_couplers_ARQOS),
        .S_AXI_arready(axi_interconnect_0_to_s00_couplers_ARREADY),
        .S_AXI_arregion(axi_interconnect_0_to_s00_couplers_ARREGION),
        .S_AXI_arsize(axi_interconnect_0_to_s00_couplers_ARSIZE),
        .S_AXI_arvalid(axi_interconnect_0_to_s00_couplers_ARVALID),
        .S_AXI_awaddr(axi_interconnect_0_to_s00_couplers_AWADDR),
        .S_AXI_awburst(axi_interconnect_0_to_s00_couplers_AWBURST),
        .S_AXI_awcache(axi_interconnect_0_to_s00_couplers_AWCACHE),
        .S_AXI_awid(axi_interconnect_0_to_s00_couplers_AWID),
        .S_AXI_awlen(axi_interconnect_0_to_s00_couplers_AWLEN),
        .S_AXI_awlock(axi_interconnect_0_to_s00_couplers_AWLOCK),
        .S_AXI_awprot(axi_interconnect_0_to_s00_couplers_AWPROT),
        .S_AXI_awqos(axi_interconnect_0_to_s00_couplers_AWQOS),
        .S_AXI_awready(axi_interconnect_0_to_s00_couplers_AWREADY),
        .S_AXI_awregion(axi_interconnect_0_to_s00_couplers_AWREGION),
        .S_AXI_awsize(axi_interconnect_0_to_s00_couplers_AWSIZE),
        .S_AXI_awvalid(axi_interconnect_0_to_s00_couplers_AWVALID),
        .S_AXI_bid(axi_interconnect_0_to_s00_couplers_BID),
        .S_AXI_bready(axi_interconnect_0_to_s00_couplers_BREADY),
        .S_AXI_bresp(axi_interconnect_0_to_s00_couplers_BRESP),
        .S_AXI_bvalid(axi_interconnect_0_to_s00_couplers_BVALID),
        .S_AXI_rdata(axi_interconnect_0_to_s00_couplers_RDATA),
        .S_AXI_rid(axi_interconnect_0_to_s00_couplers_RID),
        .S_AXI_rlast(axi_interconnect_0_to_s00_couplers_RLAST),
        .S_AXI_rready(axi_interconnect_0_to_s00_couplers_RREADY),
        .S_AXI_rresp(axi_interconnect_0_to_s00_couplers_RRESP),
        .S_AXI_rvalid(axi_interconnect_0_to_s00_couplers_RVALID),
        .S_AXI_wdata(axi_interconnect_0_to_s00_couplers_WDATA),
        .S_AXI_wlast(axi_interconnect_0_to_s00_couplers_WLAST),
        .S_AXI_wready(axi_interconnect_0_to_s00_couplers_WREADY),
        .S_AXI_wstrb(axi_interconnect_0_to_s00_couplers_WSTRB),
        .S_AXI_wvalid(axi_interconnect_0_to_s00_couplers_WVALID));
  s01_couplers_imp_1G3J284 s01_couplers
       (.M_ACLK(axi_interconnect_0_ACLK_net),
        .M_ARESETN(axi_interconnect_0_ARESETN_net),
        .M_AXI_araddr(s01_couplers_to_xbar_ARADDR),
        .M_AXI_arburst(s01_couplers_to_xbar_ARBURST),
        .M_AXI_arcache(s01_couplers_to_xbar_ARCACHE),
        .M_AXI_arid(s01_couplers_to_xbar_ARID),
        .M_AXI_arlen(s01_couplers_to_xbar_ARLEN),
        .M_AXI_arlock(s01_couplers_to_xbar_ARLOCK),
        .M_AXI_arprot(s01_couplers_to_xbar_ARPROT),
        .M_AXI_arqos(s01_couplers_to_xbar_ARQOS),
        .M_AXI_arready(s01_couplers_to_xbar_ARREADY),
        .M_AXI_arsize(s01_couplers_to_xbar_ARSIZE),
        .M_AXI_arvalid(s01_couplers_to_xbar_ARVALID),
        .M_AXI_awaddr(s01_couplers_to_xbar_AWADDR),
        .M_AXI_awburst(s01_couplers_to_xbar_AWBURST),
        .M_AXI_awcache(s01_couplers_to_xbar_AWCACHE),
        .M_AXI_awid(s01_couplers_to_xbar_AWID),
        .M_AXI_awlen(s01_couplers_to_xbar_AWLEN),
        .M_AXI_awlock(s01_couplers_to_xbar_AWLOCK),
        .M_AXI_awprot(s01_couplers_to_xbar_AWPROT),
        .M_AXI_awqos(s01_couplers_to_xbar_AWQOS),
        .M_AXI_awready(s01_couplers_to_xbar_AWREADY),
        .M_AXI_awsize(s01_couplers_to_xbar_AWSIZE),
        .M_AXI_awvalid(s01_couplers_to_xbar_AWVALID),
        .M_AXI_bid(s01_couplers_to_xbar_BID),
        .M_AXI_bready(s01_couplers_to_xbar_BREADY),
        .M_AXI_bresp(s01_couplers_to_xbar_BRESP),
        .M_AXI_bvalid(s01_couplers_to_xbar_BVALID),
        .M_AXI_rdata(s01_couplers_to_xbar_RDATA),
        .M_AXI_rid(s01_couplers_to_xbar_RID),
        .M_AXI_rlast(s01_couplers_to_xbar_RLAST),
        .M_AXI_rready(s01_couplers_to_xbar_RREADY),
        .M_AXI_rresp(s01_couplers_to_xbar_RRESP),
        .M_AXI_rvalid(s01_couplers_to_xbar_RVALID),
        .M_AXI_wdata(s01_couplers_to_xbar_WDATA),
        .M_AXI_wlast(s01_couplers_to_xbar_WLAST),
        .M_AXI_wready(s01_couplers_to_xbar_WREADY),
        .M_AXI_wstrb(s01_couplers_to_xbar_WSTRB),
        .M_AXI_wvalid(s01_couplers_to_xbar_WVALID),
        .S_ACLK(S01_ACLK_1),
        .S_ARESETN(S01_ARESETN_1),
        .S_AXI_araddr(axi_interconnect_0_to_s01_couplers_ARADDR),
        .S_AXI_arburst(axi_interconnect_0_to_s01_couplers_ARBURST),
        .S_AXI_arcache(axi_interconnect_0_to_s01_couplers_ARCACHE),
        .S_AXI_arid(axi_interconnect_0_to_s01_couplers_ARID),
        .S_AXI_arlen(axi_interconnect_0_to_s01_couplers_ARLEN),
        .S_AXI_arlock(axi_interconnect_0_to_s01_couplers_ARLOCK),
        .S_AXI_arprot(axi_interconnect_0_to_s01_couplers_ARPROT),
        .S_AXI_arqos(axi_interconnect_0_to_s01_couplers_ARQOS),
        .S_AXI_arready(axi_interconnect_0_to_s01_couplers_ARREADY),
        .S_AXI_arregion(axi_interconnect_0_to_s01_couplers_ARREGION),
        .S_AXI_arsize(axi_interconnect_0_to_s01_couplers_ARSIZE),
        .S_AXI_arvalid(axi_interconnect_0_to_s01_couplers_ARVALID),
        .S_AXI_awaddr(axi_interconnect_0_to_s01_couplers_AWADDR),
        .S_AXI_awburst(axi_interconnect_0_to_s01_couplers_AWBURST),
        .S_AXI_awcache(axi_interconnect_0_to_s01_couplers_AWCACHE),
        .S_AXI_awid(axi_interconnect_0_to_s01_couplers_AWID),
        .S_AXI_awlen(axi_interconnect_0_to_s01_couplers_AWLEN),
        .S_AXI_awlock(axi_interconnect_0_to_s01_couplers_AWLOCK),
        .S_AXI_awprot(axi_interconnect_0_to_s01_couplers_AWPROT),
        .S_AXI_awqos(axi_interconnect_0_to_s01_couplers_AWQOS),
        .S_AXI_awready(axi_interconnect_0_to_s01_couplers_AWREADY),
        .S_AXI_awregion(axi_interconnect_0_to_s01_couplers_AWREGION),
        .S_AXI_awsize(axi_interconnect_0_to_s01_couplers_AWSIZE),
        .S_AXI_awvalid(axi_interconnect_0_to_s01_couplers_AWVALID),
        .S_AXI_bid(axi_interconnect_0_to_s01_couplers_BID),
        .S_AXI_bready(axi_interconnect_0_to_s01_couplers_BREADY),
        .S_AXI_bresp(axi_interconnect_0_to_s01_couplers_BRESP),
        .S_AXI_bvalid(axi_interconnect_0_to_s01_couplers_BVALID),
        .S_AXI_rdata(axi_interconnect_0_to_s01_couplers_RDATA),
        .S_AXI_rid(axi_interconnect_0_to_s01_couplers_RID),
        .S_AXI_rlast(axi_interconnect_0_to_s01_couplers_RLAST),
        .S_AXI_rready(axi_interconnect_0_to_s01_couplers_RREADY),
        .S_AXI_rresp(axi_interconnect_0_to_s01_couplers_RRESP),
        .S_AXI_rvalid(axi_interconnect_0_to_s01_couplers_RVALID),
        .S_AXI_wdata(axi_interconnect_0_to_s01_couplers_WDATA),
        .S_AXI_wlast(axi_interconnect_0_to_s01_couplers_WLAST),
        .S_AXI_wready(axi_interconnect_0_to_s01_couplers_WREADY),
        .S_AXI_wstrb(axi_interconnect_0_to_s01_couplers_WSTRB),
        .S_AXI_wvalid(axi_interconnect_0_to_s01_couplers_WVALID));
  s02_couplers_imp_MJS606 s02_couplers
       (.M_ACLK(axi_interconnect_0_ACLK_net),
        .M_ARESETN(axi_interconnect_0_ARESETN_net),
        .M_AXI_araddr(s02_couplers_to_xbar_ARADDR),
        .M_AXI_arburst(s02_couplers_to_xbar_ARBURST),
        .M_AXI_arcache(s02_couplers_to_xbar_ARCACHE),
        .M_AXI_arlen(s02_couplers_to_xbar_ARLEN),
        .M_AXI_arlock(s02_couplers_to_xbar_ARLOCK),
        .M_AXI_arprot(s02_couplers_to_xbar_ARPROT),
        .M_AXI_arqos(s02_couplers_to_xbar_ARQOS),
        .M_AXI_arready(s02_couplers_to_xbar_ARREADY),
        .M_AXI_arsize(s02_couplers_to_xbar_ARSIZE),
        .M_AXI_arvalid(s02_couplers_to_xbar_ARVALID),
        .M_AXI_awaddr(s02_couplers_to_xbar_AWADDR),
        .M_AXI_awburst(s02_couplers_to_xbar_AWBURST),
        .M_AXI_awcache(s02_couplers_to_xbar_AWCACHE),
        .M_AXI_awlen(s02_couplers_to_xbar_AWLEN),
        .M_AXI_awlock(s02_couplers_to_xbar_AWLOCK),
        .M_AXI_awprot(s02_couplers_to_xbar_AWPROT),
        .M_AXI_awqos(s02_couplers_to_xbar_AWQOS),
        .M_AXI_awready(s02_couplers_to_xbar_AWREADY),
        .M_AXI_awsize(s02_couplers_to_xbar_AWSIZE),
        .M_AXI_awvalid(s02_couplers_to_xbar_AWVALID),
        .M_AXI_bready(s02_couplers_to_xbar_BREADY),
        .M_AXI_bresp(s02_couplers_to_xbar_BRESP),
        .M_AXI_bvalid(s02_couplers_to_xbar_BVALID),
        .M_AXI_rdata(s02_couplers_to_xbar_RDATA),
        .M_AXI_rlast(s02_couplers_to_xbar_RLAST),
        .M_AXI_rready(s02_couplers_to_xbar_RREADY),
        .M_AXI_rresp(s02_couplers_to_xbar_RRESP),
        .M_AXI_rvalid(s02_couplers_to_xbar_RVALID),
        .M_AXI_wdata(s02_couplers_to_xbar_WDATA),
        .M_AXI_wlast(s02_couplers_to_xbar_WLAST),
        .M_AXI_wready(s02_couplers_to_xbar_WREADY),
        .M_AXI_wstrb(s02_couplers_to_xbar_WSTRB),
        .M_AXI_wvalid(s02_couplers_to_xbar_WVALID),
        .S_ACLK(S02_ACLK_1),
        .S_ARESETN(S02_ARESETN_1),
        .S_AXI_araddr(axi_interconnect_0_to_s02_couplers_ARADDR),
        .S_AXI_arburst(axi_interconnect_0_to_s02_couplers_ARBURST),
        .S_AXI_arcache(axi_interconnect_0_to_s02_couplers_ARCACHE),
        .S_AXI_arlen(axi_interconnect_0_to_s02_couplers_ARLEN),
        .S_AXI_arlock(axi_interconnect_0_to_s02_couplers_ARLOCK),
        .S_AXI_arprot(axi_interconnect_0_to_s02_couplers_ARPROT),
        .S_AXI_arqos(axi_interconnect_0_to_s02_couplers_ARQOS),
        .S_AXI_arready(axi_interconnect_0_to_s02_couplers_ARREADY),
        .S_AXI_arregion(axi_interconnect_0_to_s02_couplers_ARREGION),
        .S_AXI_arsize(axi_interconnect_0_to_s02_couplers_ARSIZE),
        .S_AXI_arvalid(axi_interconnect_0_to_s02_couplers_ARVALID),
        .S_AXI_awaddr(axi_interconnect_0_to_s02_couplers_AWADDR),
        .S_AXI_awburst(axi_interconnect_0_to_s02_couplers_AWBURST),
        .S_AXI_awcache(axi_interconnect_0_to_s02_couplers_AWCACHE),
        .S_AXI_awlen(axi_interconnect_0_to_s02_couplers_AWLEN),
        .S_AXI_awlock(axi_interconnect_0_to_s02_couplers_AWLOCK),
        .S_AXI_awprot(axi_interconnect_0_to_s02_couplers_AWPROT),
        .S_AXI_awqos(axi_interconnect_0_to_s02_couplers_AWQOS),
        .S_AXI_awready(axi_interconnect_0_to_s02_couplers_AWREADY),
        .S_AXI_awregion(axi_interconnect_0_to_s02_couplers_AWREGION),
        .S_AXI_awsize(axi_interconnect_0_to_s02_couplers_AWSIZE),
        .S_AXI_awvalid(axi_interconnect_0_to_s02_couplers_AWVALID),
        .S_AXI_bready(axi_interconnect_0_to_s02_couplers_BREADY),
        .S_AXI_bresp(axi_interconnect_0_to_s02_couplers_BRESP),
        .S_AXI_bvalid(axi_interconnect_0_to_s02_couplers_BVALID),
        .S_AXI_rdata(axi_interconnect_0_to_s02_couplers_RDATA),
        .S_AXI_rlast(axi_interconnect_0_to_s02_couplers_RLAST),
        .S_AXI_rready(axi_interconnect_0_to_s02_couplers_RREADY),
        .S_AXI_rresp(axi_interconnect_0_to_s02_couplers_RRESP),
        .S_AXI_rvalid(axi_interconnect_0_to_s02_couplers_RVALID),
        .S_AXI_wdata(axi_interconnect_0_to_s02_couplers_WDATA),
        .S_AXI_wlast(axi_interconnect_0_to_s02_couplers_WLAST),
        .S_AXI_wready(axi_interconnect_0_to_s02_couplers_WREADY),
        .S_AXI_wstrb(axi_interconnect_0_to_s02_couplers_WSTRB),
        .S_AXI_wvalid(axi_interconnect_0_to_s02_couplers_WVALID));
  s03_couplers_imp_1GQS493 s03_couplers
       (.M_ACLK(axi_interconnect_0_ACLK_net),
        .M_ARESETN(axi_interconnect_0_ARESETN_net),
        .M_AXI_araddr(s03_couplers_to_xbar_ARADDR),
        .M_AXI_arburst(s03_couplers_to_xbar_ARBURST),
        .M_AXI_arcache(s03_couplers_to_xbar_ARCACHE),
        .M_AXI_arlen(s03_couplers_to_xbar_ARLEN),
        .M_AXI_arlock(s03_couplers_to_xbar_ARLOCK),
        .M_AXI_arprot(s03_couplers_to_xbar_ARPROT),
        .M_AXI_arqos(s03_couplers_to_xbar_ARQOS),
        .M_AXI_arready(s03_couplers_to_xbar_ARREADY),
        .M_AXI_arsize(s03_couplers_to_xbar_ARSIZE),
        .M_AXI_arvalid(s03_couplers_to_xbar_ARVALID),
        .M_AXI_awaddr(s03_couplers_to_xbar_AWADDR),
        .M_AXI_awburst(s03_couplers_to_xbar_AWBURST),
        .M_AXI_awcache(s03_couplers_to_xbar_AWCACHE),
        .M_AXI_awlen(s03_couplers_to_xbar_AWLEN),
        .M_AXI_awlock(s03_couplers_to_xbar_AWLOCK),
        .M_AXI_awprot(s03_couplers_to_xbar_AWPROT),
        .M_AXI_awqos(s03_couplers_to_xbar_AWQOS),
        .M_AXI_awready(s03_couplers_to_xbar_AWREADY),
        .M_AXI_awsize(s03_couplers_to_xbar_AWSIZE),
        .M_AXI_awvalid(s03_couplers_to_xbar_AWVALID),
        .M_AXI_bready(s03_couplers_to_xbar_BREADY),
        .M_AXI_bresp(s03_couplers_to_xbar_BRESP),
        .M_AXI_bvalid(s03_couplers_to_xbar_BVALID),
        .M_AXI_rdata(s03_couplers_to_xbar_RDATA),
        .M_AXI_rlast(s03_couplers_to_xbar_RLAST),
        .M_AXI_rready(s03_couplers_to_xbar_RREADY),
        .M_AXI_rresp(s03_couplers_to_xbar_RRESP),
        .M_AXI_rvalid(s03_couplers_to_xbar_RVALID),
        .M_AXI_wdata(s03_couplers_to_xbar_WDATA),
        .M_AXI_wlast(s03_couplers_to_xbar_WLAST),
        .M_AXI_wready(s03_couplers_to_xbar_WREADY),
        .M_AXI_wstrb(s03_couplers_to_xbar_WSTRB),
        .M_AXI_wvalid(s03_couplers_to_xbar_WVALID),
        .S_ACLK(S03_ACLK_1),
        .S_ARESETN(S03_ARESETN_1),
        .S_AXI_araddr(axi_interconnect_0_to_s03_couplers_ARADDR),
        .S_AXI_arburst(axi_interconnect_0_to_s03_couplers_ARBURST),
        .S_AXI_arcache(axi_interconnect_0_to_s03_couplers_ARCACHE),
        .S_AXI_arlen(axi_interconnect_0_to_s03_couplers_ARLEN),
        .S_AXI_arlock(axi_interconnect_0_to_s03_couplers_ARLOCK),
        .S_AXI_arprot(axi_interconnect_0_to_s03_couplers_ARPROT),
        .S_AXI_arqos(axi_interconnect_0_to_s03_couplers_ARQOS),
        .S_AXI_arready(axi_interconnect_0_to_s03_couplers_ARREADY),
        .S_AXI_arregion(axi_interconnect_0_to_s03_couplers_ARREGION),
        .S_AXI_arsize(axi_interconnect_0_to_s03_couplers_ARSIZE),
        .S_AXI_arvalid(axi_interconnect_0_to_s03_couplers_ARVALID),
        .S_AXI_awaddr(axi_interconnect_0_to_s03_couplers_AWADDR),
        .S_AXI_awburst(axi_interconnect_0_to_s03_couplers_AWBURST),
        .S_AXI_awcache(axi_interconnect_0_to_s03_couplers_AWCACHE),
        .S_AXI_awlen(axi_interconnect_0_to_s03_couplers_AWLEN),
        .S_AXI_awlock(axi_interconnect_0_to_s03_couplers_AWLOCK),
        .S_AXI_awprot(axi_interconnect_0_to_s03_couplers_AWPROT),
        .S_AXI_awqos(axi_interconnect_0_to_s03_couplers_AWQOS),
        .S_AXI_awready(axi_interconnect_0_to_s03_couplers_AWREADY),
        .S_AXI_awregion(axi_interconnect_0_to_s03_couplers_AWREGION),
        .S_AXI_awsize(axi_interconnect_0_to_s03_couplers_AWSIZE),
        .S_AXI_awvalid(axi_interconnect_0_to_s03_couplers_AWVALID),
        .S_AXI_bready(axi_interconnect_0_to_s03_couplers_BREADY),
        .S_AXI_bresp(axi_interconnect_0_to_s03_couplers_BRESP),
        .S_AXI_bvalid(axi_interconnect_0_to_s03_couplers_BVALID),
        .S_AXI_rdata(axi_interconnect_0_to_s03_couplers_RDATA),
        .S_AXI_rlast(axi_interconnect_0_to_s03_couplers_RLAST),
        .S_AXI_rready(axi_interconnect_0_to_s03_couplers_RREADY),
        .S_AXI_rresp(axi_interconnect_0_to_s03_couplers_RRESP),
        .S_AXI_rvalid(axi_interconnect_0_to_s03_couplers_RVALID),
        .S_AXI_wdata(axi_interconnect_0_to_s03_couplers_WDATA),
        .S_AXI_wlast(axi_interconnect_0_to_s03_couplers_WLAST),
        .S_AXI_wready(axi_interconnect_0_to_s03_couplers_WREADY),
        .S_AXI_wstrb(axi_interconnect_0_to_s03_couplers_WSTRB),
        .S_AXI_wvalid(axi_interconnect_0_to_s03_couplers_WVALID));
  dpd_jesd_xbar_1 xbar
       (.aclk(axi_interconnect_0_ACLK_net),
        .aresetn(axi_interconnect_0_ARESETN_net),
        .m_axi_araddr(xbar_to_m00_couplers_ARADDR),
        .m_axi_arburst(xbar_to_m00_couplers_ARBURST),
        .m_axi_arcache(xbar_to_m00_couplers_ARCACHE),
        .m_axi_arid(xbar_to_m00_couplers_ARID),
        .m_axi_arlen(xbar_to_m00_couplers_ARLEN),
        .m_axi_arlock(xbar_to_m00_couplers_ARLOCK),
        .m_axi_arprot(xbar_to_m00_couplers_ARPROT),
        .m_axi_arqos(xbar_to_m00_couplers_ARQOS),
        .m_axi_arready(xbar_to_m00_couplers_ARREADY),
        .m_axi_arregion(xbar_to_m00_couplers_ARREGION),
        .m_axi_arsize(xbar_to_m00_couplers_ARSIZE),
        .m_axi_arvalid(xbar_to_m00_couplers_ARVALID),
        .m_axi_awaddr(xbar_to_m00_couplers_AWADDR),
        .m_axi_awburst(xbar_to_m00_couplers_AWBURST),
        .m_axi_awcache(xbar_to_m00_couplers_AWCACHE),
        .m_axi_awid(xbar_to_m00_couplers_AWID),
        .m_axi_awlen(xbar_to_m00_couplers_AWLEN),
        .m_axi_awlock(xbar_to_m00_couplers_AWLOCK),
        .m_axi_awprot(xbar_to_m00_couplers_AWPROT),
        .m_axi_awqos(xbar_to_m00_couplers_AWQOS),
        .m_axi_awready(xbar_to_m00_couplers_AWREADY),
        .m_axi_awregion(xbar_to_m00_couplers_AWREGION),
        .m_axi_awsize(xbar_to_m00_couplers_AWSIZE),
        .m_axi_awvalid(xbar_to_m00_couplers_AWVALID),
        .m_axi_bid(xbar_to_m00_couplers_BID),
        .m_axi_bready(xbar_to_m00_couplers_BREADY),
        .m_axi_bresp(xbar_to_m00_couplers_BRESP),
        .m_axi_bvalid(xbar_to_m00_couplers_BVALID),
        .m_axi_rdata(xbar_to_m00_couplers_RDATA),
        .m_axi_rid(xbar_to_m00_couplers_RID),
        .m_axi_rlast(xbar_to_m00_couplers_RLAST),
        .m_axi_rready(xbar_to_m00_couplers_RREADY),
        .m_axi_rresp(xbar_to_m00_couplers_RRESP),
        .m_axi_rvalid(xbar_to_m00_couplers_RVALID),
        .m_axi_wdata(xbar_to_m00_couplers_WDATA),
        .m_axi_wlast(xbar_to_m00_couplers_WLAST),
        .m_axi_wready(xbar_to_m00_couplers_WREADY),
        .m_axi_wstrb(xbar_to_m00_couplers_WSTRB),
        .m_axi_wvalid(xbar_to_m00_couplers_WVALID),
        .s_axi_araddr({s03_couplers_to_xbar_ARADDR,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,s02_couplers_to_xbar_ARADDR,s01_couplers_to_xbar_ARADDR,s00_couplers_to_xbar_ARADDR}),
        .s_axi_arburst({s03_couplers_to_xbar_ARBURST,s02_couplers_to_xbar_ARBURST,s01_couplers_to_xbar_ARBURST,s00_couplers_to_xbar_ARBURST}),
        .s_axi_arcache({s03_couplers_to_xbar_ARCACHE,s02_couplers_to_xbar_ARCACHE,s01_couplers_to_xbar_ARCACHE,s00_couplers_to_xbar_ARCACHE}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,s01_couplers_to_xbar_ARID,1'b0,1'b0,s00_couplers_to_xbar_ARID}),
        .s_axi_arlen({s03_couplers_to_xbar_ARLEN,s02_couplers_to_xbar_ARLEN,s01_couplers_to_xbar_ARLEN,s00_couplers_to_xbar_ARLEN}),
        .s_axi_arlock({s03_couplers_to_xbar_ARLOCK,s02_couplers_to_xbar_ARLOCK,s01_couplers_to_xbar_ARLOCK,s00_couplers_to_xbar_ARLOCK}),
        .s_axi_arprot({s03_couplers_to_xbar_ARPROT,s02_couplers_to_xbar_ARPROT,s01_couplers_to_xbar_ARPROT,s00_couplers_to_xbar_ARPROT}),
        .s_axi_arqos({s03_couplers_to_xbar_ARQOS,s02_couplers_to_xbar_ARQOS,s01_couplers_to_xbar_ARQOS,s00_couplers_to_xbar_ARQOS}),
        .s_axi_arready({s03_couplers_to_xbar_ARREADY,s02_couplers_to_xbar_ARREADY,s01_couplers_to_xbar_ARREADY,s00_couplers_to_xbar_ARREADY}),
        .s_axi_arsize({s03_couplers_to_xbar_ARSIZE,s02_couplers_to_xbar_ARSIZE,s01_couplers_to_xbar_ARSIZE,s00_couplers_to_xbar_ARSIZE}),
        .s_axi_arvalid({s03_couplers_to_xbar_ARVALID,s02_couplers_to_xbar_ARVALID,s01_couplers_to_xbar_ARVALID,s00_couplers_to_xbar_ARVALID}),
        .s_axi_awaddr({s03_couplers_to_xbar_AWADDR,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,s02_couplers_to_xbar_AWADDR,s01_couplers_to_xbar_AWADDR,s00_couplers_to_xbar_AWADDR}),
        .s_axi_awburst({s03_couplers_to_xbar_AWBURST,s02_couplers_to_xbar_AWBURST,s01_couplers_to_xbar_AWBURST,s00_couplers_to_xbar_AWBURST}),
        .s_axi_awcache({s03_couplers_to_xbar_AWCACHE,s02_couplers_to_xbar_AWCACHE,s01_couplers_to_xbar_AWCACHE,s00_couplers_to_xbar_AWCACHE}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,s01_couplers_to_xbar_AWID,1'b0,1'b0,s00_couplers_to_xbar_AWID}),
        .s_axi_awlen({s03_couplers_to_xbar_AWLEN,s02_couplers_to_xbar_AWLEN,s01_couplers_to_xbar_AWLEN,s00_couplers_to_xbar_AWLEN}),
        .s_axi_awlock({s03_couplers_to_xbar_AWLOCK,s02_couplers_to_xbar_AWLOCK,s01_couplers_to_xbar_AWLOCK,s00_couplers_to_xbar_AWLOCK}),
        .s_axi_awprot({s03_couplers_to_xbar_AWPROT,s02_couplers_to_xbar_AWPROT,s01_couplers_to_xbar_AWPROT,s00_couplers_to_xbar_AWPROT}),
        .s_axi_awqos({s03_couplers_to_xbar_AWQOS,s02_couplers_to_xbar_AWQOS,s01_couplers_to_xbar_AWQOS,s00_couplers_to_xbar_AWQOS}),
        .s_axi_awready({s03_couplers_to_xbar_AWREADY,s02_couplers_to_xbar_AWREADY,s01_couplers_to_xbar_AWREADY,s00_couplers_to_xbar_AWREADY}),
        .s_axi_awsize({s03_couplers_to_xbar_AWSIZE,s02_couplers_to_xbar_AWSIZE,s01_couplers_to_xbar_AWSIZE,s00_couplers_to_xbar_AWSIZE}),
        .s_axi_awvalid({s03_couplers_to_xbar_AWVALID,s02_couplers_to_xbar_AWVALID,s01_couplers_to_xbar_AWVALID,s00_couplers_to_xbar_AWVALID}),
        .s_axi_bid({s01_couplers_to_xbar_BID,s00_couplers_to_xbar_BID}),
        .s_axi_bready({s03_couplers_to_xbar_BREADY,s02_couplers_to_xbar_BREADY,s01_couplers_to_xbar_BREADY,s00_couplers_to_xbar_BREADY}),
        .s_axi_bresp({s03_couplers_to_xbar_BRESP,s02_couplers_to_xbar_BRESP,s01_couplers_to_xbar_BRESP,s00_couplers_to_xbar_BRESP}),
        .s_axi_bvalid({s03_couplers_to_xbar_BVALID,s02_couplers_to_xbar_BVALID,s01_couplers_to_xbar_BVALID,s00_couplers_to_xbar_BVALID}),
        .s_axi_rdata({s03_couplers_to_xbar_RDATA,s02_couplers_to_xbar_RDATA,s01_couplers_to_xbar_RDATA,s00_couplers_to_xbar_RDATA}),
        .s_axi_rid({s01_couplers_to_xbar_RID,s00_couplers_to_xbar_RID}),
        .s_axi_rlast({s03_couplers_to_xbar_RLAST,s02_couplers_to_xbar_RLAST,s01_couplers_to_xbar_RLAST,s00_couplers_to_xbar_RLAST}),
        .s_axi_rready({s03_couplers_to_xbar_RREADY,s02_couplers_to_xbar_RREADY,s01_couplers_to_xbar_RREADY,s00_couplers_to_xbar_RREADY}),
        .s_axi_rresp({s03_couplers_to_xbar_RRESP,s02_couplers_to_xbar_RRESP,s01_couplers_to_xbar_RRESP,s00_couplers_to_xbar_RRESP}),
        .s_axi_rvalid({s03_couplers_to_xbar_RVALID,s02_couplers_to_xbar_RVALID,s01_couplers_to_xbar_RVALID,s00_couplers_to_xbar_RVALID}),
        .s_axi_wdata({s03_couplers_to_xbar_WDATA,s02_couplers_to_xbar_WDATA,s01_couplers_to_xbar_WDATA,s00_couplers_to_xbar_WDATA}),
        .s_axi_wlast({s03_couplers_to_xbar_WLAST,s02_couplers_to_xbar_WLAST,s01_couplers_to_xbar_WLAST,s00_couplers_to_xbar_WLAST}),
        .s_axi_wready({s03_couplers_to_xbar_WREADY,s02_couplers_to_xbar_WREADY,s01_couplers_to_xbar_WREADY,s00_couplers_to_xbar_WREADY}),
        .s_axi_wstrb({s03_couplers_to_xbar_WSTRB,s02_couplers_to_xbar_WSTRB,s01_couplers_to_xbar_WSTRB,s00_couplers_to_xbar_WSTRB}),
        .s_axi_wvalid({s03_couplers_to_xbar_WVALID,s02_couplers_to_xbar_WVALID,s01_couplers_to_xbar_WVALID,s00_couplers_to_xbar_WVALID}));
endmodule

module m00_couplers_imp_1C6WDRB
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arburst,
    M_AXI_arcache,
    M_AXI_arid,
    M_AXI_arlen,
    M_AXI_arlock,
    M_AXI_arprot,
    M_AXI_arqos,
    M_AXI_arready,
    M_AXI_arsize,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awburst,
    M_AXI_awcache,
    M_AXI_awid,
    M_AXI_awlen,
    M_AXI_awlock,
    M_AXI_awprot,
    M_AXI_awqos,
    M_AXI_awready,
    M_AXI_awsize,
    M_AXI_awvalid,
    M_AXI_bid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rid,
    M_AXI_rlast,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wlast,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arburst,
    S_AXI_arcache,
    S_AXI_arid,
    S_AXI_arlen,
    S_AXI_arlock,
    S_AXI_arprot,
    S_AXI_arqos,
    S_AXI_arready,
    S_AXI_arregion,
    S_AXI_arsize,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awburst,
    S_AXI_awcache,
    S_AXI_awid,
    S_AXI_awlen,
    S_AXI_awlock,
    S_AXI_awprot,
    S_AXI_awqos,
    S_AXI_awready,
    S_AXI_awregion,
    S_AXI_awsize,
    S_AXI_awvalid,
    S_AXI_bid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rid,
    S_AXI_rlast,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wlast,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [30:0]M_AXI_araddr;
  output [1:0]M_AXI_arburst;
  output [3:0]M_AXI_arcache;
  output [5:0]M_AXI_arid;
  output [7:0]M_AXI_arlen;
  output [0:0]M_AXI_arlock;
  output [2:0]M_AXI_arprot;
  output [3:0]M_AXI_arqos;
  input M_AXI_arready;
  output [2:0]M_AXI_arsize;
  output M_AXI_arvalid;
  output [30:0]M_AXI_awaddr;
  output [1:0]M_AXI_awburst;
  output [3:0]M_AXI_awcache;
  output [5:0]M_AXI_awid;
  output [7:0]M_AXI_awlen;
  output [0:0]M_AXI_awlock;
  output [2:0]M_AXI_awprot;
  output [3:0]M_AXI_awqos;
  input M_AXI_awready;
  output [2:0]M_AXI_awsize;
  output M_AXI_awvalid;
  input [7:0]M_AXI_bid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [255:0]M_AXI_rdata;
  input [7:0]M_AXI_rid;
  input M_AXI_rlast;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [255:0]M_AXI_wdata;
  output M_AXI_wlast;
  input M_AXI_wready;
  output [31:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [63:0]S_AXI_araddr;
  input [1:0]S_AXI_arburst;
  input [3:0]S_AXI_arcache;
  input [5:0]S_AXI_arid;
  input [7:0]S_AXI_arlen;
  input [0:0]S_AXI_arlock;
  input [2:0]S_AXI_arprot;
  input [3:0]S_AXI_arqos;
  output S_AXI_arready;
  input [3:0]S_AXI_arregion;
  input [2:0]S_AXI_arsize;
  input S_AXI_arvalid;
  input [63:0]S_AXI_awaddr;
  input [1:0]S_AXI_awburst;
  input [3:0]S_AXI_awcache;
  input [5:0]S_AXI_awid;
  input [7:0]S_AXI_awlen;
  input [0:0]S_AXI_awlock;
  input [2:0]S_AXI_awprot;
  input [3:0]S_AXI_awqos;
  output S_AXI_awready;
  input [3:0]S_AXI_awregion;
  input [2:0]S_AXI_awsize;
  input S_AXI_awvalid;
  output [5:0]S_AXI_bid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [255:0]S_AXI_rdata;
  output [5:0]S_AXI_rid;
  output S_AXI_rlast;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [255:0]S_AXI_wdata;
  input S_AXI_wlast;
  output S_AXI_wready;
  input [31:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire S_ACLK_1;
  wire S_ARESETN_1;
  wire [63:0]m00_couplers_to_m00_data_fifo_ARADDR;
  wire [1:0]m00_couplers_to_m00_data_fifo_ARBURST;
  wire [3:0]m00_couplers_to_m00_data_fifo_ARCACHE;
  wire [5:0]m00_couplers_to_m00_data_fifo_ARID;
  wire [7:0]m00_couplers_to_m00_data_fifo_ARLEN;
  wire [0:0]m00_couplers_to_m00_data_fifo_ARLOCK;
  wire [2:0]m00_couplers_to_m00_data_fifo_ARPROT;
  wire [3:0]m00_couplers_to_m00_data_fifo_ARQOS;
  wire m00_couplers_to_m00_data_fifo_ARREADY;
  wire [3:0]m00_couplers_to_m00_data_fifo_ARREGION;
  wire [2:0]m00_couplers_to_m00_data_fifo_ARSIZE;
  wire m00_couplers_to_m00_data_fifo_ARVALID;
  wire [63:0]m00_couplers_to_m00_data_fifo_AWADDR;
  wire [1:0]m00_couplers_to_m00_data_fifo_AWBURST;
  wire [3:0]m00_couplers_to_m00_data_fifo_AWCACHE;
  wire [5:0]m00_couplers_to_m00_data_fifo_AWID;
  wire [7:0]m00_couplers_to_m00_data_fifo_AWLEN;
  wire [0:0]m00_couplers_to_m00_data_fifo_AWLOCK;
  wire [2:0]m00_couplers_to_m00_data_fifo_AWPROT;
  wire [3:0]m00_couplers_to_m00_data_fifo_AWQOS;
  wire m00_couplers_to_m00_data_fifo_AWREADY;
  wire [3:0]m00_couplers_to_m00_data_fifo_AWREGION;
  wire [2:0]m00_couplers_to_m00_data_fifo_AWSIZE;
  wire m00_couplers_to_m00_data_fifo_AWVALID;
  wire [5:0]m00_couplers_to_m00_data_fifo_BID;
  wire m00_couplers_to_m00_data_fifo_BREADY;
  wire [1:0]m00_couplers_to_m00_data_fifo_BRESP;
  wire m00_couplers_to_m00_data_fifo_BVALID;
  wire [255:0]m00_couplers_to_m00_data_fifo_RDATA;
  wire [5:0]m00_couplers_to_m00_data_fifo_RID;
  wire m00_couplers_to_m00_data_fifo_RLAST;
  wire m00_couplers_to_m00_data_fifo_RREADY;
  wire [1:0]m00_couplers_to_m00_data_fifo_RRESP;
  wire m00_couplers_to_m00_data_fifo_RVALID;
  wire [255:0]m00_couplers_to_m00_data_fifo_WDATA;
  wire m00_couplers_to_m00_data_fifo_WLAST;
  wire m00_couplers_to_m00_data_fifo_WREADY;
  wire [31:0]m00_couplers_to_m00_data_fifo_WSTRB;
  wire m00_couplers_to_m00_data_fifo_WVALID;
  wire [30:0]m00_data_fifo_to_m00_couplers_ARADDR;
  wire [1:0]m00_data_fifo_to_m00_couplers_ARBURST;
  wire [3:0]m00_data_fifo_to_m00_couplers_ARCACHE;
  wire [5:0]m00_data_fifo_to_m00_couplers_ARID;
  wire [7:0]m00_data_fifo_to_m00_couplers_ARLEN;
  wire [0:0]m00_data_fifo_to_m00_couplers_ARLOCK;
  wire [2:0]m00_data_fifo_to_m00_couplers_ARPROT;
  wire [3:0]m00_data_fifo_to_m00_couplers_ARQOS;
  wire m00_data_fifo_to_m00_couplers_ARREADY;
  wire [2:0]m00_data_fifo_to_m00_couplers_ARSIZE;
  wire m00_data_fifo_to_m00_couplers_ARVALID;
  wire [30:0]m00_data_fifo_to_m00_couplers_AWADDR;
  wire [1:0]m00_data_fifo_to_m00_couplers_AWBURST;
  wire [3:0]m00_data_fifo_to_m00_couplers_AWCACHE;
  wire [5:0]m00_data_fifo_to_m00_couplers_AWID;
  wire [7:0]m00_data_fifo_to_m00_couplers_AWLEN;
  wire [0:0]m00_data_fifo_to_m00_couplers_AWLOCK;
  wire [2:0]m00_data_fifo_to_m00_couplers_AWPROT;
  wire [3:0]m00_data_fifo_to_m00_couplers_AWQOS;
  wire m00_data_fifo_to_m00_couplers_AWREADY;
  wire [2:0]m00_data_fifo_to_m00_couplers_AWSIZE;
  wire m00_data_fifo_to_m00_couplers_AWVALID;
  wire [7:0]m00_data_fifo_to_m00_couplers_BID;
  wire m00_data_fifo_to_m00_couplers_BREADY;
  wire [1:0]m00_data_fifo_to_m00_couplers_BRESP;
  wire m00_data_fifo_to_m00_couplers_BVALID;
  wire [255:0]m00_data_fifo_to_m00_couplers_RDATA;
  wire [7:0]m00_data_fifo_to_m00_couplers_RID;
  wire m00_data_fifo_to_m00_couplers_RLAST;
  wire m00_data_fifo_to_m00_couplers_RREADY;
  wire [1:0]m00_data_fifo_to_m00_couplers_RRESP;
  wire m00_data_fifo_to_m00_couplers_RVALID;
  wire [255:0]m00_data_fifo_to_m00_couplers_WDATA;
  wire m00_data_fifo_to_m00_couplers_WLAST;
  wire m00_data_fifo_to_m00_couplers_WREADY;
  wire [31:0]m00_data_fifo_to_m00_couplers_WSTRB;
  wire m00_data_fifo_to_m00_couplers_WVALID;

  assign M_AXI_araddr[30:0] = m00_data_fifo_to_m00_couplers_ARADDR;
  assign M_AXI_arburst[1:0] = m00_data_fifo_to_m00_couplers_ARBURST;
  assign M_AXI_arcache[3:0] = m00_data_fifo_to_m00_couplers_ARCACHE;
  assign M_AXI_arid[5:0] = m00_data_fifo_to_m00_couplers_ARID;
  assign M_AXI_arlen[7:0] = m00_data_fifo_to_m00_couplers_ARLEN;
  assign M_AXI_arlock[0] = m00_data_fifo_to_m00_couplers_ARLOCK;
  assign M_AXI_arprot[2:0] = m00_data_fifo_to_m00_couplers_ARPROT;
  assign M_AXI_arqos[3:0] = m00_data_fifo_to_m00_couplers_ARQOS;
  assign M_AXI_arsize[2:0] = m00_data_fifo_to_m00_couplers_ARSIZE;
  assign M_AXI_arvalid = m00_data_fifo_to_m00_couplers_ARVALID;
  assign M_AXI_awaddr[30:0] = m00_data_fifo_to_m00_couplers_AWADDR;
  assign M_AXI_awburst[1:0] = m00_data_fifo_to_m00_couplers_AWBURST;
  assign M_AXI_awcache[3:0] = m00_data_fifo_to_m00_couplers_AWCACHE;
  assign M_AXI_awid[5:0] = m00_data_fifo_to_m00_couplers_AWID;
  assign M_AXI_awlen[7:0] = m00_data_fifo_to_m00_couplers_AWLEN;
  assign M_AXI_awlock[0] = m00_data_fifo_to_m00_couplers_AWLOCK;
  assign M_AXI_awprot[2:0] = m00_data_fifo_to_m00_couplers_AWPROT;
  assign M_AXI_awqos[3:0] = m00_data_fifo_to_m00_couplers_AWQOS;
  assign M_AXI_awsize[2:0] = m00_data_fifo_to_m00_couplers_AWSIZE;
  assign M_AXI_awvalid = m00_data_fifo_to_m00_couplers_AWVALID;
  assign M_AXI_bready = m00_data_fifo_to_m00_couplers_BREADY;
  assign M_AXI_rready = m00_data_fifo_to_m00_couplers_RREADY;
  assign M_AXI_wdata[255:0] = m00_data_fifo_to_m00_couplers_WDATA;
  assign M_AXI_wlast = m00_data_fifo_to_m00_couplers_WLAST;
  assign M_AXI_wstrb[31:0] = m00_data_fifo_to_m00_couplers_WSTRB;
  assign M_AXI_wvalid = m00_data_fifo_to_m00_couplers_WVALID;
  assign S_ACLK_1 = S_ACLK;
  assign S_ARESETN_1 = S_ARESETN;
  assign S_AXI_arready = m00_couplers_to_m00_data_fifo_ARREADY;
  assign S_AXI_awready = m00_couplers_to_m00_data_fifo_AWREADY;
  assign S_AXI_bid[5:0] = m00_couplers_to_m00_data_fifo_BID;
  assign S_AXI_bresp[1:0] = m00_couplers_to_m00_data_fifo_BRESP;
  assign S_AXI_bvalid = m00_couplers_to_m00_data_fifo_BVALID;
  assign S_AXI_rdata[255:0] = m00_couplers_to_m00_data_fifo_RDATA;
  assign S_AXI_rid[5:0] = m00_couplers_to_m00_data_fifo_RID;
  assign S_AXI_rlast = m00_couplers_to_m00_data_fifo_RLAST;
  assign S_AXI_rresp[1:0] = m00_couplers_to_m00_data_fifo_RRESP;
  assign S_AXI_rvalid = m00_couplers_to_m00_data_fifo_RVALID;
  assign S_AXI_wready = m00_couplers_to_m00_data_fifo_WREADY;
  assign m00_couplers_to_m00_data_fifo_ARADDR = S_AXI_araddr[63:0];
  assign m00_couplers_to_m00_data_fifo_ARBURST = S_AXI_arburst[1:0];
  assign m00_couplers_to_m00_data_fifo_ARCACHE = S_AXI_arcache[3:0];
  assign m00_couplers_to_m00_data_fifo_ARID = S_AXI_arid[5:0];
  assign m00_couplers_to_m00_data_fifo_ARLEN = S_AXI_arlen[7:0];
  assign m00_couplers_to_m00_data_fifo_ARLOCK = S_AXI_arlock[0];
  assign m00_couplers_to_m00_data_fifo_ARPROT = S_AXI_arprot[2:0];
  assign m00_couplers_to_m00_data_fifo_ARQOS = S_AXI_arqos[3:0];
  assign m00_couplers_to_m00_data_fifo_ARREGION = S_AXI_arregion[3:0];
  assign m00_couplers_to_m00_data_fifo_ARSIZE = S_AXI_arsize[2:0];
  assign m00_couplers_to_m00_data_fifo_ARVALID = S_AXI_arvalid;
  assign m00_couplers_to_m00_data_fifo_AWADDR = S_AXI_awaddr[63:0];
  assign m00_couplers_to_m00_data_fifo_AWBURST = S_AXI_awburst[1:0];
  assign m00_couplers_to_m00_data_fifo_AWCACHE = S_AXI_awcache[3:0];
  assign m00_couplers_to_m00_data_fifo_AWID = S_AXI_awid[5:0];
  assign m00_couplers_to_m00_data_fifo_AWLEN = S_AXI_awlen[7:0];
  assign m00_couplers_to_m00_data_fifo_AWLOCK = S_AXI_awlock[0];
  assign m00_couplers_to_m00_data_fifo_AWPROT = S_AXI_awprot[2:0];
  assign m00_couplers_to_m00_data_fifo_AWQOS = S_AXI_awqos[3:0];
  assign m00_couplers_to_m00_data_fifo_AWREGION = S_AXI_awregion[3:0];
  assign m00_couplers_to_m00_data_fifo_AWSIZE = S_AXI_awsize[2:0];
  assign m00_couplers_to_m00_data_fifo_AWVALID = S_AXI_awvalid;
  assign m00_couplers_to_m00_data_fifo_BREADY = S_AXI_bready;
  assign m00_couplers_to_m00_data_fifo_RREADY = S_AXI_rready;
  assign m00_couplers_to_m00_data_fifo_WDATA = S_AXI_wdata[255:0];
  assign m00_couplers_to_m00_data_fifo_WLAST = S_AXI_wlast;
  assign m00_couplers_to_m00_data_fifo_WSTRB = S_AXI_wstrb[31:0];
  assign m00_couplers_to_m00_data_fifo_WVALID = S_AXI_wvalid;
  assign m00_data_fifo_to_m00_couplers_ARREADY = M_AXI_arready;
  assign m00_data_fifo_to_m00_couplers_AWREADY = M_AXI_awready;
  assign m00_data_fifo_to_m00_couplers_BID = M_AXI_bid[7:0];
  assign m00_data_fifo_to_m00_couplers_BRESP = M_AXI_bresp[1:0];
  assign m00_data_fifo_to_m00_couplers_BVALID = M_AXI_bvalid;
  assign m00_data_fifo_to_m00_couplers_RDATA = M_AXI_rdata[255:0];
  assign m00_data_fifo_to_m00_couplers_RID = M_AXI_rid[7:0];
  assign m00_data_fifo_to_m00_couplers_RLAST = M_AXI_rlast;
  assign m00_data_fifo_to_m00_couplers_RRESP = M_AXI_rresp[1:0];
  assign m00_data_fifo_to_m00_couplers_RVALID = M_AXI_rvalid;
  assign m00_data_fifo_to_m00_couplers_WREADY = M_AXI_wready;
  dpd_jesd_m00_data_fifo_0 m00_data_fifo
       (.aclk(S_ACLK_1),
        .aresetn(S_ARESETN_1),
        .m_axi_araddr(m00_data_fifo_to_m00_couplers_ARADDR),
        .m_axi_arburst(m00_data_fifo_to_m00_couplers_ARBURST),
        .m_axi_arcache(m00_data_fifo_to_m00_couplers_ARCACHE),
        .m_axi_arid(m00_data_fifo_to_m00_couplers_ARID),
        .m_axi_arlen(m00_data_fifo_to_m00_couplers_ARLEN),
        .m_axi_arlock(m00_data_fifo_to_m00_couplers_ARLOCK),
        .m_axi_arprot(m00_data_fifo_to_m00_couplers_ARPROT),
        .m_axi_arqos(m00_data_fifo_to_m00_couplers_ARQOS),
        .m_axi_arready(m00_data_fifo_to_m00_couplers_ARREADY),
        .m_axi_arsize(m00_data_fifo_to_m00_couplers_ARSIZE),
        .m_axi_arvalid(m00_data_fifo_to_m00_couplers_ARVALID),
        .m_axi_awaddr(m00_data_fifo_to_m00_couplers_AWADDR),
        .m_axi_awburst(m00_data_fifo_to_m00_couplers_AWBURST),
        .m_axi_awcache(m00_data_fifo_to_m00_couplers_AWCACHE),
        .m_axi_awid(m00_data_fifo_to_m00_couplers_AWID),
        .m_axi_awlen(m00_data_fifo_to_m00_couplers_AWLEN),
        .m_axi_awlock(m00_data_fifo_to_m00_couplers_AWLOCK),
        .m_axi_awprot(m00_data_fifo_to_m00_couplers_AWPROT),
        .m_axi_awqos(m00_data_fifo_to_m00_couplers_AWQOS),
        .m_axi_awready(m00_data_fifo_to_m00_couplers_AWREADY),
        .m_axi_awsize(m00_data_fifo_to_m00_couplers_AWSIZE),
        .m_axi_awvalid(m00_data_fifo_to_m00_couplers_AWVALID),
        .m_axi_bid(m00_data_fifo_to_m00_couplers_BID[5:0]),
        .m_axi_bready(m00_data_fifo_to_m00_couplers_BREADY),
        .m_axi_bresp(m00_data_fifo_to_m00_couplers_BRESP),
        .m_axi_bvalid(m00_data_fifo_to_m00_couplers_BVALID),
        .m_axi_rdata(m00_data_fifo_to_m00_couplers_RDATA),
        .m_axi_rid(m00_data_fifo_to_m00_couplers_RID[5:0]),
        .m_axi_rlast(m00_data_fifo_to_m00_couplers_RLAST),
        .m_axi_rready(m00_data_fifo_to_m00_couplers_RREADY),
        .m_axi_rresp(m00_data_fifo_to_m00_couplers_RRESP),
        .m_axi_rvalid(m00_data_fifo_to_m00_couplers_RVALID),
        .m_axi_wdata(m00_data_fifo_to_m00_couplers_WDATA),
        .m_axi_wlast(m00_data_fifo_to_m00_couplers_WLAST),
        .m_axi_wready(m00_data_fifo_to_m00_couplers_WREADY),
        .m_axi_wstrb(m00_data_fifo_to_m00_couplers_WSTRB),
        .m_axi_wvalid(m00_data_fifo_to_m00_couplers_WVALID),
        .s_axi_araddr(m00_couplers_to_m00_data_fifo_ARADDR[30:0]),
        .s_axi_arburst(m00_couplers_to_m00_data_fifo_ARBURST),
        .s_axi_arcache(m00_couplers_to_m00_data_fifo_ARCACHE),
        .s_axi_arid(m00_couplers_to_m00_data_fifo_ARID),
        .s_axi_arlen(m00_couplers_to_m00_data_fifo_ARLEN),
        .s_axi_arlock(m00_couplers_to_m00_data_fifo_ARLOCK),
        .s_axi_arprot(m00_couplers_to_m00_data_fifo_ARPROT),
        .s_axi_arqos(m00_couplers_to_m00_data_fifo_ARQOS),
        .s_axi_arready(m00_couplers_to_m00_data_fifo_ARREADY),
        .s_axi_arregion(m00_couplers_to_m00_data_fifo_ARREGION),
        .s_axi_arsize(m00_couplers_to_m00_data_fifo_ARSIZE),
        .s_axi_arvalid(m00_couplers_to_m00_data_fifo_ARVALID),
        .s_axi_awaddr(m00_couplers_to_m00_data_fifo_AWADDR[30:0]),
        .s_axi_awburst(m00_couplers_to_m00_data_fifo_AWBURST),
        .s_axi_awcache(m00_couplers_to_m00_data_fifo_AWCACHE),
        .s_axi_awid(m00_couplers_to_m00_data_fifo_AWID),
        .s_axi_awlen(m00_couplers_to_m00_data_fifo_AWLEN),
        .s_axi_awlock(m00_couplers_to_m00_data_fifo_AWLOCK),
        .s_axi_awprot(m00_couplers_to_m00_data_fifo_AWPROT),
        .s_axi_awqos(m00_couplers_to_m00_data_fifo_AWQOS),
        .s_axi_awready(m00_couplers_to_m00_data_fifo_AWREADY),
        .s_axi_awregion(m00_couplers_to_m00_data_fifo_AWREGION),
        .s_axi_awsize(m00_couplers_to_m00_data_fifo_AWSIZE),
        .s_axi_awvalid(m00_couplers_to_m00_data_fifo_AWVALID),
        .s_axi_bid(m00_couplers_to_m00_data_fifo_BID),
        .s_axi_bready(m00_couplers_to_m00_data_fifo_BREADY),
        .s_axi_bresp(m00_couplers_to_m00_data_fifo_BRESP),
        .s_axi_bvalid(m00_couplers_to_m00_data_fifo_BVALID),
        .s_axi_rdata(m00_couplers_to_m00_data_fifo_RDATA),
        .s_axi_rid(m00_couplers_to_m00_data_fifo_RID),
        .s_axi_rlast(m00_couplers_to_m00_data_fifo_RLAST),
        .s_axi_rready(m00_couplers_to_m00_data_fifo_RREADY),
        .s_axi_rresp(m00_couplers_to_m00_data_fifo_RRESP),
        .s_axi_rvalid(m00_couplers_to_m00_data_fifo_RVALID),
        .s_axi_wdata(m00_couplers_to_m00_data_fifo_WDATA),
        .s_axi_wlast(m00_couplers_to_m00_data_fifo_WLAST),
        .s_axi_wready(m00_couplers_to_m00_data_fifo_WREADY),
        .s_axi_wstrb(m00_couplers_to_m00_data_fifo_WSTRB),
        .s_axi_wvalid(m00_couplers_to_m00_data_fifo_WVALID));
endmodule

module m00_couplers_imp_X43ZOB
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [39:0]M_AXI_araddr;
  output [2:0]M_AXI_arprot;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [39:0]M_AXI_awaddr;
  output [2:0]M_AXI_awprot;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [39:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [39:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire [39:0]m00_couplers_to_m00_couplers_ARADDR;
  wire [2:0]m00_couplers_to_m00_couplers_ARPROT;
  wire m00_couplers_to_m00_couplers_ARREADY;
  wire m00_couplers_to_m00_couplers_ARVALID;
  wire [39:0]m00_couplers_to_m00_couplers_AWADDR;
  wire [2:0]m00_couplers_to_m00_couplers_AWPROT;
  wire m00_couplers_to_m00_couplers_AWREADY;
  wire m00_couplers_to_m00_couplers_AWVALID;
  wire m00_couplers_to_m00_couplers_BREADY;
  wire [1:0]m00_couplers_to_m00_couplers_BRESP;
  wire m00_couplers_to_m00_couplers_BVALID;
  wire [31:0]m00_couplers_to_m00_couplers_RDATA;
  wire m00_couplers_to_m00_couplers_RREADY;
  wire [1:0]m00_couplers_to_m00_couplers_RRESP;
  wire m00_couplers_to_m00_couplers_RVALID;
  wire [31:0]m00_couplers_to_m00_couplers_WDATA;
  wire m00_couplers_to_m00_couplers_WREADY;
  wire [3:0]m00_couplers_to_m00_couplers_WSTRB;
  wire m00_couplers_to_m00_couplers_WVALID;

  assign M_AXI_araddr[39:0] = m00_couplers_to_m00_couplers_ARADDR;
  assign M_AXI_arprot[2:0] = m00_couplers_to_m00_couplers_ARPROT;
  assign M_AXI_arvalid = m00_couplers_to_m00_couplers_ARVALID;
  assign M_AXI_awaddr[39:0] = m00_couplers_to_m00_couplers_AWADDR;
  assign M_AXI_awprot[2:0] = m00_couplers_to_m00_couplers_AWPROT;
  assign M_AXI_awvalid = m00_couplers_to_m00_couplers_AWVALID;
  assign M_AXI_bready = m00_couplers_to_m00_couplers_BREADY;
  assign M_AXI_rready = m00_couplers_to_m00_couplers_RREADY;
  assign M_AXI_wdata[31:0] = m00_couplers_to_m00_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = m00_couplers_to_m00_couplers_WSTRB;
  assign M_AXI_wvalid = m00_couplers_to_m00_couplers_WVALID;
  assign S_AXI_arready = m00_couplers_to_m00_couplers_ARREADY;
  assign S_AXI_awready = m00_couplers_to_m00_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = m00_couplers_to_m00_couplers_BRESP;
  assign S_AXI_bvalid = m00_couplers_to_m00_couplers_BVALID;
  assign S_AXI_rdata[31:0] = m00_couplers_to_m00_couplers_RDATA;
  assign S_AXI_rresp[1:0] = m00_couplers_to_m00_couplers_RRESP;
  assign S_AXI_rvalid = m00_couplers_to_m00_couplers_RVALID;
  assign S_AXI_wready = m00_couplers_to_m00_couplers_WREADY;
  assign m00_couplers_to_m00_couplers_ARADDR = S_AXI_araddr[39:0];
  assign m00_couplers_to_m00_couplers_ARPROT = S_AXI_arprot[2:0];
  assign m00_couplers_to_m00_couplers_ARREADY = M_AXI_arready;
  assign m00_couplers_to_m00_couplers_ARVALID = S_AXI_arvalid;
  assign m00_couplers_to_m00_couplers_AWADDR = S_AXI_awaddr[39:0];
  assign m00_couplers_to_m00_couplers_AWPROT = S_AXI_awprot[2:0];
  assign m00_couplers_to_m00_couplers_AWREADY = M_AXI_awready;
  assign m00_couplers_to_m00_couplers_AWVALID = S_AXI_awvalid;
  assign m00_couplers_to_m00_couplers_BREADY = S_AXI_bready;
  assign m00_couplers_to_m00_couplers_BRESP = M_AXI_bresp[1:0];
  assign m00_couplers_to_m00_couplers_BVALID = M_AXI_bvalid;
  assign m00_couplers_to_m00_couplers_RDATA = M_AXI_rdata[31:0];
  assign m00_couplers_to_m00_couplers_RREADY = S_AXI_rready;
  assign m00_couplers_to_m00_couplers_RRESP = M_AXI_rresp[1:0];
  assign m00_couplers_to_m00_couplers_RVALID = M_AXI_rvalid;
  assign m00_couplers_to_m00_couplers_WDATA = S_AXI_wdata[31:0];
  assign m00_couplers_to_m00_couplers_WREADY = M_AXI_wready;
  assign m00_couplers_to_m00_couplers_WSTRB = S_AXI_wstrb[3:0];
  assign m00_couplers_to_m00_couplers_WVALID = S_AXI_wvalid;
endmodule

module m01_couplers_imp_166PFP6
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [39:0]M_AXI_araddr;
  output [2:0]M_AXI_arprot;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [39:0]M_AXI_awaddr;
  output [2:0]M_AXI_awprot;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [39:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [39:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire [39:0]m01_couplers_to_m01_couplers_ARADDR;
  wire [2:0]m01_couplers_to_m01_couplers_ARPROT;
  wire m01_couplers_to_m01_couplers_ARREADY;
  wire m01_couplers_to_m01_couplers_ARVALID;
  wire [39:0]m01_couplers_to_m01_couplers_AWADDR;
  wire [2:0]m01_couplers_to_m01_couplers_AWPROT;
  wire m01_couplers_to_m01_couplers_AWREADY;
  wire m01_couplers_to_m01_couplers_AWVALID;
  wire m01_couplers_to_m01_couplers_BREADY;
  wire [1:0]m01_couplers_to_m01_couplers_BRESP;
  wire m01_couplers_to_m01_couplers_BVALID;
  wire [31:0]m01_couplers_to_m01_couplers_RDATA;
  wire m01_couplers_to_m01_couplers_RREADY;
  wire [1:0]m01_couplers_to_m01_couplers_RRESP;
  wire m01_couplers_to_m01_couplers_RVALID;
  wire [31:0]m01_couplers_to_m01_couplers_WDATA;
  wire m01_couplers_to_m01_couplers_WREADY;
  wire [3:0]m01_couplers_to_m01_couplers_WSTRB;
  wire m01_couplers_to_m01_couplers_WVALID;

  assign M_AXI_araddr[39:0] = m01_couplers_to_m01_couplers_ARADDR;
  assign M_AXI_arprot[2:0] = m01_couplers_to_m01_couplers_ARPROT;
  assign M_AXI_arvalid = m01_couplers_to_m01_couplers_ARVALID;
  assign M_AXI_awaddr[39:0] = m01_couplers_to_m01_couplers_AWADDR;
  assign M_AXI_awprot[2:0] = m01_couplers_to_m01_couplers_AWPROT;
  assign M_AXI_awvalid = m01_couplers_to_m01_couplers_AWVALID;
  assign M_AXI_bready = m01_couplers_to_m01_couplers_BREADY;
  assign M_AXI_rready = m01_couplers_to_m01_couplers_RREADY;
  assign M_AXI_wdata[31:0] = m01_couplers_to_m01_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = m01_couplers_to_m01_couplers_WSTRB;
  assign M_AXI_wvalid = m01_couplers_to_m01_couplers_WVALID;
  assign S_AXI_arready = m01_couplers_to_m01_couplers_ARREADY;
  assign S_AXI_awready = m01_couplers_to_m01_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = m01_couplers_to_m01_couplers_BRESP;
  assign S_AXI_bvalid = m01_couplers_to_m01_couplers_BVALID;
  assign S_AXI_rdata[31:0] = m01_couplers_to_m01_couplers_RDATA;
  assign S_AXI_rresp[1:0] = m01_couplers_to_m01_couplers_RRESP;
  assign S_AXI_rvalid = m01_couplers_to_m01_couplers_RVALID;
  assign S_AXI_wready = m01_couplers_to_m01_couplers_WREADY;
  assign m01_couplers_to_m01_couplers_ARADDR = S_AXI_araddr[39:0];
  assign m01_couplers_to_m01_couplers_ARPROT = S_AXI_arprot[2:0];
  assign m01_couplers_to_m01_couplers_ARREADY = M_AXI_arready;
  assign m01_couplers_to_m01_couplers_ARVALID = S_AXI_arvalid;
  assign m01_couplers_to_m01_couplers_AWADDR = S_AXI_awaddr[39:0];
  assign m01_couplers_to_m01_couplers_AWPROT = S_AXI_awprot[2:0];
  assign m01_couplers_to_m01_couplers_AWREADY = M_AXI_awready;
  assign m01_couplers_to_m01_couplers_AWVALID = S_AXI_awvalid;
  assign m01_couplers_to_m01_couplers_BREADY = S_AXI_bready;
  assign m01_couplers_to_m01_couplers_BRESP = M_AXI_bresp[1:0];
  assign m01_couplers_to_m01_couplers_BVALID = M_AXI_bvalid;
  assign m01_couplers_to_m01_couplers_RDATA = M_AXI_rdata[31:0];
  assign m01_couplers_to_m01_couplers_RREADY = S_AXI_rready;
  assign m01_couplers_to_m01_couplers_RRESP = M_AXI_rresp[1:0];
  assign m01_couplers_to_m01_couplers_RVALID = M_AXI_rvalid;
  assign m01_couplers_to_m01_couplers_WDATA = S_AXI_wdata[31:0];
  assign m01_couplers_to_m01_couplers_WREADY = M_AXI_wready;
  assign m01_couplers_to_m01_couplers_WSTRB = S_AXI_wstrb[3:0];
  assign m01_couplers_to_m01_couplers_WVALID = S_AXI_wvalid;
endmodule

module m02_couplers_imp_VS6H94
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [39:0]M_AXI_araddr;
  output [2:0]M_AXI_arprot;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [39:0]M_AXI_awaddr;
  output [2:0]M_AXI_awprot;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [39:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [39:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire [39:0]m02_couplers_to_m02_couplers_ARADDR;
  wire [2:0]m02_couplers_to_m02_couplers_ARPROT;
  wire m02_couplers_to_m02_couplers_ARREADY;
  wire m02_couplers_to_m02_couplers_ARVALID;
  wire [39:0]m02_couplers_to_m02_couplers_AWADDR;
  wire [2:0]m02_couplers_to_m02_couplers_AWPROT;
  wire m02_couplers_to_m02_couplers_AWREADY;
  wire m02_couplers_to_m02_couplers_AWVALID;
  wire m02_couplers_to_m02_couplers_BREADY;
  wire [1:0]m02_couplers_to_m02_couplers_BRESP;
  wire m02_couplers_to_m02_couplers_BVALID;
  wire [31:0]m02_couplers_to_m02_couplers_RDATA;
  wire m02_couplers_to_m02_couplers_RREADY;
  wire [1:0]m02_couplers_to_m02_couplers_RRESP;
  wire m02_couplers_to_m02_couplers_RVALID;
  wire [31:0]m02_couplers_to_m02_couplers_WDATA;
  wire m02_couplers_to_m02_couplers_WREADY;
  wire [3:0]m02_couplers_to_m02_couplers_WSTRB;
  wire m02_couplers_to_m02_couplers_WVALID;

  assign M_AXI_araddr[39:0] = m02_couplers_to_m02_couplers_ARADDR;
  assign M_AXI_arprot[2:0] = m02_couplers_to_m02_couplers_ARPROT;
  assign M_AXI_arvalid = m02_couplers_to_m02_couplers_ARVALID;
  assign M_AXI_awaddr[39:0] = m02_couplers_to_m02_couplers_AWADDR;
  assign M_AXI_awprot[2:0] = m02_couplers_to_m02_couplers_AWPROT;
  assign M_AXI_awvalid = m02_couplers_to_m02_couplers_AWVALID;
  assign M_AXI_bready = m02_couplers_to_m02_couplers_BREADY;
  assign M_AXI_rready = m02_couplers_to_m02_couplers_RREADY;
  assign M_AXI_wdata[31:0] = m02_couplers_to_m02_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = m02_couplers_to_m02_couplers_WSTRB;
  assign M_AXI_wvalid = m02_couplers_to_m02_couplers_WVALID;
  assign S_AXI_arready = m02_couplers_to_m02_couplers_ARREADY;
  assign S_AXI_awready = m02_couplers_to_m02_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = m02_couplers_to_m02_couplers_BRESP;
  assign S_AXI_bvalid = m02_couplers_to_m02_couplers_BVALID;
  assign S_AXI_rdata[31:0] = m02_couplers_to_m02_couplers_RDATA;
  assign S_AXI_rresp[1:0] = m02_couplers_to_m02_couplers_RRESP;
  assign S_AXI_rvalid = m02_couplers_to_m02_couplers_RVALID;
  assign S_AXI_wready = m02_couplers_to_m02_couplers_WREADY;
  assign m02_couplers_to_m02_couplers_ARADDR = S_AXI_araddr[39:0];
  assign m02_couplers_to_m02_couplers_ARPROT = S_AXI_arprot[2:0];
  assign m02_couplers_to_m02_couplers_ARREADY = M_AXI_arready;
  assign m02_couplers_to_m02_couplers_ARVALID = S_AXI_arvalid;
  assign m02_couplers_to_m02_couplers_AWADDR = S_AXI_awaddr[39:0];
  assign m02_couplers_to_m02_couplers_AWPROT = S_AXI_awprot[2:0];
  assign m02_couplers_to_m02_couplers_AWREADY = M_AXI_awready;
  assign m02_couplers_to_m02_couplers_AWVALID = S_AXI_awvalid;
  assign m02_couplers_to_m02_couplers_BREADY = S_AXI_bready;
  assign m02_couplers_to_m02_couplers_BRESP = M_AXI_bresp[1:0];
  assign m02_couplers_to_m02_couplers_BVALID = M_AXI_bvalid;
  assign m02_couplers_to_m02_couplers_RDATA = M_AXI_rdata[31:0];
  assign m02_couplers_to_m02_couplers_RREADY = S_AXI_rready;
  assign m02_couplers_to_m02_couplers_RRESP = M_AXI_rresp[1:0];
  assign m02_couplers_to_m02_couplers_RVALID = M_AXI_rvalid;
  assign m02_couplers_to_m02_couplers_WDATA = S_AXI_wdata[31:0];
  assign m02_couplers_to_m02_couplers_WREADY = M_AXI_wready;
  assign m02_couplers_to_m02_couplers_WSTRB = S_AXI_wstrb[3:0];
  assign m02_couplers_to_m02_couplers_WVALID = S_AXI_wvalid;
endmodule

module m03_couplers_imp_17SWZ7D
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [31:0]M_AXI_araddr;
  output [2:0]M_AXI_arprot;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [31:0]M_AXI_awaddr;
  output [2:0]M_AXI_awprot;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [39:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [39:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire M_ACLK_1;
  wire M_ARESETN_1;
  wire S_ACLK_1;
  wire S_ARESETN_1;
  wire [31:0]auto_cc_to_m03_couplers_ARADDR;
  wire [2:0]auto_cc_to_m03_couplers_ARPROT;
  wire auto_cc_to_m03_couplers_ARREADY;
  wire auto_cc_to_m03_couplers_ARVALID;
  wire [31:0]auto_cc_to_m03_couplers_AWADDR;
  wire [2:0]auto_cc_to_m03_couplers_AWPROT;
  wire auto_cc_to_m03_couplers_AWREADY;
  wire auto_cc_to_m03_couplers_AWVALID;
  wire auto_cc_to_m03_couplers_BREADY;
  wire [1:0]auto_cc_to_m03_couplers_BRESP;
  wire auto_cc_to_m03_couplers_BVALID;
  wire [31:0]auto_cc_to_m03_couplers_RDATA;
  wire auto_cc_to_m03_couplers_RREADY;
  wire [1:0]auto_cc_to_m03_couplers_RRESP;
  wire auto_cc_to_m03_couplers_RVALID;
  wire [31:0]auto_cc_to_m03_couplers_WDATA;
  wire auto_cc_to_m03_couplers_WREADY;
  wire [3:0]auto_cc_to_m03_couplers_WSTRB;
  wire auto_cc_to_m03_couplers_WVALID;
  wire [39:0]m03_couplers_to_auto_cc_ARADDR;
  wire [2:0]m03_couplers_to_auto_cc_ARPROT;
  wire m03_couplers_to_auto_cc_ARREADY;
  wire m03_couplers_to_auto_cc_ARVALID;
  wire [39:0]m03_couplers_to_auto_cc_AWADDR;
  wire [2:0]m03_couplers_to_auto_cc_AWPROT;
  wire m03_couplers_to_auto_cc_AWREADY;
  wire m03_couplers_to_auto_cc_AWVALID;
  wire m03_couplers_to_auto_cc_BREADY;
  wire [1:0]m03_couplers_to_auto_cc_BRESP;
  wire m03_couplers_to_auto_cc_BVALID;
  wire [31:0]m03_couplers_to_auto_cc_RDATA;
  wire m03_couplers_to_auto_cc_RREADY;
  wire [1:0]m03_couplers_to_auto_cc_RRESP;
  wire m03_couplers_to_auto_cc_RVALID;
  wire [31:0]m03_couplers_to_auto_cc_WDATA;
  wire m03_couplers_to_auto_cc_WREADY;
  wire [3:0]m03_couplers_to_auto_cc_WSTRB;
  wire m03_couplers_to_auto_cc_WVALID;

  assign M_ACLK_1 = M_ACLK;
  assign M_ARESETN_1 = M_ARESETN;
  assign M_AXI_araddr[31:0] = auto_cc_to_m03_couplers_ARADDR;
  assign M_AXI_arprot[2:0] = auto_cc_to_m03_couplers_ARPROT;
  assign M_AXI_arvalid = auto_cc_to_m03_couplers_ARVALID;
  assign M_AXI_awaddr[31:0] = auto_cc_to_m03_couplers_AWADDR;
  assign M_AXI_awprot[2:0] = auto_cc_to_m03_couplers_AWPROT;
  assign M_AXI_awvalid = auto_cc_to_m03_couplers_AWVALID;
  assign M_AXI_bready = auto_cc_to_m03_couplers_BREADY;
  assign M_AXI_rready = auto_cc_to_m03_couplers_RREADY;
  assign M_AXI_wdata[31:0] = auto_cc_to_m03_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = auto_cc_to_m03_couplers_WSTRB;
  assign M_AXI_wvalid = auto_cc_to_m03_couplers_WVALID;
  assign S_ACLK_1 = S_ACLK;
  assign S_ARESETN_1 = S_ARESETN;
  assign S_AXI_arready = m03_couplers_to_auto_cc_ARREADY;
  assign S_AXI_awready = m03_couplers_to_auto_cc_AWREADY;
  assign S_AXI_bresp[1:0] = m03_couplers_to_auto_cc_BRESP;
  assign S_AXI_bvalid = m03_couplers_to_auto_cc_BVALID;
  assign S_AXI_rdata[31:0] = m03_couplers_to_auto_cc_RDATA;
  assign S_AXI_rresp[1:0] = m03_couplers_to_auto_cc_RRESP;
  assign S_AXI_rvalid = m03_couplers_to_auto_cc_RVALID;
  assign S_AXI_wready = m03_couplers_to_auto_cc_WREADY;
  assign auto_cc_to_m03_couplers_ARREADY = M_AXI_arready;
  assign auto_cc_to_m03_couplers_AWREADY = M_AXI_awready;
  assign auto_cc_to_m03_couplers_BRESP = M_AXI_bresp[1:0];
  assign auto_cc_to_m03_couplers_BVALID = M_AXI_bvalid;
  assign auto_cc_to_m03_couplers_RDATA = M_AXI_rdata[31:0];
  assign auto_cc_to_m03_couplers_RRESP = M_AXI_rresp[1:0];
  assign auto_cc_to_m03_couplers_RVALID = M_AXI_rvalid;
  assign auto_cc_to_m03_couplers_WREADY = M_AXI_wready;
  assign m03_couplers_to_auto_cc_ARADDR = S_AXI_araddr[39:0];
  assign m03_couplers_to_auto_cc_ARPROT = S_AXI_arprot[2:0];
  assign m03_couplers_to_auto_cc_ARVALID = S_AXI_arvalid;
  assign m03_couplers_to_auto_cc_AWADDR = S_AXI_awaddr[39:0];
  assign m03_couplers_to_auto_cc_AWPROT = S_AXI_awprot[2:0];
  assign m03_couplers_to_auto_cc_AWVALID = S_AXI_awvalid;
  assign m03_couplers_to_auto_cc_BREADY = S_AXI_bready;
  assign m03_couplers_to_auto_cc_RREADY = S_AXI_rready;
  assign m03_couplers_to_auto_cc_WDATA = S_AXI_wdata[31:0];
  assign m03_couplers_to_auto_cc_WSTRB = S_AXI_wstrb[3:0];
  assign m03_couplers_to_auto_cc_WVALID = S_AXI_wvalid;
  dpd_jesd_auto_cc_0 auto_cc
       (.m_axi_aclk(M_ACLK_1),
        .m_axi_araddr(auto_cc_to_m03_couplers_ARADDR),
        .m_axi_aresetn(M_ARESETN_1),
        .m_axi_arprot(auto_cc_to_m03_couplers_ARPROT),
        .m_axi_arready(auto_cc_to_m03_couplers_ARREADY),
        .m_axi_arvalid(auto_cc_to_m03_couplers_ARVALID),
        .m_axi_awaddr(auto_cc_to_m03_couplers_AWADDR),
        .m_axi_awprot(auto_cc_to_m03_couplers_AWPROT),
        .m_axi_awready(auto_cc_to_m03_couplers_AWREADY),
        .m_axi_awvalid(auto_cc_to_m03_couplers_AWVALID),
        .m_axi_bready(auto_cc_to_m03_couplers_BREADY),
        .m_axi_bresp(auto_cc_to_m03_couplers_BRESP),
        .m_axi_bvalid(auto_cc_to_m03_couplers_BVALID),
        .m_axi_rdata(auto_cc_to_m03_couplers_RDATA),
        .m_axi_rready(auto_cc_to_m03_couplers_RREADY),
        .m_axi_rresp(auto_cc_to_m03_couplers_RRESP),
        .m_axi_rvalid(auto_cc_to_m03_couplers_RVALID),
        .m_axi_wdata(auto_cc_to_m03_couplers_WDATA),
        .m_axi_wready(auto_cc_to_m03_couplers_WREADY),
        .m_axi_wstrb(auto_cc_to_m03_couplers_WSTRB),
        .m_axi_wvalid(auto_cc_to_m03_couplers_WVALID),
        .s_axi_aclk(S_ACLK_1),
        .s_axi_araddr(m03_couplers_to_auto_cc_ARADDR[31:0]),
        .s_axi_aresetn(S_ARESETN_1),
        .s_axi_arprot(m03_couplers_to_auto_cc_ARPROT),
        .s_axi_arready(m03_couplers_to_auto_cc_ARREADY),
        .s_axi_arvalid(m03_couplers_to_auto_cc_ARVALID),
        .s_axi_awaddr(m03_couplers_to_auto_cc_AWADDR[31:0]),
        .s_axi_awprot(m03_couplers_to_auto_cc_AWPROT),
        .s_axi_awready(m03_couplers_to_auto_cc_AWREADY),
        .s_axi_awvalid(m03_couplers_to_auto_cc_AWVALID),
        .s_axi_bready(m03_couplers_to_auto_cc_BREADY),
        .s_axi_bresp(m03_couplers_to_auto_cc_BRESP),
        .s_axi_bvalid(m03_couplers_to_auto_cc_BVALID),
        .s_axi_rdata(m03_couplers_to_auto_cc_RDATA),
        .s_axi_rready(m03_couplers_to_auto_cc_RREADY),
        .s_axi_rresp(m03_couplers_to_auto_cc_RRESP),
        .s_axi_rvalid(m03_couplers_to_auto_cc_RVALID),
        .s_axi_wdata(m03_couplers_to_auto_cc_WDATA),
        .s_axi_wready(m03_couplers_to_auto_cc_WREADY),
        .s_axi_wstrb(m03_couplers_to_auto_cc_WSTRB),
        .s_axi_wvalid(m03_couplers_to_auto_cc_WVALID));
endmodule

module m04_couplers_imp_YNZP0D
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [39:0]M_AXI_araddr;
  output [2:0]M_AXI_arprot;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [39:0]M_AXI_awaddr;
  output [2:0]M_AXI_awprot;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [39:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [39:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire [39:0]m04_couplers_to_m04_couplers_ARADDR;
  wire [2:0]m04_couplers_to_m04_couplers_ARPROT;
  wire m04_couplers_to_m04_couplers_ARREADY;
  wire m04_couplers_to_m04_couplers_ARVALID;
  wire [39:0]m04_couplers_to_m04_couplers_AWADDR;
  wire [2:0]m04_couplers_to_m04_couplers_AWPROT;
  wire m04_couplers_to_m04_couplers_AWREADY;
  wire m04_couplers_to_m04_couplers_AWVALID;
  wire m04_couplers_to_m04_couplers_BREADY;
  wire [1:0]m04_couplers_to_m04_couplers_BRESP;
  wire m04_couplers_to_m04_couplers_BVALID;
  wire [31:0]m04_couplers_to_m04_couplers_RDATA;
  wire m04_couplers_to_m04_couplers_RREADY;
  wire [1:0]m04_couplers_to_m04_couplers_RRESP;
  wire m04_couplers_to_m04_couplers_RVALID;
  wire [31:0]m04_couplers_to_m04_couplers_WDATA;
  wire m04_couplers_to_m04_couplers_WREADY;
  wire [3:0]m04_couplers_to_m04_couplers_WSTRB;
  wire m04_couplers_to_m04_couplers_WVALID;

  assign M_AXI_araddr[39:0] = m04_couplers_to_m04_couplers_ARADDR;
  assign M_AXI_arprot[2:0] = m04_couplers_to_m04_couplers_ARPROT;
  assign M_AXI_arvalid = m04_couplers_to_m04_couplers_ARVALID;
  assign M_AXI_awaddr[39:0] = m04_couplers_to_m04_couplers_AWADDR;
  assign M_AXI_awprot[2:0] = m04_couplers_to_m04_couplers_AWPROT;
  assign M_AXI_awvalid = m04_couplers_to_m04_couplers_AWVALID;
  assign M_AXI_bready = m04_couplers_to_m04_couplers_BREADY;
  assign M_AXI_rready = m04_couplers_to_m04_couplers_RREADY;
  assign M_AXI_wdata[31:0] = m04_couplers_to_m04_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = m04_couplers_to_m04_couplers_WSTRB;
  assign M_AXI_wvalid = m04_couplers_to_m04_couplers_WVALID;
  assign S_AXI_arready = m04_couplers_to_m04_couplers_ARREADY;
  assign S_AXI_awready = m04_couplers_to_m04_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = m04_couplers_to_m04_couplers_BRESP;
  assign S_AXI_bvalid = m04_couplers_to_m04_couplers_BVALID;
  assign S_AXI_rdata[31:0] = m04_couplers_to_m04_couplers_RDATA;
  assign S_AXI_rresp[1:0] = m04_couplers_to_m04_couplers_RRESP;
  assign S_AXI_rvalid = m04_couplers_to_m04_couplers_RVALID;
  assign S_AXI_wready = m04_couplers_to_m04_couplers_WREADY;
  assign m04_couplers_to_m04_couplers_ARADDR = S_AXI_araddr[39:0];
  assign m04_couplers_to_m04_couplers_ARPROT = S_AXI_arprot[2:0];
  assign m04_couplers_to_m04_couplers_ARREADY = M_AXI_arready;
  assign m04_couplers_to_m04_couplers_ARVALID = S_AXI_arvalid;
  assign m04_couplers_to_m04_couplers_AWADDR = S_AXI_awaddr[39:0];
  assign m04_couplers_to_m04_couplers_AWPROT = S_AXI_awprot[2:0];
  assign m04_couplers_to_m04_couplers_AWREADY = M_AXI_awready;
  assign m04_couplers_to_m04_couplers_AWVALID = S_AXI_awvalid;
  assign m04_couplers_to_m04_couplers_BREADY = S_AXI_bready;
  assign m04_couplers_to_m04_couplers_BRESP = M_AXI_bresp[1:0];
  assign m04_couplers_to_m04_couplers_BVALID = M_AXI_bvalid;
  assign m04_couplers_to_m04_couplers_RDATA = M_AXI_rdata[31:0];
  assign m04_couplers_to_m04_couplers_RREADY = S_AXI_rready;
  assign m04_couplers_to_m04_couplers_RRESP = M_AXI_rresp[1:0];
  assign m04_couplers_to_m04_couplers_RVALID = M_AXI_rvalid;
  assign m04_couplers_to_m04_couplers_WDATA = S_AXI_wdata[31:0];
  assign m04_couplers_to_m04_couplers_WREADY = M_AXI_wready;
  assign m04_couplers_to_m04_couplers_WSTRB = S_AXI_wstrb[3:0];
  assign m04_couplers_to_m04_couplers_WVALID = S_AXI_wvalid;
endmodule

module rf_subsystem_imp_16V1NTK
   (S_AXI1_araddr,
    S_AXI1_arprot,
    S_AXI1_arready,
    S_AXI1_arvalid,
    S_AXI1_awaddr,
    S_AXI1_awprot,
    S_AXI1_awready,
    S_AXI1_awvalid,
    S_AXI1_bready,
    S_AXI1_bresp,
    S_AXI1_bvalid,
    S_AXI1_rdata,
    S_AXI1_rready,
    S_AXI1_rresp,
    S_AXI1_rvalid,
    S_AXI1_wdata,
    S_AXI1_wready,
    S_AXI1_wstrb,
    S_AXI1_wvalid,
    S_AXI2_araddr,
    S_AXI2_arprot,
    S_AXI2_arready,
    S_AXI2_arvalid,
    S_AXI2_awaddr,
    S_AXI2_awprot,
    S_AXI2_awready,
    S_AXI2_awvalid,
    S_AXI2_bready,
    S_AXI2_bresp,
    S_AXI2_bvalid,
    S_AXI2_rdata,
    S_AXI2_rready,
    S_AXI2_rresp,
    S_AXI2_rvalid,
    S_AXI2_wdata,
    S_AXI2_wready,
    S_AXI2_wstrb,
    S_AXI2_wvalid,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid,
    aresetn,
    cfr_axis_tdata,
    cfr_axis_tlast,
    cfr_axis_tready,
    cfr_axis_tuser,
    cfr_axis_tvalid,
    clk_1x_out,
    clk_245M,
    clk_491M,
    cpll_refclk_0,
    fb_ctrl,
    fre_modfy_flag,
    gt_powergood,
    jesd_rx_err,
    led_test_0,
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
    pwr_orx_data,
    pwr_sts_flag,
    pwr_sts_infor,
    pwr_tx_data,
    qpll0_refclk_0,
    qpll1_refclk_0,
    rd_data,
    rd_vld,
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
    s_axi_aresetn,
    srx_cfg_user,
    srx_cfg_vld,
    sysref,
    tx_core_clk,
    tx_data,
    tx_orx_map,
    tx_sync_0,
    tx_valid,
    txn_out_0,
    txoutclk,
    txp_out_0,
    wr_rd_data,
    wr_rd_vld);
  input [39:0]S_AXI1_araddr;
  input [2:0]S_AXI1_arprot;
  output S_AXI1_arready;
  input S_AXI1_arvalid;
  input [39:0]S_AXI1_awaddr;
  input [2:0]S_AXI1_awprot;
  output S_AXI1_awready;
  input S_AXI1_awvalid;
  input S_AXI1_bready;
  output [1:0]S_AXI1_bresp;
  output S_AXI1_bvalid;
  output [31:0]S_AXI1_rdata;
  input S_AXI1_rready;
  output [1:0]S_AXI1_rresp;
  output S_AXI1_rvalid;
  input [31:0]S_AXI1_wdata;
  output S_AXI1_wready;
  input [3:0]S_AXI1_wstrb;
  input S_AXI1_wvalid;
  input [39:0]S_AXI2_araddr;
  input [2:0]S_AXI2_arprot;
  output S_AXI2_arready;
  input S_AXI2_arvalid;
  input [39:0]S_AXI2_awaddr;
  input [2:0]S_AXI2_awprot;
  output S_AXI2_awready;
  input S_AXI2_awvalid;
  input S_AXI2_bready;
  output [1:0]S_AXI2_bresp;
  output S_AXI2_bvalid;
  output [31:0]S_AXI2_rdata;
  input S_AXI2_rready;
  output [1:0]S_AXI2_rresp;
  output S_AXI2_rvalid;
  input [31:0]S_AXI2_wdata;
  output S_AXI2_wready;
  input [3:0]S_AXI2_wstrb;
  input S_AXI2_wvalid;
  input [39:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [39:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;
  input aresetn;
  input [127:0]cfr_axis_tdata;
  input cfr_axis_tlast;
  output cfr_axis_tready;
  input [31:0]cfr_axis_tuser;
  input cfr_axis_tvalid;
  input clk_1x_out;
  input clk_245M;
  input clk_491M;
  input cpll_refclk_0;
  output [2:0]fb_ctrl;
  input fre_modfy_flag;
  output gt_powergood;
  output [16:0]jesd_rx_err;
  output [1:0]led_test_0;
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
  output [31:0]pwr_orx_data;
  output pwr_sts_flag;
  output [7:0]pwr_sts_infor;
  output [127:0]pwr_tx_data;
  input qpll0_refclk_0;
  input qpll1_refclk_0;
  input [31:0]rd_data;
  input rd_vld;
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
  input s_axi_aresetn;
  output [7:0]srx_cfg_user;
  output [15:0]srx_cfg_vld;
  input sysref;
  input tx_core_clk;
  output [127:0]tx_data;
  input [7:0]tx_orx_map;
  input tx_sync_0;
  output tx_valid;
  output [3:0]txn_out_0;
  output txoutclk;
  output [3:0]txp_out_0;
  output [42:0]wr_rd_data;
  output wr_rd_vld;

  wire [127:0]CPG_1_m_axis_dout_TDATA;
  wire CPG_1_m_axis_dout_TLAST;
  wire CPG_1_m_axis_dout_TREADY;
  wire [31:0]CPG_1_m_axis_dout_TUSER;
  wire CPG_1_m_axis_dout_TVALID;
  wire Net;
  wire Net1;
  wire [39:0]axi_interconnect_0_M00_AXI_ARADDR;
  wire [2:0]axi_interconnect_0_M00_AXI_ARPROT;
  wire axi_interconnect_0_M00_AXI_ARREADY;
  wire axi_interconnect_0_M00_AXI_ARVALID;
  wire [39:0]axi_interconnect_0_M00_AXI_AWADDR;
  wire [2:0]axi_interconnect_0_M00_AXI_AWPROT;
  wire axi_interconnect_0_M00_AXI_AWREADY;
  wire axi_interconnect_0_M00_AXI_AWVALID;
  wire axi_interconnect_0_M00_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M00_AXI_BRESP;
  wire axi_interconnect_0_M00_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M00_AXI_RDATA;
  wire axi_interconnect_0_M00_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M00_AXI_RRESP;
  wire axi_interconnect_0_M00_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M00_AXI_WDATA;
  wire axi_interconnect_0_M00_AXI_WREADY;
  wire [3:0]axi_interconnect_0_M00_AXI_WSTRB;
  wire axi_interconnect_0_M00_AXI_WVALID;
  wire [39:0]axi_interconnect_0_M01_AXI_ARADDR;
  wire [2:0]axi_interconnect_0_M01_AXI_ARPROT;
  wire axi_interconnect_0_M01_AXI_ARREADY;
  wire axi_interconnect_0_M01_AXI_ARVALID;
  wire [39:0]axi_interconnect_0_M01_AXI_AWADDR;
  wire [2:0]axi_interconnect_0_M01_AXI_AWPROT;
  wire axi_interconnect_0_M01_AXI_AWREADY;
  wire axi_interconnect_0_M01_AXI_AWVALID;
  wire axi_interconnect_0_M01_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M01_AXI_BRESP;
  wire axi_interconnect_0_M01_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M01_AXI_RDATA;
  wire axi_interconnect_0_M01_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M01_AXI_RRESP;
  wire axi_interconnect_0_M01_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M01_AXI_WDATA;
  wire axi_interconnect_0_M01_AXI_WREADY;
  wire [3:0]axi_interconnect_0_M01_AXI_WSTRB;
  wire axi_interconnect_0_M01_AXI_WVALID;
  wire [39:0]axi_interconnect_0_M02_AXI_ARADDR;
  wire [2:0]axi_interconnect_0_M02_AXI_ARPROT;
  wire axi_interconnect_0_M02_AXI_ARREADY;
  wire axi_interconnect_0_M02_AXI_ARVALID;
  wire [39:0]axi_interconnect_0_M02_AXI_AWADDR;
  wire [2:0]axi_interconnect_0_M02_AXI_AWPROT;
  wire axi_interconnect_0_M02_AXI_AWREADY;
  wire axi_interconnect_0_M02_AXI_AWVALID;
  wire axi_interconnect_0_M02_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M02_AXI_BRESP;
  wire axi_interconnect_0_M02_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M02_AXI_RDATA;
  wire axi_interconnect_0_M02_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M02_AXI_RRESP;
  wire axi_interconnect_0_M02_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M02_AXI_WDATA;
  wire axi_interconnect_0_M02_AXI_WREADY;
  wire [3:0]axi_interconnect_0_M02_AXI_WSTRB;
  wire axi_interconnect_0_M02_AXI_WVALID;
  wire clk_wiz_0_clk_1x_out;
  wire clk_wiz_1_clk_245M;
  wire clk_wiz_1_clk_491M;
  wire cpll_refclk_0_1;
  wire [31:0]dpd_reg_M_AXI_ARADDR;
  wire dpd_reg_M_AXI_ARREADY;
  wire dpd_reg_M_AXI_ARVALID;
  wire [31:0]dpd_reg_M_AXI_AWADDR;
  wire dpd_reg_M_AXI_AWREADY;
  wire dpd_reg_M_AXI_AWVALID;
  wire dpd_reg_M_AXI_BREADY;
  wire [1:0]dpd_reg_M_AXI_BRESP;
  wire dpd_reg_M_AXI_BVALID;
  wire [31:0]dpd_reg_M_AXI_RDATA;
  wire dpd_reg_M_AXI_RREADY;
  wire [1:0]dpd_reg_M_AXI_RRESP;
  wire dpd_reg_M_AXI_RVALID;
  wire [31:0]dpd_reg_M_AXI_WDATA;
  wire dpd_reg_M_AXI_WREADY;
  wire dpd_reg_M_AXI_WVALID;
  wire fre_modfy_flag_0_1;
  wire [31:0]fun_crossbar1_M00_AXI_ARADDR;
  wire fun_crossbar1_M00_AXI_ARREADY;
  wire [0:0]fun_crossbar1_M00_AXI_ARVALID;
  wire [31:0]fun_crossbar1_M00_AXI_AWADDR;
  wire fun_crossbar1_M00_AXI_AWREADY;
  wire [0:0]fun_crossbar1_M00_AXI_AWVALID;
  wire [0:0]fun_crossbar1_M00_AXI_BREADY;
  wire [1:0]fun_crossbar1_M00_AXI_BRESP;
  wire fun_crossbar1_M00_AXI_BVALID;
  wire [31:0]fun_crossbar1_M00_AXI_RDATA;
  wire [0:0]fun_crossbar1_M00_AXI_RREADY;
  wire [1:0]fun_crossbar1_M00_AXI_RRESP;
  wire fun_crossbar1_M00_AXI_RVALID;
  wire [31:0]fun_crossbar1_M00_AXI_WDATA;
  wire fun_crossbar1_M00_AXI_WREADY;
  wire [3:0]fun_crossbar1_M00_AXI_WSTRB;
  wire [0:0]fun_crossbar1_M00_AXI_WVALID;
  wire [63:32]fun_crossbar1_M01_AXI_ARADDR;
  wire fun_crossbar1_M01_AXI_ARREADY;
  wire [1:1]fun_crossbar1_M01_AXI_ARVALID;
  wire [63:32]fun_crossbar1_M01_AXI_AWADDR;
  wire fun_crossbar1_M01_AXI_AWREADY;
  wire [1:1]fun_crossbar1_M01_AXI_AWVALID;
  wire [1:1]fun_crossbar1_M01_AXI_BREADY;
  wire [1:0]fun_crossbar1_M01_AXI_BRESP;
  wire fun_crossbar1_M01_AXI_BVALID;
  wire [31:0]fun_crossbar1_M01_AXI_RDATA;
  wire [1:1]fun_crossbar1_M01_AXI_RREADY;
  wire [1:0]fun_crossbar1_M01_AXI_RRESP;
  wire fun_crossbar1_M01_AXI_RVALID;
  wire [63:32]fun_crossbar1_M01_AXI_WDATA;
  wire fun_crossbar1_M01_AXI_WREADY;
  wire [7:4]fun_crossbar1_M01_AXI_WSTRB;
  wire [1:1]fun_crossbar1_M01_AXI_WVALID;
  wire [3:0]jesd204_phy_0_gt0_rx_rxcharisk;
  wire [31:0]jesd204_phy_0_gt0_rx_rxdata;
  wire [3:0]jesd204_phy_0_gt0_rx_rxdisperr;
  wire [3:0]jesd204_phy_0_gt0_rx_rxnotintable;
  wire [3:0]jesd204_phy_0_gt1_rx_rxcharisk;
  wire [31:0]jesd204_phy_0_gt1_rx_rxdata;
  wire [3:0]jesd204_phy_0_gt1_rx_rxdisperr;
  wire [3:0]jesd204_phy_0_gt1_rx_rxnotintable;
  wire jesd204_phy_0_gt_powergood;
  wire jesd204_phy_0_rx_reset_done;
  wire jesd204_phy_0_rxoutclk;
  wire jesd204_phy_0_tx_reset_done;
  wire [3:0]jesd204_phy_0_txn_out;
  wire jesd204_phy_0_txoutclk;
  wire [3:0]jesd204_phy_0_txp_out;
  wire jesd204_rx_rx_aresetn;
  wire [3:0]jesd204_rx_rx_end_of_frame;
  wire [3:0]jesd204_rx_rx_end_of_multiframe;
  wire [7:0]jesd204_rx_rx_frame_error;
  wire jesd204_rx_rx_reset_gt;
  wire [3:0]jesd204_rx_rx_start_of_frame;
  wire [3:0]jesd204_rx_rx_start_of_multiframe;
  wire jesd204_rx_rx_sync;
  wire [63:0]jesd204_rx_rx_tdata;
  wire jesd204_rx_rx_tvalid;
  wire jesd204_rx_rxencommaalign_out;
  wire [3:0]jesd204_tx_gt0_tx_txcharisk;
  wire [31:0]jesd204_tx_gt0_tx_txdata;
  wire [3:0]jesd204_tx_gt1_tx_txcharisk;
  wire [31:0]jesd204_tx_gt1_tx_txdata;
  wire [3:0]jesd204_tx_gt2_tx_txcharisk;
  wire [31:0]jesd204_tx_gt2_tx_txdata;
  wire [3:0]jesd204_tx_gt3_tx_txcharisk;
  wire [31:0]jesd204_tx_gt3_tx_txdata;
  wire [3:0]jesd204_tx_gt_prbssel_out;
  wire jesd204_tx_tx_aresetn;
  wire jesd204_tx_tx_reset_gt;
  wire [3:0]jesd204_tx_tx_start_of_frame;
  wire [3:0]jesd204_tx_tx_start_of_multiframe;
  wire jesd204_tx_tx_tready;
  wire orx_0_flag_0_1;
  wire [63:0]orx_conver_top_0_axis_srx_TDATA;
  wire orx_conver_top_0_axis_srx_TREADY;
  wire [7:0]orx_conver_top_0_axis_srx_TUSER;
  wire orx_conver_top_0_axis_srx_TVALID;
  wire [2:0]orx_conver_top_0_fb_ctrl;
  wire orx_conver_top_0_orx_1_ctrl;
  wire orx_conver_top_0_orx_1_enable;
  wire orx_conver_top_0_orx_1_select;
  wire orx_conver_top_0_orx_3_enable;
  wire orx_conver_top_0_orx_3_select;
  wire [31:0]orx_conver_top_0_pwr_orx_data;
  wire orx_conver_top_0_pwr_sts_flag;
  wire [7:0]orx_conver_top_0_pwr_sts_infor;
  wire [63:32]pre_crossbar_M01_AXI_ARADDR;
  wire pre_crossbar_M01_AXI_ARREADY;
  wire [1:1]pre_crossbar_M01_AXI_ARVALID;
  wire [63:32]pre_crossbar_M01_AXI_AWADDR;
  wire pre_crossbar_M01_AXI_AWREADY;
  wire [1:1]pre_crossbar_M01_AXI_AWVALID;
  wire [1:1]pre_crossbar_M01_AXI_BREADY;
  wire [1:0]pre_crossbar_M01_AXI_BRESP;
  wire pre_crossbar_M01_AXI_BVALID;
  wire [31:0]pre_crossbar_M01_AXI_RDATA;
  wire [1:1]pre_crossbar_M01_AXI_RREADY;
  wire [1:0]pre_crossbar_M01_AXI_RRESP;
  wire pre_crossbar_M01_AXI_RVALID;
  wire [63:32]pre_crossbar_M01_AXI_WDATA;
  wire pre_crossbar_M01_AXI_WREADY;
  wire [1:1]pre_crossbar_M01_AXI_WVALID;
  wire [31:0]pre_reg_M_AXI_ARADDR;
  wire [2:0]pre_reg_M_AXI_ARPROT;
  wire [0:0]pre_reg_M_AXI_ARREADY;
  wire pre_reg_M_AXI_ARVALID;
  wire [31:0]pre_reg_M_AXI_AWADDR;
  wire [2:0]pre_reg_M_AXI_AWPROT;
  wire [0:0]pre_reg_M_AXI_AWREADY;
  wire pre_reg_M_AXI_AWVALID;
  wire pre_reg_M_AXI_BREADY;
  wire [1:0]pre_reg_M_AXI_BRESP;
  wire [0:0]pre_reg_M_AXI_BVALID;
  wire [31:0]pre_reg_M_AXI_RDATA;
  wire pre_reg_M_AXI_RREADY;
  wire [1:0]pre_reg_M_AXI_RRESP;
  wire [0:0]pre_reg_M_AXI_RVALID;
  wire [31:0]pre_reg_M_AXI_WDATA;
  wire [0:0]pre_reg_M_AXI_WREADY;
  wire [3:0]pre_reg_M_AXI_WSTRB;
  wire pre_reg_M_AXI_WVALID;
  wire proc_sys_reset_0_peripheral_aresetn;
  wire proc_sys_reset_0_peripheral_reset;
  wire qpll0_refclk_0_1;
  wire qpll1_refclk_0_1;
  wire [31:0]rd_data_0_1;
  wire rd_vld_0_1;
  wire [95:64]rf_crossbar_M02_AXI_ARADDR;
  wire rf_crossbar_M02_AXI_ARREADY;
  wire [2:2]rf_crossbar_M02_AXI_ARVALID;
  wire [95:64]rf_crossbar_M02_AXI_AWADDR;
  wire rf_crossbar_M02_AXI_AWREADY;
  wire [2:2]rf_crossbar_M02_AXI_AWVALID;
  wire [2:2]rf_crossbar_M02_AXI_BREADY;
  wire [1:0]rf_crossbar_M02_AXI_BRESP;
  wire rf_crossbar_M02_AXI_BVALID;
  wire [31:0]rf_crossbar_M02_AXI_RDATA;
  wire [2:2]rf_crossbar_M02_AXI_RREADY;
  wire [1:0]rf_crossbar_M02_AXI_RRESP;
  wire rf_crossbar_M02_AXI_RVALID;
  wire [95:64]rf_crossbar_M02_AXI_WDATA;
  wire rf_crossbar_M02_AXI_WREADY;
  wire [2:2]rf_crossbar_M02_AXI_WVALID;
  wire [31:0]rf_reg_M_AXI_ARADDR;
  wire [2:0]rf_reg_M_AXI_ARPROT;
  wire [0:0]rf_reg_M_AXI_ARREADY;
  wire rf_reg_M_AXI_ARVALID;
  wire [31:0]rf_reg_M_AXI_AWADDR;
  wire [2:0]rf_reg_M_AXI_AWPROT;
  wire [0:0]rf_reg_M_AXI_AWREADY;
  wire rf_reg_M_AXI_AWVALID;
  wire rf_reg_M_AXI_BREADY;
  wire [1:0]rf_reg_M_AXI_BRESP;
  wire [0:0]rf_reg_M_AXI_BVALID;
  wire [31:0]rf_reg_M_AXI_RDATA;
  wire rf_reg_M_AXI_RREADY;
  wire [1:0]rf_reg_M_AXI_RRESP;
  wire [0:0]rf_reg_M_AXI_RVALID;
  wire [31:0]rf_reg_M_AXI_WDATA;
  wire [0:0]rf_reg_M_AXI_WREADY;
  wire [3:0]rf_reg_M_AXI_WSTRB;
  wire rf_reg_M_AXI_WVALID;
  wire rst_sync_0_1;
  wire [16:0]rx_conver_top_jesd_rx_err;
  wire [63:0]rx_conver_top_rx_sum_square;
  wire rx_conver_top_rx_sum_square_vld;
  wire [127:0]rx_conver_top_tx_data;
  wire rx_conver_top_tx_valid;
  wire rx_core_clk_0_1;
  wire [15:0]rx_meter_point_0_1;
  wire rx_power_trigger_0_1;
  wire [7:0]rx_tx_enable_0_1;
  wire [3:0]rxn_in_0_1;
  wire [3:0]rxp_in_0_1;
  wire [7:0]s_axi_lite_0_chan_num;
  wire s_axi_lite_0_cpg_resetn;
  wire [1:0]s_axi_lite_0_led_test;
  wire s_axi_lite_0_recv_en;
  wire [7:0]s_axi_lite_0_srx_cfg_user;
  wire [15:0]s_axi_lite_0_srx_cfg_vld;
  wire [3:0]s_axi_lite_0_test_valid;
  wire [42:0]s_axi_lite_0_wr_rd_data;
  wire s_axi_lite_0_wr_rd_vld;
  wire [127:0]s_axis_din_0_1_TDATA;
  wire s_axis_din_0_1_TLAST;
  wire s_axis_din_0_1_TREADY;
  wire [31:0]s_axis_din_0_1_TUSER;
  wire s_axis_din_0_1_TVALID;
  wire [127:0]tx_conver_top_0_pwr_tx_data;
  wire [127:0]tx_conver_top_0_tx_data;
  wire tx_core_clk_0_1;
  wire [7:0]tx_orx_map_0_1;
  wire tx_sync_0_1;
  wire tx_sysref_0_1;
  wire [7:0]xlconstant_2_dout;
  wire [0:0]xlconstant_3_dout;
  wire [127:0]NLW_pre_crossbar_m_axi_araddr_UNCONNECTED;
  wire [3:0]NLW_pre_crossbar_m_axi_arvalid_UNCONNECTED;
  wire [127:0]NLW_pre_crossbar_m_axi_awaddr_UNCONNECTED;
  wire [3:0]NLW_pre_crossbar_m_axi_awvalid_UNCONNECTED;
  wire [3:0]NLW_pre_crossbar_m_axi_bready_UNCONNECTED;
  wire [3:0]NLW_pre_crossbar_m_axi_rready_UNCONNECTED;
  wire [127:0]NLW_pre_crossbar_m_axi_wdata_UNCONNECTED;
  wire [3:0]NLW_pre_crossbar_m_axi_wvalid_UNCONNECTED;

  assign S_AXI1_arready = axi_interconnect_0_M00_AXI_ARREADY;
  assign S_AXI1_awready = axi_interconnect_0_M00_AXI_AWREADY;
  assign S_AXI1_bresp[1:0] = axi_interconnect_0_M00_AXI_BRESP;
  assign S_AXI1_bvalid = axi_interconnect_0_M00_AXI_BVALID;
  assign S_AXI1_rdata[31:0] = axi_interconnect_0_M00_AXI_RDATA;
  assign S_AXI1_rresp[1:0] = axi_interconnect_0_M00_AXI_RRESP;
  assign S_AXI1_rvalid = axi_interconnect_0_M00_AXI_RVALID;
  assign S_AXI1_wready = axi_interconnect_0_M00_AXI_WREADY;
  assign S_AXI2_arready = axi_interconnect_0_M02_AXI_ARREADY;
  assign S_AXI2_awready = axi_interconnect_0_M02_AXI_AWREADY;
  assign S_AXI2_bresp[1:0] = axi_interconnect_0_M02_AXI_BRESP;
  assign S_AXI2_bvalid = axi_interconnect_0_M02_AXI_BVALID;
  assign S_AXI2_rdata[31:0] = axi_interconnect_0_M02_AXI_RDATA;
  assign S_AXI2_rresp[1:0] = axi_interconnect_0_M02_AXI_RRESP;
  assign S_AXI2_rvalid = axi_interconnect_0_M02_AXI_RVALID;
  assign S_AXI2_wready = axi_interconnect_0_M02_AXI_WREADY;
  assign S_AXI_arready = axi_interconnect_0_M01_AXI_ARREADY;
  assign S_AXI_awready = axi_interconnect_0_M01_AXI_AWREADY;
  assign S_AXI_bresp[1:0] = axi_interconnect_0_M01_AXI_BRESP;
  assign S_AXI_bvalid = axi_interconnect_0_M01_AXI_BVALID;
  assign S_AXI_rdata[31:0] = axi_interconnect_0_M01_AXI_RDATA;
  assign S_AXI_rresp[1:0] = axi_interconnect_0_M01_AXI_RRESP;
  assign S_AXI_rvalid = axi_interconnect_0_M01_AXI_RVALID;
  assign S_AXI_wready = axi_interconnect_0_M01_AXI_WREADY;
  assign axi_interconnect_0_M00_AXI_ARADDR = S_AXI1_araddr[39:0];
  assign axi_interconnect_0_M00_AXI_ARPROT = S_AXI1_arprot[2:0];
  assign axi_interconnect_0_M00_AXI_ARVALID = S_AXI1_arvalid;
  assign axi_interconnect_0_M00_AXI_AWADDR = S_AXI1_awaddr[39:0];
  assign axi_interconnect_0_M00_AXI_AWPROT = S_AXI1_awprot[2:0];
  assign axi_interconnect_0_M00_AXI_AWVALID = S_AXI1_awvalid;
  assign axi_interconnect_0_M00_AXI_BREADY = S_AXI1_bready;
  assign axi_interconnect_0_M00_AXI_RREADY = S_AXI1_rready;
  assign axi_interconnect_0_M00_AXI_WDATA = S_AXI1_wdata[31:0];
  assign axi_interconnect_0_M00_AXI_WSTRB = S_AXI1_wstrb[3:0];
  assign axi_interconnect_0_M00_AXI_WVALID = S_AXI1_wvalid;
  assign axi_interconnect_0_M01_AXI_ARADDR = S_AXI_araddr[39:0];
  assign axi_interconnect_0_M01_AXI_ARPROT = S_AXI_arprot[2:0];
  assign axi_interconnect_0_M01_AXI_ARVALID = S_AXI_arvalid;
  assign axi_interconnect_0_M01_AXI_AWADDR = S_AXI_awaddr[39:0];
  assign axi_interconnect_0_M01_AXI_AWPROT = S_AXI_awprot[2:0];
  assign axi_interconnect_0_M01_AXI_AWVALID = S_AXI_awvalid;
  assign axi_interconnect_0_M01_AXI_BREADY = S_AXI_bready;
  assign axi_interconnect_0_M01_AXI_RREADY = S_AXI_rready;
  assign axi_interconnect_0_M01_AXI_WDATA = S_AXI_wdata[31:0];
  assign axi_interconnect_0_M01_AXI_WSTRB = S_AXI_wstrb[3:0];
  assign axi_interconnect_0_M01_AXI_WVALID = S_AXI_wvalid;
  assign axi_interconnect_0_M02_AXI_ARADDR = S_AXI2_araddr[39:0];
  assign axi_interconnect_0_M02_AXI_ARPROT = S_AXI2_arprot[2:0];
  assign axi_interconnect_0_M02_AXI_ARVALID = S_AXI2_arvalid;
  assign axi_interconnect_0_M02_AXI_AWADDR = S_AXI2_awaddr[39:0];
  assign axi_interconnect_0_M02_AXI_AWPROT = S_AXI2_awprot[2:0];
  assign axi_interconnect_0_M02_AXI_AWVALID = S_AXI2_awvalid;
  assign axi_interconnect_0_M02_AXI_BREADY = S_AXI2_bready;
  assign axi_interconnect_0_M02_AXI_RREADY = S_AXI2_rready;
  assign axi_interconnect_0_M02_AXI_WDATA = S_AXI2_wdata[31:0];
  assign axi_interconnect_0_M02_AXI_WSTRB = S_AXI2_wstrb[3:0];
  assign axi_interconnect_0_M02_AXI_WVALID = S_AXI2_wvalid;
  assign cfr_axis_tready = s_axis_din_0_1_TREADY;
  assign clk_wiz_0_clk_1x_out = clk_1x_out;
  assign clk_wiz_1_clk_245M = clk_245M;
  assign clk_wiz_1_clk_491M = clk_491M;
  assign cpll_refclk_0_1 = cpll_refclk_0;
  assign fb_ctrl[2:0] = orx_conver_top_0_fb_ctrl;
  assign fre_modfy_flag_0_1 = fre_modfy_flag;
  assign gt_powergood = jesd204_phy_0_gt_powergood;
  assign jesd_rx_err[16:0] = rx_conver_top_jesd_rx_err;
  assign led_test_0[1:0] = s_axi_lite_0_led_test;
  assign orx_0_flag_0_1 = orx_0_flag;
  assign orx_1_ctrl = orx_conver_top_0_orx_1_ctrl;
  assign orx_1_enable = orx_conver_top_0_orx_1_enable;
  assign orx_1_select = orx_conver_top_0_orx_1_select;
  assign orx_3_enable = orx_conver_top_0_orx_3_enable;
  assign orx_3_select = orx_conver_top_0_orx_3_select;
  assign orx_axis_tdata[63:0] = orx_conver_top_0_axis_srx_TDATA;
  assign orx_axis_tuser[7:0] = orx_conver_top_0_axis_srx_TUSER;
  assign orx_axis_tvalid = orx_conver_top_0_axis_srx_TVALID;
  assign orx_conver_top_0_axis_srx_TREADY = orx_axis_tready;
  assign proc_sys_reset_0_peripheral_aresetn = s_axi_aresetn;
  assign proc_sys_reset_0_peripheral_reset = aresetn;
  assign pwr_orx_data[31:0] = orx_conver_top_0_pwr_orx_data;
  assign pwr_sts_flag = orx_conver_top_0_pwr_sts_flag;
  assign pwr_sts_infor[7:0] = orx_conver_top_0_pwr_sts_infor;
  assign pwr_tx_data[127:0] = tx_conver_top_0_pwr_tx_data;
  assign qpll0_refclk_0_1 = qpll0_refclk_0;
  assign qpll1_refclk_0_1 = qpll1_refclk_0;
  assign rd_data_0_1 = rd_data[31:0];
  assign rd_vld_0_1 = rd_vld;
  assign rst_sync_0_1 = rst_sync;
  assign rx_core_clk_0_1 = rx_core_clk;
  assign rx_meter_point_0_1 = rx_meter_point[15:0];
  assign rx_power_trigger_0_1 = rx_power_trigger;
  assign rx_sum_square[63:0] = rx_conver_top_rx_sum_square;
  assign rx_sum_square_vld = rx_conver_top_rx_sum_square_vld;
  assign rx_sync = jesd204_rx_rx_sync;
  assign rx_tx_enable_0_1 = rx_tx_enable[7:0];
  assign rxn_in_0_1 = rxn_in_0[3:0];
  assign rxoutclk = jesd204_phy_0_rxoutclk;
  assign rxp_in_0_1 = rxp_in_0[3:0];
  assign s_axis_din_0_1_TDATA = cfr_axis_tdata[127:0];
  assign s_axis_din_0_1_TLAST = cfr_axis_tlast;
  assign s_axis_din_0_1_TUSER = cfr_axis_tuser[31:0];
  assign s_axis_din_0_1_TVALID = cfr_axis_tvalid;
  assign srx_cfg_user[7:0] = s_axi_lite_0_srx_cfg_user;
  assign srx_cfg_vld[15:0] = s_axi_lite_0_srx_cfg_vld;
  assign tx_core_clk_0_1 = tx_core_clk;
  assign tx_data[127:0] = rx_conver_top_tx_data;
  assign tx_orx_map_0_1 = tx_orx_map[7:0];
  assign tx_sync_0_1 = tx_sync_0;
  assign tx_sysref_0_1 = sysref;
  assign tx_valid = rx_conver_top_tx_valid;
  assign txn_out_0[3:0] = jesd204_phy_0_txn_out;
  assign txoutclk = jesd204_phy_0_txoutclk;
  assign txp_out_0[3:0] = jesd204_phy_0_txp_out;
  assign wr_rd_data[42:0] = s_axi_lite_0_wr_rd_data;
  assign wr_rd_vld = s_axi_lite_0_wr_rd_vld;
  dpd_jesd_dfe_gain_ctrl_0_0 CPG_1
       (.dfe_aclk(clk_wiz_1_clk_491M),
        .dfe_aresetn(s_axi_lite_0_cpg_resetn),
        .m_axis_dout_tdata(CPG_1_m_axis_dout_TDATA),
        .m_axis_dout_tlast(CPG_1_m_axis_dout_TLAST),
        .m_axis_dout_tready(CPG_1_m_axis_dout_TREADY),
        .m_axis_dout_tuser(CPG_1_m_axis_dout_TUSER),
        .m_axis_dout_tvalid(CPG_1_m_axis_dout_TVALID),
        .s_axi_ctrl_aclk(clk_wiz_0_clk_1x_out),
        .s_axi_ctrl_araddr(pre_crossbar_M01_AXI_ARADDR),
        .s_axi_ctrl_aresetn(proc_sys_reset_0_peripheral_reset),
        .s_axi_ctrl_arready(pre_crossbar_M01_AXI_ARREADY),
        .s_axi_ctrl_arvalid(pre_crossbar_M01_AXI_ARVALID),
        .s_axi_ctrl_awaddr(pre_crossbar_M01_AXI_AWADDR),
        .s_axi_ctrl_awready(pre_crossbar_M01_AXI_AWREADY),
        .s_axi_ctrl_awvalid(pre_crossbar_M01_AXI_AWVALID),
        .s_axi_ctrl_bready(pre_crossbar_M01_AXI_BREADY),
        .s_axi_ctrl_bresp(pre_crossbar_M01_AXI_BRESP),
        .s_axi_ctrl_bvalid(pre_crossbar_M01_AXI_BVALID),
        .s_axi_ctrl_rdata(pre_crossbar_M01_AXI_RDATA),
        .s_axi_ctrl_rready(pre_crossbar_M01_AXI_RREADY),
        .s_axi_ctrl_rresp(pre_crossbar_M01_AXI_RRESP),
        .s_axi_ctrl_rvalid(pre_crossbar_M01_AXI_RVALID),
        .s_axi_ctrl_wdata(pre_crossbar_M01_AXI_WDATA),
        .s_axi_ctrl_wready(pre_crossbar_M01_AXI_WREADY),
        .s_axi_ctrl_wvalid(pre_crossbar_M01_AXI_WVALID),
        .s_axis_din_tdata(s_axis_din_0_1_TDATA),
        .s_axis_din_tlast(s_axis_din_0_1_TLAST),
        .s_axis_din_tready(s_axis_din_0_1_TREADY),
        .s_axis_din_tuser(s_axis_din_0_1_TUSER),
        .s_axis_din_tvalid(s_axis_din_0_1_TVALID));
  dpd_jesd_pre_reg_0 cfg_ctrl_reg
       (.aclk(clk_wiz_0_clk_1x_out),
        .aresetn(proc_sys_reset_0_peripheral_reset),
        .m_axi_araddr(dpd_reg_M_AXI_ARADDR),
        .m_axi_arready(dpd_reg_M_AXI_ARREADY),
        .m_axi_arvalid(dpd_reg_M_AXI_ARVALID),
        .m_axi_awaddr(dpd_reg_M_AXI_AWADDR),
        .m_axi_awready(dpd_reg_M_AXI_AWREADY),
        .m_axi_awvalid(dpd_reg_M_AXI_AWVALID),
        .m_axi_bready(dpd_reg_M_AXI_BREADY),
        .m_axi_bresp(dpd_reg_M_AXI_BRESP),
        .m_axi_bvalid(dpd_reg_M_AXI_BVALID),
        .m_axi_rdata(dpd_reg_M_AXI_RDATA),
        .m_axi_rready(dpd_reg_M_AXI_RREADY),
        .m_axi_rresp(dpd_reg_M_AXI_RRESP),
        .m_axi_rvalid(dpd_reg_M_AXI_RVALID),
        .m_axi_wdata(dpd_reg_M_AXI_WDATA),
        .m_axi_wready(dpd_reg_M_AXI_WREADY),
        .m_axi_wvalid(dpd_reg_M_AXI_WVALID),
        .s_axi_araddr(axi_interconnect_0_M00_AXI_ARADDR[31:0]),
        .s_axi_arprot(axi_interconnect_0_M00_AXI_ARPROT),
        .s_axi_arready(axi_interconnect_0_M00_AXI_ARREADY),
        .s_axi_arvalid(axi_interconnect_0_M00_AXI_ARVALID),
        .s_axi_awaddr(axi_interconnect_0_M00_AXI_AWADDR[31:0]),
        .s_axi_awprot(axi_interconnect_0_M00_AXI_AWPROT),
        .s_axi_awready(axi_interconnect_0_M00_AXI_AWREADY),
        .s_axi_awvalid(axi_interconnect_0_M00_AXI_AWVALID),
        .s_axi_bready(axi_interconnect_0_M00_AXI_BREADY),
        .s_axi_bresp(axi_interconnect_0_M00_AXI_BRESP),
        .s_axi_bvalid(axi_interconnect_0_M00_AXI_BVALID),
        .s_axi_rdata(axi_interconnect_0_M00_AXI_RDATA),
        .s_axi_rready(axi_interconnect_0_M00_AXI_RREADY),
        .s_axi_rresp(axi_interconnect_0_M00_AXI_RRESP),
        .s_axi_rvalid(axi_interconnect_0_M00_AXI_RVALID),
        .s_axi_wdata(axi_interconnect_0_M00_AXI_WDATA),
        .s_axi_wready(axi_interconnect_0_M00_AXI_WREADY),
        .s_axi_wstrb(axi_interconnect_0_M00_AXI_WSTRB),
        .s_axi_wvalid(axi_interconnect_0_M00_AXI_WVALID));
  dpd_jesd_jesd204_phy_0_0 jesd204_phy_0
       (.cpll_refclk(cpll_refclk_0_1),
        .drpclk(clk_wiz_0_clk_1x_out),
        .gt0_rxcharisk(jesd204_phy_0_gt0_rx_rxcharisk),
        .gt0_rxdata(jesd204_phy_0_gt0_rx_rxdata),
        .gt0_rxdisperr(jesd204_phy_0_gt0_rx_rxdisperr),
        .gt0_rxnotintable(jesd204_phy_0_gt0_rx_rxnotintable),
        .gt0_txcharisk(jesd204_tx_gt0_tx_txcharisk),
        .gt0_txdata(jesd204_tx_gt0_tx_txdata),
        .gt1_rxcharisk(jesd204_phy_0_gt1_rx_rxcharisk),
        .gt1_rxdata(jesd204_phy_0_gt1_rx_rxdata),
        .gt1_rxdisperr(jesd204_phy_0_gt1_rx_rxdisperr),
        .gt1_rxnotintable(jesd204_phy_0_gt1_rx_rxnotintable),
        .gt1_txcharisk(jesd204_tx_gt1_tx_txcharisk),
        .gt1_txdata(jesd204_tx_gt1_tx_txdata),
        .gt2_txcharisk(jesd204_tx_gt2_tx_txcharisk),
        .gt2_txdata(jesd204_tx_gt2_tx_txdata),
        .gt3_txcharisk(jesd204_tx_gt3_tx_txcharisk),
        .gt3_txdata(jesd204_tx_gt3_tx_txdata),
        .gt_powergood(jesd204_phy_0_gt_powergood),
        .gt_prbssel(jesd204_tx_gt_prbssel_out),
        .qpll0_refclk(qpll0_refclk_0_1),
        .qpll1_refclk(qpll1_refclk_0_1),
        .rx_core_clk(rx_core_clk_0_1),
        .rx_reset_done(jesd204_phy_0_rx_reset_done),
        .rx_reset_gt(jesd204_rx_rx_reset_gt),
        .rx_sys_reset(Net1),
        .rxencommaalign(jesd204_rx_rxencommaalign_out),
        .rxn_in(rxn_in_0_1),
        .rxoutclk(jesd204_phy_0_rxoutclk),
        .rxp_in(rxp_in_0_1),
        .s_axi_aclk(clk_wiz_0_clk_1x_out),
        .s_axi_araddr(rf_crossbar_M02_AXI_ARADDR[75:64]),
        .s_axi_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .s_axi_arready(rf_crossbar_M02_AXI_ARREADY),
        .s_axi_arvalid(rf_crossbar_M02_AXI_ARVALID),
        .s_axi_awaddr(rf_crossbar_M02_AXI_AWADDR[75:64]),
        .s_axi_awready(rf_crossbar_M02_AXI_AWREADY),
        .s_axi_awvalid(rf_crossbar_M02_AXI_AWVALID),
        .s_axi_bready(rf_crossbar_M02_AXI_BREADY),
        .s_axi_bresp(rf_crossbar_M02_AXI_BRESP),
        .s_axi_bvalid(rf_crossbar_M02_AXI_BVALID),
        .s_axi_rdata(rf_crossbar_M02_AXI_RDATA),
        .s_axi_rready(rf_crossbar_M02_AXI_RREADY),
        .s_axi_rresp(rf_crossbar_M02_AXI_RRESP),
        .s_axi_rvalid(rf_crossbar_M02_AXI_RVALID),
        .s_axi_wdata(rf_crossbar_M02_AXI_WDATA),
        .s_axi_wready(rf_crossbar_M02_AXI_WREADY),
        .s_axi_wvalid(rf_crossbar_M02_AXI_WVALID),
        .tx_core_clk(tx_core_clk_0_1),
        .tx_reset_done(jesd204_phy_0_tx_reset_done),
        .tx_reset_gt(jesd204_tx_tx_reset_gt),
        .tx_sys_reset(Net),
        .txn_out(jesd204_phy_0_txn_out),
        .txoutclk(jesd204_phy_0_txoutclk),
        .txp_out(jesd204_phy_0_txp_out));
  dpd_jesd_jesd204_0_1 jesd204_rx
       (.gt0_rxcharisk(jesd204_phy_0_gt0_rx_rxcharisk),
        .gt0_rxdata(jesd204_phy_0_gt0_rx_rxdata),
        .gt0_rxdisperr(jesd204_phy_0_gt0_rx_rxdisperr),
        .gt0_rxnotintable(jesd204_phy_0_gt0_rx_rxnotintable),
        .gt1_rxcharisk(jesd204_phy_0_gt1_rx_rxcharisk),
        .gt1_rxdata(jesd204_phy_0_gt1_rx_rxdata),
        .gt1_rxdisperr(jesd204_phy_0_gt1_rx_rxdisperr),
        .gt1_rxnotintable(jesd204_phy_0_gt1_rx_rxnotintable),
        .rx_aresetn(jesd204_rx_rx_aresetn),
        .rx_core_clk(rx_core_clk_0_1),
        .rx_end_of_frame(jesd204_rx_rx_end_of_frame),
        .rx_end_of_multiframe(jesd204_rx_rx_end_of_multiframe),
        .rx_frame_error(jesd204_rx_rx_frame_error),
        .rx_reset(Net1),
        .rx_reset_done(jesd204_phy_0_rx_reset_done),
        .rx_reset_gt(jesd204_rx_rx_reset_gt),
        .rx_start_of_frame(jesd204_rx_rx_start_of_frame),
        .rx_start_of_multiframe(jesd204_rx_rx_start_of_multiframe),
        .rx_sync(jesd204_rx_rx_sync),
        .rx_sysref(tx_sysref_0_1),
        .rx_tdata(jesd204_rx_rx_tdata),
        .rx_tvalid(jesd204_rx_rx_tvalid),
        .rxencommaalign_out(jesd204_rx_rxencommaalign_out),
        .s_axi_aclk(clk_wiz_0_clk_1x_out),
        .s_axi_araddr(fun_crossbar1_M01_AXI_ARADDR[43:32]),
        .s_axi_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .s_axi_arready(fun_crossbar1_M01_AXI_ARREADY),
        .s_axi_arvalid(fun_crossbar1_M01_AXI_ARVALID),
        .s_axi_awaddr(fun_crossbar1_M01_AXI_AWADDR[43:32]),
        .s_axi_awready(fun_crossbar1_M01_AXI_AWREADY),
        .s_axi_awvalid(fun_crossbar1_M01_AXI_AWVALID),
        .s_axi_bready(fun_crossbar1_M01_AXI_BREADY),
        .s_axi_bresp(fun_crossbar1_M01_AXI_BRESP),
        .s_axi_bvalid(fun_crossbar1_M01_AXI_BVALID),
        .s_axi_rdata(fun_crossbar1_M01_AXI_RDATA),
        .s_axi_rready(fun_crossbar1_M01_AXI_RREADY),
        .s_axi_rresp(fun_crossbar1_M01_AXI_RRESP),
        .s_axi_rvalid(fun_crossbar1_M01_AXI_RVALID),
        .s_axi_wdata(fun_crossbar1_M01_AXI_WDATA),
        .s_axi_wready(fun_crossbar1_M01_AXI_WREADY),
        .s_axi_wstrb(fun_crossbar1_M01_AXI_WSTRB),
        .s_axi_wvalid(fun_crossbar1_M01_AXI_WVALID));
  dpd_jesd_jesd204_0_0 jesd204_tx
       (.gt0_txcharisk(jesd204_tx_gt0_tx_txcharisk),
        .gt0_txdata(jesd204_tx_gt0_tx_txdata),
        .gt1_txcharisk(jesd204_tx_gt1_tx_txcharisk),
        .gt1_txdata(jesd204_tx_gt1_tx_txdata),
        .gt2_txcharisk(jesd204_tx_gt2_tx_txcharisk),
        .gt2_txdata(jesd204_tx_gt2_tx_txdata),
        .gt3_txcharisk(jesd204_tx_gt3_tx_txcharisk),
        .gt3_txdata(jesd204_tx_gt3_tx_txdata),
        .gt_prbssel_out(jesd204_tx_gt_prbssel_out),
        .s_axi_aclk(clk_wiz_0_clk_1x_out),
        .s_axi_araddr(fun_crossbar1_M00_AXI_ARADDR[11:0]),
        .s_axi_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .s_axi_arready(fun_crossbar1_M00_AXI_ARREADY),
        .s_axi_arvalid(fun_crossbar1_M00_AXI_ARVALID),
        .s_axi_awaddr(fun_crossbar1_M00_AXI_AWADDR[11:0]),
        .s_axi_awready(fun_crossbar1_M00_AXI_AWREADY),
        .s_axi_awvalid(fun_crossbar1_M00_AXI_AWVALID),
        .s_axi_bready(fun_crossbar1_M00_AXI_BREADY),
        .s_axi_bresp(fun_crossbar1_M00_AXI_BRESP),
        .s_axi_bvalid(fun_crossbar1_M00_AXI_BVALID),
        .s_axi_rdata(fun_crossbar1_M00_AXI_RDATA),
        .s_axi_rready(fun_crossbar1_M00_AXI_RREADY),
        .s_axi_rresp(fun_crossbar1_M00_AXI_RRESP),
        .s_axi_rvalid(fun_crossbar1_M00_AXI_RVALID),
        .s_axi_wdata(fun_crossbar1_M00_AXI_WDATA),
        .s_axi_wready(fun_crossbar1_M00_AXI_WREADY),
        .s_axi_wstrb(fun_crossbar1_M00_AXI_WSTRB),
        .s_axi_wvalid(fun_crossbar1_M00_AXI_WVALID),
        .tx_aresetn(jesd204_tx_tx_aresetn),
        .tx_core_clk(tx_core_clk_0_1),
        .tx_reset(Net),
        .tx_reset_done(jesd204_phy_0_tx_reset_done),
        .tx_reset_gt(jesd204_tx_tx_reset_gt),
        .tx_start_of_frame(jesd204_tx_tx_start_of_frame),
        .tx_start_of_multiframe(jesd204_tx_tx_start_of_multiframe),
        .tx_sync(tx_sync_0_1),
        .tx_sysref(tx_sysref_0_1),
        .tx_tdata(tx_conver_top_0_tx_data),
        .tx_tready(jesd204_tx_tx_tready));
  dpd_jesd_orx_conver_top_0_0 orx_conver_top_0
       (.axis_srx_tdata(orx_conver_top_0_axis_srx_TDATA),
        .axis_srx_tready(orx_conver_top_0_axis_srx_TREADY),
        .axis_srx_tuser(orx_conver_top_0_axis_srx_TUSER),
        .axis_srx_tvalid(orx_conver_top_0_axis_srx_TVALID),
        .conver_clk(clk_wiz_1_clk_245M),
        .fb_ctrl(orx_conver_top_0_fb_ctrl),
        .fre_modfy_flag(fre_modfy_flag_0_1),
        .in_valid(jesd204_rx_rx_tvalid),
        .lane_data(jesd204_rx_rx_tdata),
        .orx_0_flag(orx_0_flag_0_1),
        .orx_1_ctrl(orx_conver_top_0_orx_1_ctrl),
        .orx_1_enable(orx_conver_top_0_orx_1_enable),
        .orx_1_select(orx_conver_top_0_orx_1_select),
        .orx_3_enable(orx_conver_top_0_orx_3_enable),
        .orx_3_select(orx_conver_top_0_orx_3_select),
        .pwr_orx_data(orx_conver_top_0_pwr_orx_data),
        .pwr_sts_flag(orx_conver_top_0_pwr_sts_flag),
        .pwr_sts_infor(orx_conver_top_0_pwr_sts_infor),
        .recv_en(s_axi_lite_0_recv_en),
        .resetn(jesd204_rx_rx_aresetn),
        .rst_sync(rst_sync_0_1),
        .rx_clk(rx_core_clk_0_1),
        .rx_end_of_frame(jesd204_rx_rx_end_of_frame),
        .rx_end_of_multiframe(jesd204_rx_rx_end_of_multiframe),
        .rx_frame_error(jesd204_rx_rx_frame_error),
        .rx_start_of_frame(jesd204_rx_rx_start_of_frame),
        .rx_start_of_multiframe(jesd204_rx_rx_start_of_multiframe),
        .srx_cfg_user(s_axi_lite_0_srx_cfg_user),
        .srx_cfg_vld(s_axi_lite_0_srx_cfg_vld),
        .srx_ctrl_tdata(xlconstant_2_dout),
        .srx_ctrl_tvalid(xlconstant_3_dout),
        .tx_clk(clk_wiz_1_clk_491M),
        .tx_orx_map(tx_orx_map_0_1));
  dpd_jesd_fun_crossbar_1 pre_crossbar
       (.aclk(clk_wiz_0_clk_1x_out),
        .aresetn(proc_sys_reset_0_peripheral_reset),
        .m_axi_araddr({pre_crossbar_M01_AXI_ARADDR,NLW_pre_crossbar_m_axi_araddr_UNCONNECTED[31:0]}),
        .m_axi_arready({1'b0,1'b0,pre_crossbar_M01_AXI_ARREADY,1'b0}),
        .m_axi_arvalid({pre_crossbar_M01_AXI_ARVALID,NLW_pre_crossbar_m_axi_arvalid_UNCONNECTED[0]}),
        .m_axi_awaddr({pre_crossbar_M01_AXI_AWADDR,NLW_pre_crossbar_m_axi_awaddr_UNCONNECTED[31:0]}),
        .m_axi_awready({1'b0,1'b0,pre_crossbar_M01_AXI_AWREADY,1'b0}),
        .m_axi_awvalid({pre_crossbar_M01_AXI_AWVALID,NLW_pre_crossbar_m_axi_awvalid_UNCONNECTED[0]}),
        .m_axi_bready({pre_crossbar_M01_AXI_BREADY,NLW_pre_crossbar_m_axi_bready_UNCONNECTED[0]}),
        .m_axi_bresp({1'b0,1'b0,1'b0,1'b0,pre_crossbar_M01_AXI_BRESP,1'b0,1'b0}),
        .m_axi_bvalid({1'b0,1'b0,pre_crossbar_M01_AXI_BVALID,1'b0}),
        .m_axi_rdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,pre_crossbar_M01_AXI_RDATA,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .m_axi_rready({pre_crossbar_M01_AXI_RREADY,NLW_pre_crossbar_m_axi_rready_UNCONNECTED[0]}),
        .m_axi_rresp({1'b0,1'b0,1'b0,1'b0,pre_crossbar_M01_AXI_RRESP,1'b0,1'b0}),
        .m_axi_rvalid({1'b0,1'b0,pre_crossbar_M01_AXI_RVALID,1'b0}),
        .m_axi_wdata({pre_crossbar_M01_AXI_WDATA,NLW_pre_crossbar_m_axi_wdata_UNCONNECTED[31:0]}),
        .m_axi_wready({1'b0,1'b0,pre_crossbar_M01_AXI_WREADY,1'b0}),
        .m_axi_wvalid({pre_crossbar_M01_AXI_WVALID,NLW_pre_crossbar_m_axi_wvalid_UNCONNECTED[0]}),
        .s_axi_araddr(pre_reg_M_AXI_ARADDR),
        .s_axi_arprot(pre_reg_M_AXI_ARPROT),
        .s_axi_arready(pre_reg_M_AXI_ARREADY),
        .s_axi_arvalid(pre_reg_M_AXI_ARVALID),
        .s_axi_awaddr(pre_reg_M_AXI_AWADDR),
        .s_axi_awprot(pre_reg_M_AXI_AWPROT),
        .s_axi_awready(pre_reg_M_AXI_AWREADY),
        .s_axi_awvalid(pre_reg_M_AXI_AWVALID),
        .s_axi_bready(pre_reg_M_AXI_BREADY),
        .s_axi_bresp(pre_reg_M_AXI_BRESP),
        .s_axi_bvalid(pre_reg_M_AXI_BVALID),
        .s_axi_rdata(pre_reg_M_AXI_RDATA),
        .s_axi_rready(pre_reg_M_AXI_RREADY),
        .s_axi_rresp(pre_reg_M_AXI_RRESP),
        .s_axi_rvalid(pre_reg_M_AXI_RVALID),
        .s_axi_wdata(pre_reg_M_AXI_WDATA),
        .s_axi_wready(pre_reg_M_AXI_WREADY),
        .s_axi_wstrb(pre_reg_M_AXI_WSTRB),
        .s_axi_wvalid(pre_reg_M_AXI_WVALID));
  dpd_jesd_rf_reg_0 pre_reg
       (.aclk(clk_wiz_0_clk_1x_out),
        .aresetn(proc_sys_reset_0_peripheral_reset),
        .m_axi_araddr(pre_reg_M_AXI_ARADDR),
        .m_axi_arprot(pre_reg_M_AXI_ARPROT),
        .m_axi_arready(pre_reg_M_AXI_ARREADY),
        .m_axi_arvalid(pre_reg_M_AXI_ARVALID),
        .m_axi_awaddr(pre_reg_M_AXI_AWADDR),
        .m_axi_awprot(pre_reg_M_AXI_AWPROT),
        .m_axi_awready(pre_reg_M_AXI_AWREADY),
        .m_axi_awvalid(pre_reg_M_AXI_AWVALID),
        .m_axi_bready(pre_reg_M_AXI_BREADY),
        .m_axi_bresp(pre_reg_M_AXI_BRESP),
        .m_axi_bvalid(pre_reg_M_AXI_BVALID),
        .m_axi_rdata(pre_reg_M_AXI_RDATA),
        .m_axi_rready(pre_reg_M_AXI_RREADY),
        .m_axi_rresp(pre_reg_M_AXI_RRESP),
        .m_axi_rvalid(pre_reg_M_AXI_RVALID),
        .m_axi_wdata(pre_reg_M_AXI_WDATA),
        .m_axi_wready(pre_reg_M_AXI_WREADY),
        .m_axi_wstrb(pre_reg_M_AXI_WSTRB),
        .m_axi_wvalid(pre_reg_M_AXI_WVALID),
        .s_axi_araddr(axi_interconnect_0_M01_AXI_ARADDR[31:0]),
        .s_axi_arprot(axi_interconnect_0_M01_AXI_ARPROT),
        .s_axi_arready(axi_interconnect_0_M01_AXI_ARREADY),
        .s_axi_arvalid(axi_interconnect_0_M01_AXI_ARVALID),
        .s_axi_awaddr(axi_interconnect_0_M01_AXI_AWADDR[31:0]),
        .s_axi_awprot(axi_interconnect_0_M01_AXI_AWPROT),
        .s_axi_awready(axi_interconnect_0_M01_AXI_AWREADY),
        .s_axi_awvalid(axi_interconnect_0_M01_AXI_AWVALID),
        .s_axi_bready(axi_interconnect_0_M01_AXI_BREADY),
        .s_axi_bresp(axi_interconnect_0_M01_AXI_BRESP),
        .s_axi_bvalid(axi_interconnect_0_M01_AXI_BVALID),
        .s_axi_rdata(axi_interconnect_0_M01_AXI_RDATA),
        .s_axi_rready(axi_interconnect_0_M01_AXI_RREADY),
        .s_axi_rresp(axi_interconnect_0_M01_AXI_RRESP),
        .s_axi_rvalid(axi_interconnect_0_M01_AXI_RVALID),
        .s_axi_wdata(axi_interconnect_0_M01_AXI_WDATA),
        .s_axi_wready(axi_interconnect_0_M01_AXI_WREADY),
        .s_axi_wstrb(axi_interconnect_0_M01_AXI_WSTRB),
        .s_axi_wvalid(axi_interconnect_0_M01_AXI_WVALID));
  dpd_jesd_fun_crossbar_0 rf_crossbar
       (.aclk(clk_wiz_0_clk_1x_out),
        .aresetn(proc_sys_reset_0_peripheral_reset),
        .m_axi_araddr({rf_crossbar_M02_AXI_ARADDR,fun_crossbar1_M01_AXI_ARADDR,fun_crossbar1_M00_AXI_ARADDR}),
        .m_axi_arready({rf_crossbar_M02_AXI_ARREADY,fun_crossbar1_M01_AXI_ARREADY,fun_crossbar1_M00_AXI_ARREADY}),
        .m_axi_arvalid({rf_crossbar_M02_AXI_ARVALID,fun_crossbar1_M01_AXI_ARVALID,fun_crossbar1_M00_AXI_ARVALID}),
        .m_axi_awaddr({rf_crossbar_M02_AXI_AWADDR,fun_crossbar1_M01_AXI_AWADDR,fun_crossbar1_M00_AXI_AWADDR}),
        .m_axi_awready({rf_crossbar_M02_AXI_AWREADY,fun_crossbar1_M01_AXI_AWREADY,fun_crossbar1_M00_AXI_AWREADY}),
        .m_axi_awvalid({rf_crossbar_M02_AXI_AWVALID,fun_crossbar1_M01_AXI_AWVALID,fun_crossbar1_M00_AXI_AWVALID}),
        .m_axi_bready({rf_crossbar_M02_AXI_BREADY,fun_crossbar1_M01_AXI_BREADY,fun_crossbar1_M00_AXI_BREADY}),
        .m_axi_bresp({rf_crossbar_M02_AXI_BRESP,fun_crossbar1_M01_AXI_BRESP,fun_crossbar1_M00_AXI_BRESP}),
        .m_axi_bvalid({rf_crossbar_M02_AXI_BVALID,fun_crossbar1_M01_AXI_BVALID,fun_crossbar1_M00_AXI_BVALID}),
        .m_axi_rdata({rf_crossbar_M02_AXI_RDATA,fun_crossbar1_M01_AXI_RDATA,fun_crossbar1_M00_AXI_RDATA}),
        .m_axi_rready({rf_crossbar_M02_AXI_RREADY,fun_crossbar1_M01_AXI_RREADY,fun_crossbar1_M00_AXI_RREADY}),
        .m_axi_rresp({rf_crossbar_M02_AXI_RRESP,fun_crossbar1_M01_AXI_RRESP,fun_crossbar1_M00_AXI_RRESP}),
        .m_axi_rvalid({rf_crossbar_M02_AXI_RVALID,fun_crossbar1_M01_AXI_RVALID,fun_crossbar1_M00_AXI_RVALID}),
        .m_axi_wdata({rf_crossbar_M02_AXI_WDATA,fun_crossbar1_M01_AXI_WDATA,fun_crossbar1_M00_AXI_WDATA}),
        .m_axi_wready({rf_crossbar_M02_AXI_WREADY,fun_crossbar1_M01_AXI_WREADY,fun_crossbar1_M00_AXI_WREADY}),
        .m_axi_wstrb({fun_crossbar1_M01_AXI_WSTRB,fun_crossbar1_M00_AXI_WSTRB}),
        .m_axi_wvalid({rf_crossbar_M02_AXI_WVALID,fun_crossbar1_M01_AXI_WVALID,fun_crossbar1_M00_AXI_WVALID}),
        .s_axi_araddr(rf_reg_M_AXI_ARADDR),
        .s_axi_arprot(rf_reg_M_AXI_ARPROT),
        .s_axi_arready(rf_reg_M_AXI_ARREADY),
        .s_axi_arvalid(rf_reg_M_AXI_ARVALID),
        .s_axi_awaddr(rf_reg_M_AXI_AWADDR),
        .s_axi_awprot(rf_reg_M_AXI_AWPROT),
        .s_axi_awready(rf_reg_M_AXI_AWREADY),
        .s_axi_awvalid(rf_reg_M_AXI_AWVALID),
        .s_axi_bready(rf_reg_M_AXI_BREADY),
        .s_axi_bresp(rf_reg_M_AXI_BRESP),
        .s_axi_bvalid(rf_reg_M_AXI_BVALID),
        .s_axi_rdata(rf_reg_M_AXI_RDATA),
        .s_axi_rready(rf_reg_M_AXI_RREADY),
        .s_axi_rresp(rf_reg_M_AXI_RRESP),
        .s_axi_rvalid(rf_reg_M_AXI_RVALID),
        .s_axi_wdata(rf_reg_M_AXI_WDATA),
        .s_axi_wready(rf_reg_M_AXI_WREADY),
        .s_axi_wstrb(rf_reg_M_AXI_WSTRB),
        .s_axi_wvalid(rf_reg_M_AXI_WVALID));
  dpd_jesd_axi_register_slice_0_0 rf_reg
       (.aclk(clk_wiz_0_clk_1x_out),
        .aresetn(proc_sys_reset_0_peripheral_reset),
        .m_axi_araddr(rf_reg_M_AXI_ARADDR),
        .m_axi_arprot(rf_reg_M_AXI_ARPROT),
        .m_axi_arready(rf_reg_M_AXI_ARREADY),
        .m_axi_arvalid(rf_reg_M_AXI_ARVALID),
        .m_axi_awaddr(rf_reg_M_AXI_AWADDR),
        .m_axi_awprot(rf_reg_M_AXI_AWPROT),
        .m_axi_awready(rf_reg_M_AXI_AWREADY),
        .m_axi_awvalid(rf_reg_M_AXI_AWVALID),
        .m_axi_bready(rf_reg_M_AXI_BREADY),
        .m_axi_bresp(rf_reg_M_AXI_BRESP),
        .m_axi_bvalid(rf_reg_M_AXI_BVALID),
        .m_axi_rdata(rf_reg_M_AXI_RDATA),
        .m_axi_rready(rf_reg_M_AXI_RREADY),
        .m_axi_rresp(rf_reg_M_AXI_RRESP),
        .m_axi_rvalid(rf_reg_M_AXI_RVALID),
        .m_axi_wdata(rf_reg_M_AXI_WDATA),
        .m_axi_wready(rf_reg_M_AXI_WREADY),
        .m_axi_wstrb(rf_reg_M_AXI_WSTRB),
        .m_axi_wvalid(rf_reg_M_AXI_WVALID),
        .s_axi_araddr(axi_interconnect_0_M02_AXI_ARADDR[31:0]),
        .s_axi_arprot(axi_interconnect_0_M02_AXI_ARPROT),
        .s_axi_arready(axi_interconnect_0_M02_AXI_ARREADY),
        .s_axi_arvalid(axi_interconnect_0_M02_AXI_ARVALID),
        .s_axi_awaddr(axi_interconnect_0_M02_AXI_AWADDR[31:0]),
        .s_axi_awprot(axi_interconnect_0_M02_AXI_AWPROT),
        .s_axi_awready(axi_interconnect_0_M02_AXI_AWREADY),
        .s_axi_awvalid(axi_interconnect_0_M02_AXI_AWVALID),
        .s_axi_bready(axi_interconnect_0_M02_AXI_BREADY),
        .s_axi_bresp(axi_interconnect_0_M02_AXI_BRESP),
        .s_axi_bvalid(axi_interconnect_0_M02_AXI_BVALID),
        .s_axi_rdata(axi_interconnect_0_M02_AXI_RDATA),
        .s_axi_rready(axi_interconnect_0_M02_AXI_RREADY),
        .s_axi_rresp(axi_interconnect_0_M02_AXI_RRESP),
        .s_axi_rvalid(axi_interconnect_0_M02_AXI_RVALID),
        .s_axi_wdata(axi_interconnect_0_M02_AXI_WDATA),
        .s_axi_wready(axi_interconnect_0_M02_AXI_WREADY),
        .s_axi_wstrb(axi_interconnect_0_M02_AXI_WSTRB),
        .s_axi_wvalid(axi_interconnect_0_M02_AXI_WVALID));
  dpd_jesd_rx_conver_top_0_0 rx_conver_top
       (.in_valid(jesd204_rx_rx_tvalid),
        .jesd_rx_err(rx_conver_top_jesd_rx_err),
        .lane_data(jesd204_rx_rx_tdata),
        .resetn(jesd204_rx_rx_aresetn),
        .rst_sync(rst_sync_0_1),
        .rx_clk(rx_core_clk_0_1),
        .rx_end_of_frame(jesd204_rx_rx_end_of_frame),
        .rx_end_of_multiframe(jesd204_rx_rx_end_of_multiframe),
        .rx_frame_error(jesd204_rx_rx_frame_error),
        .rx_meter_point(rx_meter_point_0_1),
        .rx_power_trigger(rx_power_trigger_0_1),
        .rx_start_of_frame(jesd204_rx_rx_start_of_frame),
        .rx_start_of_multiframe(jesd204_rx_rx_start_of_multiframe),
        .rx_sum_square(rx_conver_top_rx_sum_square),
        .rx_sum_square_vld(rx_conver_top_rx_sum_square_vld),
        .rx_tx_enable(rx_tx_enable_0_1),
        .tx_clk(clk_wiz_1_clk_245M),
        .tx_data(rx_conver_top_tx_data),
        .tx_valid(rx_conver_top_tx_valid));
  dpd_jesd_s_axi_lite_0_0 s_axi_lite_0
       (.chan_num(s_axi_lite_0_chan_num),
        .cpg_resetn(s_axi_lite_0_cpg_resetn),
        .jesd_rx_resetn(Net1),
        .jesd_tx_resetn(Net),
        .led_test(s_axi_lite_0_led_test),
        .pre_clk(clk_wiz_1_clk_491M),
        .rd_data(rd_data_0_1),
        .rd_vld(rd_vld_0_1),
        .recv_en(s_axi_lite_0_recv_en),
        .rx_refclk(rx_core_clk_0_1),
        .s_axi_ctrl_aclk(clk_wiz_0_clk_1x_out),
        .s_axi_ctrl_araddr(dpd_reg_M_AXI_ARADDR),
        .s_axi_ctrl_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .s_axi_ctrl_arready(dpd_reg_M_AXI_ARREADY),
        .s_axi_ctrl_arvalid(dpd_reg_M_AXI_ARVALID),
        .s_axi_ctrl_awaddr(dpd_reg_M_AXI_AWADDR),
        .s_axi_ctrl_awready(dpd_reg_M_AXI_AWREADY),
        .s_axi_ctrl_awvalid(dpd_reg_M_AXI_AWVALID),
        .s_axi_ctrl_bready(dpd_reg_M_AXI_BREADY),
        .s_axi_ctrl_bresp(dpd_reg_M_AXI_BRESP),
        .s_axi_ctrl_bvalid(dpd_reg_M_AXI_BVALID),
        .s_axi_ctrl_rdata(dpd_reg_M_AXI_RDATA),
        .s_axi_ctrl_rready(dpd_reg_M_AXI_RREADY),
        .s_axi_ctrl_rresp(dpd_reg_M_AXI_RRESP),
        .s_axi_ctrl_rvalid(dpd_reg_M_AXI_RVALID),
        .s_axi_ctrl_wdata(dpd_reg_M_AXI_WDATA),
        .s_axi_ctrl_wready(dpd_reg_M_AXI_WREADY),
        .s_axi_ctrl_wvalid(dpd_reg_M_AXI_WVALID),
        .srx_cfg_user(s_axi_lite_0_srx_cfg_user),
        .srx_cfg_vld(s_axi_lite_0_srx_cfg_vld),
        .test_valid(s_axi_lite_0_test_valid),
        .tx_refclk(tx_core_clk_0_1),
        .wr_rd_data(s_axi_lite_0_wr_rd_data),
        .wr_rd_vld(s_axi_lite_0_wr_rd_vld));
  dpd_jesd_tx_conver_top_0_3 tx_conver_top_0
       (.chan_num(s_axi_lite_0_chan_num),
        .pwr_tx_data(tx_conver_top_0_pwr_tx_data),
        .resetn(jesd204_tx_tx_aresetn),
        .rx_clk(clk_wiz_1_clk_491M),
        .s_axis_tdata(CPG_1_m_axis_dout_TDATA),
        .s_axis_tlast(CPG_1_m_axis_dout_TLAST),
        .s_axis_tready(CPG_1_m_axis_dout_TREADY),
        .s_axis_tuser(CPG_1_m_axis_dout_TUSER),
        .s_axis_tvalid(CPG_1_m_axis_dout_TVALID),
        .test_valid(s_axi_lite_0_test_valid),
        .tx_clk(tx_core_clk_0_1),
        .tx_data(tx_conver_top_0_tx_data),
        .tx_start_frame(jesd204_tx_tx_start_of_frame),
        .tx_start_multiframe(jesd204_tx_tx_start_of_multiframe),
        .tx_tready(jesd204_tx_tx_tready));
  dpd_jesd_xlconstant_1_0 xlconstant_2
       (.dout(xlconstant_2_dout));
  dpd_jesd_xlconstant_2_0 xlconstant_3
       (.dout(xlconstant_3_dout));
endmodule

module s00_couplers_imp_13IEHP5
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [39:0]M_AXI_araddr;
  output [2:0]M_AXI_arprot;
  input [0:0]M_AXI_arready;
  output [0:0]M_AXI_arvalid;
  output [39:0]M_AXI_awaddr;
  output [2:0]M_AXI_awprot;
  input [0:0]M_AXI_awready;
  output [0:0]M_AXI_awvalid;
  output [0:0]M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input [0:0]M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output [0:0]M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input [0:0]M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input [0:0]M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output [0:0]M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [39:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output [0:0]S_AXI_arready;
  input [0:0]S_AXI_arvalid;
  input [39:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output [0:0]S_AXI_awready;
  input [0:0]S_AXI_awvalid;
  input [0:0]S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output [0:0]S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input [0:0]S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output [0:0]S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output [0:0]S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input [0:0]S_AXI_wvalid;

  wire [39:0]s00_couplers_to_s00_couplers_ARADDR;
  wire [2:0]s00_couplers_to_s00_couplers_ARPROT;
  wire [0:0]s00_couplers_to_s00_couplers_ARREADY;
  wire [0:0]s00_couplers_to_s00_couplers_ARVALID;
  wire [39:0]s00_couplers_to_s00_couplers_AWADDR;
  wire [2:0]s00_couplers_to_s00_couplers_AWPROT;
  wire [0:0]s00_couplers_to_s00_couplers_AWREADY;
  wire [0:0]s00_couplers_to_s00_couplers_AWVALID;
  wire [0:0]s00_couplers_to_s00_couplers_BREADY;
  wire [1:0]s00_couplers_to_s00_couplers_BRESP;
  wire [0:0]s00_couplers_to_s00_couplers_BVALID;
  wire [31:0]s00_couplers_to_s00_couplers_RDATA;
  wire [0:0]s00_couplers_to_s00_couplers_RREADY;
  wire [1:0]s00_couplers_to_s00_couplers_RRESP;
  wire [0:0]s00_couplers_to_s00_couplers_RVALID;
  wire [31:0]s00_couplers_to_s00_couplers_WDATA;
  wire [0:0]s00_couplers_to_s00_couplers_WREADY;
  wire [3:0]s00_couplers_to_s00_couplers_WSTRB;
  wire [0:0]s00_couplers_to_s00_couplers_WVALID;

  assign M_AXI_araddr[39:0] = s00_couplers_to_s00_couplers_ARADDR;
  assign M_AXI_arprot[2:0] = s00_couplers_to_s00_couplers_ARPROT;
  assign M_AXI_arvalid[0] = s00_couplers_to_s00_couplers_ARVALID;
  assign M_AXI_awaddr[39:0] = s00_couplers_to_s00_couplers_AWADDR;
  assign M_AXI_awprot[2:0] = s00_couplers_to_s00_couplers_AWPROT;
  assign M_AXI_awvalid[0] = s00_couplers_to_s00_couplers_AWVALID;
  assign M_AXI_bready[0] = s00_couplers_to_s00_couplers_BREADY;
  assign M_AXI_rready[0] = s00_couplers_to_s00_couplers_RREADY;
  assign M_AXI_wdata[31:0] = s00_couplers_to_s00_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = s00_couplers_to_s00_couplers_WSTRB;
  assign M_AXI_wvalid[0] = s00_couplers_to_s00_couplers_WVALID;
  assign S_AXI_arready[0] = s00_couplers_to_s00_couplers_ARREADY;
  assign S_AXI_awready[0] = s00_couplers_to_s00_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = s00_couplers_to_s00_couplers_BRESP;
  assign S_AXI_bvalid[0] = s00_couplers_to_s00_couplers_BVALID;
  assign S_AXI_rdata[31:0] = s00_couplers_to_s00_couplers_RDATA;
  assign S_AXI_rresp[1:0] = s00_couplers_to_s00_couplers_RRESP;
  assign S_AXI_rvalid[0] = s00_couplers_to_s00_couplers_RVALID;
  assign S_AXI_wready[0] = s00_couplers_to_s00_couplers_WREADY;
  assign s00_couplers_to_s00_couplers_ARADDR = S_AXI_araddr[39:0];
  assign s00_couplers_to_s00_couplers_ARPROT = S_AXI_arprot[2:0];
  assign s00_couplers_to_s00_couplers_ARREADY = M_AXI_arready[0];
  assign s00_couplers_to_s00_couplers_ARVALID = S_AXI_arvalid[0];
  assign s00_couplers_to_s00_couplers_AWADDR = S_AXI_awaddr[39:0];
  assign s00_couplers_to_s00_couplers_AWPROT = S_AXI_awprot[2:0];
  assign s00_couplers_to_s00_couplers_AWREADY = M_AXI_awready[0];
  assign s00_couplers_to_s00_couplers_AWVALID = S_AXI_awvalid[0];
  assign s00_couplers_to_s00_couplers_BREADY = S_AXI_bready[0];
  assign s00_couplers_to_s00_couplers_BRESP = M_AXI_bresp[1:0];
  assign s00_couplers_to_s00_couplers_BVALID = M_AXI_bvalid[0];
  assign s00_couplers_to_s00_couplers_RDATA = M_AXI_rdata[31:0];
  assign s00_couplers_to_s00_couplers_RREADY = S_AXI_rready[0];
  assign s00_couplers_to_s00_couplers_RRESP = M_AXI_rresp[1:0];
  assign s00_couplers_to_s00_couplers_RVALID = M_AXI_rvalid[0];
  assign s00_couplers_to_s00_couplers_WDATA = S_AXI_wdata[31:0];
  assign s00_couplers_to_s00_couplers_WREADY = M_AXI_wready[0];
  assign s00_couplers_to_s00_couplers_WSTRB = S_AXI_wstrb[3:0];
  assign s00_couplers_to_s00_couplers_WVALID = S_AXI_wvalid[0];
endmodule

module s00_couplers_imp_NGQ7DX
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arburst,
    M_AXI_arcache,
    M_AXI_arid,
    M_AXI_arlen,
    M_AXI_arlock,
    M_AXI_arprot,
    M_AXI_arqos,
    M_AXI_arready,
    M_AXI_arsize,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awburst,
    M_AXI_awcache,
    M_AXI_awid,
    M_AXI_awlen,
    M_AXI_awlock,
    M_AXI_awprot,
    M_AXI_awqos,
    M_AXI_awready,
    M_AXI_awsize,
    M_AXI_awvalid,
    M_AXI_bid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rid,
    M_AXI_rlast,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wlast,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arburst,
    S_AXI_arcache,
    S_AXI_arid,
    S_AXI_arlen,
    S_AXI_arlock,
    S_AXI_arprot,
    S_AXI_arqos,
    S_AXI_arready,
    S_AXI_arregion,
    S_AXI_arsize,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awburst,
    S_AXI_awcache,
    S_AXI_awid,
    S_AXI_awlen,
    S_AXI_awlock,
    S_AXI_awprot,
    S_AXI_awqos,
    S_AXI_awready,
    S_AXI_awregion,
    S_AXI_awsize,
    S_AXI_awvalid,
    S_AXI_bid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rid,
    S_AXI_rlast,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wlast,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [63:0]M_AXI_araddr;
  output [1:0]M_AXI_arburst;
  output [3:0]M_AXI_arcache;
  output [3:0]M_AXI_arid;
  output [7:0]M_AXI_arlen;
  output [0:0]M_AXI_arlock;
  output [2:0]M_AXI_arprot;
  output [3:0]M_AXI_arqos;
  input M_AXI_arready;
  output [2:0]M_AXI_arsize;
  output M_AXI_arvalid;
  output [63:0]M_AXI_awaddr;
  output [1:0]M_AXI_awburst;
  output [3:0]M_AXI_awcache;
  output [3:0]M_AXI_awid;
  output [7:0]M_AXI_awlen;
  output [0:0]M_AXI_awlock;
  output [2:0]M_AXI_awprot;
  output [3:0]M_AXI_awqos;
  input M_AXI_awready;
  output [2:0]M_AXI_awsize;
  output M_AXI_awvalid;
  input [5:0]M_AXI_bid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [255:0]M_AXI_rdata;
  input [5:0]M_AXI_rid;
  input M_AXI_rlast;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [255:0]M_AXI_wdata;
  output M_AXI_wlast;
  input M_AXI_wready;
  output [31:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [63:0]S_AXI_araddr;
  input [1:0]S_AXI_arburst;
  input [3:0]S_AXI_arcache;
  input [3:0]S_AXI_arid;
  input [7:0]S_AXI_arlen;
  input [0:0]S_AXI_arlock;
  input [2:0]S_AXI_arprot;
  input [3:0]S_AXI_arqos;
  output S_AXI_arready;
  input [3:0]S_AXI_arregion;
  input [2:0]S_AXI_arsize;
  input S_AXI_arvalid;
  input [63:0]S_AXI_awaddr;
  input [1:0]S_AXI_awburst;
  input [3:0]S_AXI_awcache;
  input [3:0]S_AXI_awid;
  input [7:0]S_AXI_awlen;
  input [0:0]S_AXI_awlock;
  input [2:0]S_AXI_awprot;
  input [3:0]S_AXI_awqos;
  output S_AXI_awready;
  input [3:0]S_AXI_awregion;
  input [2:0]S_AXI_awsize;
  input S_AXI_awvalid;
  output [3:0]S_AXI_bid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [255:0]S_AXI_rdata;
  output [3:0]S_AXI_rid;
  output S_AXI_rlast;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [255:0]S_AXI_wdata;
  input S_AXI_wlast;
  output S_AXI_wready;
  input [31:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire M_ACLK_1;
  wire M_ARESETN_1;
  wire [63:0]s00_couplers_to_s00_data_fifo_ARADDR;
  wire [1:0]s00_couplers_to_s00_data_fifo_ARBURST;
  wire [3:0]s00_couplers_to_s00_data_fifo_ARCACHE;
  wire [3:0]s00_couplers_to_s00_data_fifo_ARID;
  wire [7:0]s00_couplers_to_s00_data_fifo_ARLEN;
  wire [0:0]s00_couplers_to_s00_data_fifo_ARLOCK;
  wire [2:0]s00_couplers_to_s00_data_fifo_ARPROT;
  wire [3:0]s00_couplers_to_s00_data_fifo_ARQOS;
  wire s00_couplers_to_s00_data_fifo_ARREADY;
  wire [3:0]s00_couplers_to_s00_data_fifo_ARREGION;
  wire [2:0]s00_couplers_to_s00_data_fifo_ARSIZE;
  wire s00_couplers_to_s00_data_fifo_ARVALID;
  wire [63:0]s00_couplers_to_s00_data_fifo_AWADDR;
  wire [1:0]s00_couplers_to_s00_data_fifo_AWBURST;
  wire [3:0]s00_couplers_to_s00_data_fifo_AWCACHE;
  wire [3:0]s00_couplers_to_s00_data_fifo_AWID;
  wire [7:0]s00_couplers_to_s00_data_fifo_AWLEN;
  wire [0:0]s00_couplers_to_s00_data_fifo_AWLOCK;
  wire [2:0]s00_couplers_to_s00_data_fifo_AWPROT;
  wire [3:0]s00_couplers_to_s00_data_fifo_AWQOS;
  wire s00_couplers_to_s00_data_fifo_AWREADY;
  wire [3:0]s00_couplers_to_s00_data_fifo_AWREGION;
  wire [2:0]s00_couplers_to_s00_data_fifo_AWSIZE;
  wire s00_couplers_to_s00_data_fifo_AWVALID;
  wire [3:0]s00_couplers_to_s00_data_fifo_BID;
  wire s00_couplers_to_s00_data_fifo_BREADY;
  wire [1:0]s00_couplers_to_s00_data_fifo_BRESP;
  wire s00_couplers_to_s00_data_fifo_BVALID;
  wire [255:0]s00_couplers_to_s00_data_fifo_RDATA;
  wire [3:0]s00_couplers_to_s00_data_fifo_RID;
  wire s00_couplers_to_s00_data_fifo_RLAST;
  wire s00_couplers_to_s00_data_fifo_RREADY;
  wire [1:0]s00_couplers_to_s00_data_fifo_RRESP;
  wire s00_couplers_to_s00_data_fifo_RVALID;
  wire [255:0]s00_couplers_to_s00_data_fifo_WDATA;
  wire s00_couplers_to_s00_data_fifo_WLAST;
  wire s00_couplers_to_s00_data_fifo_WREADY;
  wire [31:0]s00_couplers_to_s00_data_fifo_WSTRB;
  wire s00_couplers_to_s00_data_fifo_WVALID;
  wire [63:0]s00_data_fifo_to_s00_couplers_ARADDR;
  wire [1:0]s00_data_fifo_to_s00_couplers_ARBURST;
  wire [3:0]s00_data_fifo_to_s00_couplers_ARCACHE;
  wire [3:0]s00_data_fifo_to_s00_couplers_ARID;
  wire [7:0]s00_data_fifo_to_s00_couplers_ARLEN;
  wire [0:0]s00_data_fifo_to_s00_couplers_ARLOCK;
  wire [2:0]s00_data_fifo_to_s00_couplers_ARPROT;
  wire [3:0]s00_data_fifo_to_s00_couplers_ARQOS;
  wire s00_data_fifo_to_s00_couplers_ARREADY;
  wire [2:0]s00_data_fifo_to_s00_couplers_ARSIZE;
  wire s00_data_fifo_to_s00_couplers_ARVALID;
  wire [63:0]s00_data_fifo_to_s00_couplers_AWADDR;
  wire [1:0]s00_data_fifo_to_s00_couplers_AWBURST;
  wire [3:0]s00_data_fifo_to_s00_couplers_AWCACHE;
  wire [3:0]s00_data_fifo_to_s00_couplers_AWID;
  wire [7:0]s00_data_fifo_to_s00_couplers_AWLEN;
  wire [0:0]s00_data_fifo_to_s00_couplers_AWLOCK;
  wire [2:0]s00_data_fifo_to_s00_couplers_AWPROT;
  wire [3:0]s00_data_fifo_to_s00_couplers_AWQOS;
  wire s00_data_fifo_to_s00_couplers_AWREADY;
  wire [2:0]s00_data_fifo_to_s00_couplers_AWSIZE;
  wire s00_data_fifo_to_s00_couplers_AWVALID;
  wire [5:0]s00_data_fifo_to_s00_couplers_BID;
  wire s00_data_fifo_to_s00_couplers_BREADY;
  wire [1:0]s00_data_fifo_to_s00_couplers_BRESP;
  wire s00_data_fifo_to_s00_couplers_BVALID;
  wire [255:0]s00_data_fifo_to_s00_couplers_RDATA;
  wire [5:0]s00_data_fifo_to_s00_couplers_RID;
  wire s00_data_fifo_to_s00_couplers_RLAST;
  wire s00_data_fifo_to_s00_couplers_RREADY;
  wire [1:0]s00_data_fifo_to_s00_couplers_RRESP;
  wire s00_data_fifo_to_s00_couplers_RVALID;
  wire [255:0]s00_data_fifo_to_s00_couplers_WDATA;
  wire s00_data_fifo_to_s00_couplers_WLAST;
  wire s00_data_fifo_to_s00_couplers_WREADY;
  wire [31:0]s00_data_fifo_to_s00_couplers_WSTRB;
  wire s00_data_fifo_to_s00_couplers_WVALID;

  assign M_ACLK_1 = M_ACLK;
  assign M_ARESETN_1 = M_ARESETN;
  assign M_AXI_araddr[63:0] = s00_data_fifo_to_s00_couplers_ARADDR;
  assign M_AXI_arburst[1:0] = s00_data_fifo_to_s00_couplers_ARBURST;
  assign M_AXI_arcache[3:0] = s00_data_fifo_to_s00_couplers_ARCACHE;
  assign M_AXI_arid[3:0] = s00_data_fifo_to_s00_couplers_ARID;
  assign M_AXI_arlen[7:0] = s00_data_fifo_to_s00_couplers_ARLEN;
  assign M_AXI_arlock[0] = s00_data_fifo_to_s00_couplers_ARLOCK;
  assign M_AXI_arprot[2:0] = s00_data_fifo_to_s00_couplers_ARPROT;
  assign M_AXI_arqos[3:0] = s00_data_fifo_to_s00_couplers_ARQOS;
  assign M_AXI_arsize[2:0] = s00_data_fifo_to_s00_couplers_ARSIZE;
  assign M_AXI_arvalid = s00_data_fifo_to_s00_couplers_ARVALID;
  assign M_AXI_awaddr[63:0] = s00_data_fifo_to_s00_couplers_AWADDR;
  assign M_AXI_awburst[1:0] = s00_data_fifo_to_s00_couplers_AWBURST;
  assign M_AXI_awcache[3:0] = s00_data_fifo_to_s00_couplers_AWCACHE;
  assign M_AXI_awid[3:0] = s00_data_fifo_to_s00_couplers_AWID;
  assign M_AXI_awlen[7:0] = s00_data_fifo_to_s00_couplers_AWLEN;
  assign M_AXI_awlock[0] = s00_data_fifo_to_s00_couplers_AWLOCK;
  assign M_AXI_awprot[2:0] = s00_data_fifo_to_s00_couplers_AWPROT;
  assign M_AXI_awqos[3:0] = s00_data_fifo_to_s00_couplers_AWQOS;
  assign M_AXI_awsize[2:0] = s00_data_fifo_to_s00_couplers_AWSIZE;
  assign M_AXI_awvalid = s00_data_fifo_to_s00_couplers_AWVALID;
  assign M_AXI_bready = s00_data_fifo_to_s00_couplers_BREADY;
  assign M_AXI_rready = s00_data_fifo_to_s00_couplers_RREADY;
  assign M_AXI_wdata[255:0] = s00_data_fifo_to_s00_couplers_WDATA;
  assign M_AXI_wlast = s00_data_fifo_to_s00_couplers_WLAST;
  assign M_AXI_wstrb[31:0] = s00_data_fifo_to_s00_couplers_WSTRB;
  assign M_AXI_wvalid = s00_data_fifo_to_s00_couplers_WVALID;
  assign S_AXI_arready = s00_couplers_to_s00_data_fifo_ARREADY;
  assign S_AXI_awready = s00_couplers_to_s00_data_fifo_AWREADY;
  assign S_AXI_bid[3:0] = s00_couplers_to_s00_data_fifo_BID;
  assign S_AXI_bresp[1:0] = s00_couplers_to_s00_data_fifo_BRESP;
  assign S_AXI_bvalid = s00_couplers_to_s00_data_fifo_BVALID;
  assign S_AXI_rdata[255:0] = s00_couplers_to_s00_data_fifo_RDATA;
  assign S_AXI_rid[3:0] = s00_couplers_to_s00_data_fifo_RID;
  assign S_AXI_rlast = s00_couplers_to_s00_data_fifo_RLAST;
  assign S_AXI_rresp[1:0] = s00_couplers_to_s00_data_fifo_RRESP;
  assign S_AXI_rvalid = s00_couplers_to_s00_data_fifo_RVALID;
  assign S_AXI_wready = s00_couplers_to_s00_data_fifo_WREADY;
  assign s00_couplers_to_s00_data_fifo_ARADDR = S_AXI_araddr[63:0];
  assign s00_couplers_to_s00_data_fifo_ARBURST = S_AXI_arburst[1:0];
  assign s00_couplers_to_s00_data_fifo_ARCACHE = S_AXI_arcache[3:0];
  assign s00_couplers_to_s00_data_fifo_ARID = S_AXI_arid[3:0];
  assign s00_couplers_to_s00_data_fifo_ARLEN = S_AXI_arlen[7:0];
  assign s00_couplers_to_s00_data_fifo_ARLOCK = S_AXI_arlock[0];
  assign s00_couplers_to_s00_data_fifo_ARPROT = S_AXI_arprot[2:0];
  assign s00_couplers_to_s00_data_fifo_ARQOS = S_AXI_arqos[3:0];
  assign s00_couplers_to_s00_data_fifo_ARREGION = S_AXI_arregion[3:0];
  assign s00_couplers_to_s00_data_fifo_ARSIZE = S_AXI_arsize[2:0];
  assign s00_couplers_to_s00_data_fifo_ARVALID = S_AXI_arvalid;
  assign s00_couplers_to_s00_data_fifo_AWADDR = S_AXI_awaddr[63:0];
  assign s00_couplers_to_s00_data_fifo_AWBURST = S_AXI_awburst[1:0];
  assign s00_couplers_to_s00_data_fifo_AWCACHE = S_AXI_awcache[3:0];
  assign s00_couplers_to_s00_data_fifo_AWID = S_AXI_awid[3:0];
  assign s00_couplers_to_s00_data_fifo_AWLEN = S_AXI_awlen[7:0];
  assign s00_couplers_to_s00_data_fifo_AWLOCK = S_AXI_awlock[0];
  assign s00_couplers_to_s00_data_fifo_AWPROT = S_AXI_awprot[2:0];
  assign s00_couplers_to_s00_data_fifo_AWQOS = S_AXI_awqos[3:0];
  assign s00_couplers_to_s00_data_fifo_AWREGION = S_AXI_awregion[3:0];
  assign s00_couplers_to_s00_data_fifo_AWSIZE = S_AXI_awsize[2:0];
  assign s00_couplers_to_s00_data_fifo_AWVALID = S_AXI_awvalid;
  assign s00_couplers_to_s00_data_fifo_BREADY = S_AXI_bready;
  assign s00_couplers_to_s00_data_fifo_RREADY = S_AXI_rready;
  assign s00_couplers_to_s00_data_fifo_WDATA = S_AXI_wdata[255:0];
  assign s00_couplers_to_s00_data_fifo_WLAST = S_AXI_wlast;
  assign s00_couplers_to_s00_data_fifo_WSTRB = S_AXI_wstrb[31:0];
  assign s00_couplers_to_s00_data_fifo_WVALID = S_AXI_wvalid;
  assign s00_data_fifo_to_s00_couplers_ARREADY = M_AXI_arready;
  assign s00_data_fifo_to_s00_couplers_AWREADY = M_AXI_awready;
  assign s00_data_fifo_to_s00_couplers_BID = M_AXI_bid[5:0];
  assign s00_data_fifo_to_s00_couplers_BRESP = M_AXI_bresp[1:0];
  assign s00_data_fifo_to_s00_couplers_BVALID = M_AXI_bvalid;
  assign s00_data_fifo_to_s00_couplers_RDATA = M_AXI_rdata[255:0];
  assign s00_data_fifo_to_s00_couplers_RID = M_AXI_rid[5:0];
  assign s00_data_fifo_to_s00_couplers_RLAST = M_AXI_rlast;
  assign s00_data_fifo_to_s00_couplers_RRESP = M_AXI_rresp[1:0];
  assign s00_data_fifo_to_s00_couplers_RVALID = M_AXI_rvalid;
  assign s00_data_fifo_to_s00_couplers_WREADY = M_AXI_wready;
  dpd_jesd_s00_data_fifo_0 s00_data_fifo
       (.aclk(M_ACLK_1),
        .aresetn(M_ARESETN_1),
        .m_axi_araddr(s00_data_fifo_to_s00_couplers_ARADDR),
        .m_axi_arburst(s00_data_fifo_to_s00_couplers_ARBURST),
        .m_axi_arcache(s00_data_fifo_to_s00_couplers_ARCACHE),
        .m_axi_arid(s00_data_fifo_to_s00_couplers_ARID),
        .m_axi_arlen(s00_data_fifo_to_s00_couplers_ARLEN),
        .m_axi_arlock(s00_data_fifo_to_s00_couplers_ARLOCK),
        .m_axi_arprot(s00_data_fifo_to_s00_couplers_ARPROT),
        .m_axi_arqos(s00_data_fifo_to_s00_couplers_ARQOS),
        .m_axi_arready(s00_data_fifo_to_s00_couplers_ARREADY),
        .m_axi_arsize(s00_data_fifo_to_s00_couplers_ARSIZE),
        .m_axi_arvalid(s00_data_fifo_to_s00_couplers_ARVALID),
        .m_axi_awaddr(s00_data_fifo_to_s00_couplers_AWADDR),
        .m_axi_awburst(s00_data_fifo_to_s00_couplers_AWBURST),
        .m_axi_awcache(s00_data_fifo_to_s00_couplers_AWCACHE),
        .m_axi_awid(s00_data_fifo_to_s00_couplers_AWID),
        .m_axi_awlen(s00_data_fifo_to_s00_couplers_AWLEN),
        .m_axi_awlock(s00_data_fifo_to_s00_couplers_AWLOCK),
        .m_axi_awprot(s00_data_fifo_to_s00_couplers_AWPROT),
        .m_axi_awqos(s00_data_fifo_to_s00_couplers_AWQOS),
        .m_axi_awready(s00_data_fifo_to_s00_couplers_AWREADY),
        .m_axi_awsize(s00_data_fifo_to_s00_couplers_AWSIZE),
        .m_axi_awvalid(s00_data_fifo_to_s00_couplers_AWVALID),
        .m_axi_bid(s00_data_fifo_to_s00_couplers_BID[3:0]),
        .m_axi_bready(s00_data_fifo_to_s00_couplers_BREADY),
        .m_axi_bresp(s00_data_fifo_to_s00_couplers_BRESP),
        .m_axi_bvalid(s00_data_fifo_to_s00_couplers_BVALID),
        .m_axi_rdata(s00_data_fifo_to_s00_couplers_RDATA),
        .m_axi_rid(s00_data_fifo_to_s00_couplers_RID[3:0]),
        .m_axi_rlast(s00_data_fifo_to_s00_couplers_RLAST),
        .m_axi_rready(s00_data_fifo_to_s00_couplers_RREADY),
        .m_axi_rresp(s00_data_fifo_to_s00_couplers_RRESP),
        .m_axi_rvalid(s00_data_fifo_to_s00_couplers_RVALID),
        .m_axi_wdata(s00_data_fifo_to_s00_couplers_WDATA),
        .m_axi_wlast(s00_data_fifo_to_s00_couplers_WLAST),
        .m_axi_wready(s00_data_fifo_to_s00_couplers_WREADY),
        .m_axi_wstrb(s00_data_fifo_to_s00_couplers_WSTRB),
        .m_axi_wvalid(s00_data_fifo_to_s00_couplers_WVALID),
        .s_axi_araddr(s00_couplers_to_s00_data_fifo_ARADDR),
        .s_axi_arburst(s00_couplers_to_s00_data_fifo_ARBURST),
        .s_axi_arcache(s00_couplers_to_s00_data_fifo_ARCACHE),
        .s_axi_arid(s00_couplers_to_s00_data_fifo_ARID),
        .s_axi_arlen(s00_couplers_to_s00_data_fifo_ARLEN),
        .s_axi_arlock(s00_couplers_to_s00_data_fifo_ARLOCK),
        .s_axi_arprot(s00_couplers_to_s00_data_fifo_ARPROT),
        .s_axi_arqos(s00_couplers_to_s00_data_fifo_ARQOS),
        .s_axi_arready(s00_couplers_to_s00_data_fifo_ARREADY),
        .s_axi_arregion(s00_couplers_to_s00_data_fifo_ARREGION),
        .s_axi_arsize(s00_couplers_to_s00_data_fifo_ARSIZE),
        .s_axi_arvalid(s00_couplers_to_s00_data_fifo_ARVALID),
        .s_axi_awaddr(s00_couplers_to_s00_data_fifo_AWADDR),
        .s_axi_awburst(s00_couplers_to_s00_data_fifo_AWBURST),
        .s_axi_awcache(s00_couplers_to_s00_data_fifo_AWCACHE),
        .s_axi_awid(s00_couplers_to_s00_data_fifo_AWID),
        .s_axi_awlen(s00_couplers_to_s00_data_fifo_AWLEN),
        .s_axi_awlock(s00_couplers_to_s00_data_fifo_AWLOCK),
        .s_axi_awprot(s00_couplers_to_s00_data_fifo_AWPROT),
        .s_axi_awqos(s00_couplers_to_s00_data_fifo_AWQOS),
        .s_axi_awready(s00_couplers_to_s00_data_fifo_AWREADY),
        .s_axi_awregion(s00_couplers_to_s00_data_fifo_AWREGION),
        .s_axi_awsize(s00_couplers_to_s00_data_fifo_AWSIZE),
        .s_axi_awvalid(s00_couplers_to_s00_data_fifo_AWVALID),
        .s_axi_bid(s00_couplers_to_s00_data_fifo_BID),
        .s_axi_bready(s00_couplers_to_s00_data_fifo_BREADY),
        .s_axi_bresp(s00_couplers_to_s00_data_fifo_BRESP),
        .s_axi_bvalid(s00_couplers_to_s00_data_fifo_BVALID),
        .s_axi_rdata(s00_couplers_to_s00_data_fifo_RDATA),
        .s_axi_rid(s00_couplers_to_s00_data_fifo_RID),
        .s_axi_rlast(s00_couplers_to_s00_data_fifo_RLAST),
        .s_axi_rready(s00_couplers_to_s00_data_fifo_RREADY),
        .s_axi_rresp(s00_couplers_to_s00_data_fifo_RRESP),
        .s_axi_rvalid(s00_couplers_to_s00_data_fifo_RVALID),
        .s_axi_wdata(s00_couplers_to_s00_data_fifo_WDATA),
        .s_axi_wlast(s00_couplers_to_s00_data_fifo_WLAST),
        .s_axi_wready(s00_couplers_to_s00_data_fifo_WREADY),
        .s_axi_wstrb(s00_couplers_to_s00_data_fifo_WSTRB),
        .s_axi_wvalid(s00_couplers_to_s00_data_fifo_WVALID));
endmodule

module s01_couplers_imp_1G3J284
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arburst,
    M_AXI_arcache,
    M_AXI_arid,
    M_AXI_arlen,
    M_AXI_arlock,
    M_AXI_arprot,
    M_AXI_arqos,
    M_AXI_arready,
    M_AXI_arsize,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awburst,
    M_AXI_awcache,
    M_AXI_awid,
    M_AXI_awlen,
    M_AXI_awlock,
    M_AXI_awprot,
    M_AXI_awqos,
    M_AXI_awready,
    M_AXI_awsize,
    M_AXI_awvalid,
    M_AXI_bid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rid,
    M_AXI_rlast,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wlast,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arburst,
    S_AXI_arcache,
    S_AXI_arid,
    S_AXI_arlen,
    S_AXI_arlock,
    S_AXI_arprot,
    S_AXI_arqos,
    S_AXI_arready,
    S_AXI_arregion,
    S_AXI_arsize,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awburst,
    S_AXI_awcache,
    S_AXI_awid,
    S_AXI_awlen,
    S_AXI_awlock,
    S_AXI_awprot,
    S_AXI_awqos,
    S_AXI_awready,
    S_AXI_awregion,
    S_AXI_awsize,
    S_AXI_awvalid,
    S_AXI_bid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rid,
    S_AXI_rlast,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wlast,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [63:0]M_AXI_araddr;
  output [1:0]M_AXI_arburst;
  output [3:0]M_AXI_arcache;
  output [3:0]M_AXI_arid;
  output [7:0]M_AXI_arlen;
  output [0:0]M_AXI_arlock;
  output [2:0]M_AXI_arprot;
  output [3:0]M_AXI_arqos;
  input M_AXI_arready;
  output [2:0]M_AXI_arsize;
  output M_AXI_arvalid;
  output [63:0]M_AXI_awaddr;
  output [1:0]M_AXI_awburst;
  output [3:0]M_AXI_awcache;
  output [3:0]M_AXI_awid;
  output [7:0]M_AXI_awlen;
  output [0:0]M_AXI_awlock;
  output [2:0]M_AXI_awprot;
  output [3:0]M_AXI_awqos;
  input M_AXI_awready;
  output [2:0]M_AXI_awsize;
  output M_AXI_awvalid;
  input [5:0]M_AXI_bid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [255:0]M_AXI_rdata;
  input [5:0]M_AXI_rid;
  input M_AXI_rlast;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [255:0]M_AXI_wdata;
  output M_AXI_wlast;
  input M_AXI_wready;
  output [31:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [63:0]S_AXI_araddr;
  input [1:0]S_AXI_arburst;
  input [3:0]S_AXI_arcache;
  input [3:0]S_AXI_arid;
  input [7:0]S_AXI_arlen;
  input [0:0]S_AXI_arlock;
  input [2:0]S_AXI_arprot;
  input [3:0]S_AXI_arqos;
  output S_AXI_arready;
  input [3:0]S_AXI_arregion;
  input [2:0]S_AXI_arsize;
  input S_AXI_arvalid;
  input [63:0]S_AXI_awaddr;
  input [1:0]S_AXI_awburst;
  input [3:0]S_AXI_awcache;
  input [3:0]S_AXI_awid;
  input [7:0]S_AXI_awlen;
  input [0:0]S_AXI_awlock;
  input [2:0]S_AXI_awprot;
  input [3:0]S_AXI_awqos;
  output S_AXI_awready;
  input [3:0]S_AXI_awregion;
  input [2:0]S_AXI_awsize;
  input S_AXI_awvalid;
  output [3:0]S_AXI_bid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [255:0]S_AXI_rdata;
  output [3:0]S_AXI_rid;
  output S_AXI_rlast;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [255:0]S_AXI_wdata;
  input S_AXI_wlast;
  output S_AXI_wready;
  input [31:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire M_ACLK_1;
  wire M_ARESETN_1;
  wire [63:0]s01_couplers_to_s01_data_fifo_ARADDR;
  wire [1:0]s01_couplers_to_s01_data_fifo_ARBURST;
  wire [3:0]s01_couplers_to_s01_data_fifo_ARCACHE;
  wire [3:0]s01_couplers_to_s01_data_fifo_ARID;
  wire [7:0]s01_couplers_to_s01_data_fifo_ARLEN;
  wire [0:0]s01_couplers_to_s01_data_fifo_ARLOCK;
  wire [2:0]s01_couplers_to_s01_data_fifo_ARPROT;
  wire [3:0]s01_couplers_to_s01_data_fifo_ARQOS;
  wire s01_couplers_to_s01_data_fifo_ARREADY;
  wire [3:0]s01_couplers_to_s01_data_fifo_ARREGION;
  wire [2:0]s01_couplers_to_s01_data_fifo_ARSIZE;
  wire s01_couplers_to_s01_data_fifo_ARVALID;
  wire [63:0]s01_couplers_to_s01_data_fifo_AWADDR;
  wire [1:0]s01_couplers_to_s01_data_fifo_AWBURST;
  wire [3:0]s01_couplers_to_s01_data_fifo_AWCACHE;
  wire [3:0]s01_couplers_to_s01_data_fifo_AWID;
  wire [7:0]s01_couplers_to_s01_data_fifo_AWLEN;
  wire [0:0]s01_couplers_to_s01_data_fifo_AWLOCK;
  wire [2:0]s01_couplers_to_s01_data_fifo_AWPROT;
  wire [3:0]s01_couplers_to_s01_data_fifo_AWQOS;
  wire s01_couplers_to_s01_data_fifo_AWREADY;
  wire [3:0]s01_couplers_to_s01_data_fifo_AWREGION;
  wire [2:0]s01_couplers_to_s01_data_fifo_AWSIZE;
  wire s01_couplers_to_s01_data_fifo_AWVALID;
  wire [3:0]s01_couplers_to_s01_data_fifo_BID;
  wire s01_couplers_to_s01_data_fifo_BREADY;
  wire [1:0]s01_couplers_to_s01_data_fifo_BRESP;
  wire s01_couplers_to_s01_data_fifo_BVALID;
  wire [255:0]s01_couplers_to_s01_data_fifo_RDATA;
  wire [3:0]s01_couplers_to_s01_data_fifo_RID;
  wire s01_couplers_to_s01_data_fifo_RLAST;
  wire s01_couplers_to_s01_data_fifo_RREADY;
  wire [1:0]s01_couplers_to_s01_data_fifo_RRESP;
  wire s01_couplers_to_s01_data_fifo_RVALID;
  wire [255:0]s01_couplers_to_s01_data_fifo_WDATA;
  wire s01_couplers_to_s01_data_fifo_WLAST;
  wire s01_couplers_to_s01_data_fifo_WREADY;
  wire [31:0]s01_couplers_to_s01_data_fifo_WSTRB;
  wire s01_couplers_to_s01_data_fifo_WVALID;
  wire [63:0]s01_data_fifo_to_s01_couplers_ARADDR;
  wire [1:0]s01_data_fifo_to_s01_couplers_ARBURST;
  wire [3:0]s01_data_fifo_to_s01_couplers_ARCACHE;
  wire [3:0]s01_data_fifo_to_s01_couplers_ARID;
  wire [7:0]s01_data_fifo_to_s01_couplers_ARLEN;
  wire [0:0]s01_data_fifo_to_s01_couplers_ARLOCK;
  wire [2:0]s01_data_fifo_to_s01_couplers_ARPROT;
  wire [3:0]s01_data_fifo_to_s01_couplers_ARQOS;
  wire s01_data_fifo_to_s01_couplers_ARREADY;
  wire [2:0]s01_data_fifo_to_s01_couplers_ARSIZE;
  wire s01_data_fifo_to_s01_couplers_ARVALID;
  wire [63:0]s01_data_fifo_to_s01_couplers_AWADDR;
  wire [1:0]s01_data_fifo_to_s01_couplers_AWBURST;
  wire [3:0]s01_data_fifo_to_s01_couplers_AWCACHE;
  wire [3:0]s01_data_fifo_to_s01_couplers_AWID;
  wire [7:0]s01_data_fifo_to_s01_couplers_AWLEN;
  wire [0:0]s01_data_fifo_to_s01_couplers_AWLOCK;
  wire [2:0]s01_data_fifo_to_s01_couplers_AWPROT;
  wire [3:0]s01_data_fifo_to_s01_couplers_AWQOS;
  wire s01_data_fifo_to_s01_couplers_AWREADY;
  wire [2:0]s01_data_fifo_to_s01_couplers_AWSIZE;
  wire s01_data_fifo_to_s01_couplers_AWVALID;
  wire [5:0]s01_data_fifo_to_s01_couplers_BID;
  wire s01_data_fifo_to_s01_couplers_BREADY;
  wire [1:0]s01_data_fifo_to_s01_couplers_BRESP;
  wire s01_data_fifo_to_s01_couplers_BVALID;
  wire [255:0]s01_data_fifo_to_s01_couplers_RDATA;
  wire [5:0]s01_data_fifo_to_s01_couplers_RID;
  wire s01_data_fifo_to_s01_couplers_RLAST;
  wire s01_data_fifo_to_s01_couplers_RREADY;
  wire [1:0]s01_data_fifo_to_s01_couplers_RRESP;
  wire s01_data_fifo_to_s01_couplers_RVALID;
  wire [255:0]s01_data_fifo_to_s01_couplers_WDATA;
  wire s01_data_fifo_to_s01_couplers_WLAST;
  wire s01_data_fifo_to_s01_couplers_WREADY;
  wire [31:0]s01_data_fifo_to_s01_couplers_WSTRB;
  wire s01_data_fifo_to_s01_couplers_WVALID;

  assign M_ACLK_1 = M_ACLK;
  assign M_ARESETN_1 = M_ARESETN;
  assign M_AXI_araddr[63:0] = s01_data_fifo_to_s01_couplers_ARADDR;
  assign M_AXI_arburst[1:0] = s01_data_fifo_to_s01_couplers_ARBURST;
  assign M_AXI_arcache[3:0] = s01_data_fifo_to_s01_couplers_ARCACHE;
  assign M_AXI_arid[3:0] = s01_data_fifo_to_s01_couplers_ARID;
  assign M_AXI_arlen[7:0] = s01_data_fifo_to_s01_couplers_ARLEN;
  assign M_AXI_arlock[0] = s01_data_fifo_to_s01_couplers_ARLOCK;
  assign M_AXI_arprot[2:0] = s01_data_fifo_to_s01_couplers_ARPROT;
  assign M_AXI_arqos[3:0] = s01_data_fifo_to_s01_couplers_ARQOS;
  assign M_AXI_arsize[2:0] = s01_data_fifo_to_s01_couplers_ARSIZE;
  assign M_AXI_arvalid = s01_data_fifo_to_s01_couplers_ARVALID;
  assign M_AXI_awaddr[63:0] = s01_data_fifo_to_s01_couplers_AWADDR;
  assign M_AXI_awburst[1:0] = s01_data_fifo_to_s01_couplers_AWBURST;
  assign M_AXI_awcache[3:0] = s01_data_fifo_to_s01_couplers_AWCACHE;
  assign M_AXI_awid[3:0] = s01_data_fifo_to_s01_couplers_AWID;
  assign M_AXI_awlen[7:0] = s01_data_fifo_to_s01_couplers_AWLEN;
  assign M_AXI_awlock[0] = s01_data_fifo_to_s01_couplers_AWLOCK;
  assign M_AXI_awprot[2:0] = s01_data_fifo_to_s01_couplers_AWPROT;
  assign M_AXI_awqos[3:0] = s01_data_fifo_to_s01_couplers_AWQOS;
  assign M_AXI_awsize[2:0] = s01_data_fifo_to_s01_couplers_AWSIZE;
  assign M_AXI_awvalid = s01_data_fifo_to_s01_couplers_AWVALID;
  assign M_AXI_bready = s01_data_fifo_to_s01_couplers_BREADY;
  assign M_AXI_rready = s01_data_fifo_to_s01_couplers_RREADY;
  assign M_AXI_wdata[255:0] = s01_data_fifo_to_s01_couplers_WDATA;
  assign M_AXI_wlast = s01_data_fifo_to_s01_couplers_WLAST;
  assign M_AXI_wstrb[31:0] = s01_data_fifo_to_s01_couplers_WSTRB;
  assign M_AXI_wvalid = s01_data_fifo_to_s01_couplers_WVALID;
  assign S_AXI_arready = s01_couplers_to_s01_data_fifo_ARREADY;
  assign S_AXI_awready = s01_couplers_to_s01_data_fifo_AWREADY;
  assign S_AXI_bid[3:0] = s01_couplers_to_s01_data_fifo_BID;
  assign S_AXI_bresp[1:0] = s01_couplers_to_s01_data_fifo_BRESP;
  assign S_AXI_bvalid = s01_couplers_to_s01_data_fifo_BVALID;
  assign S_AXI_rdata[255:0] = s01_couplers_to_s01_data_fifo_RDATA;
  assign S_AXI_rid[3:0] = s01_couplers_to_s01_data_fifo_RID;
  assign S_AXI_rlast = s01_couplers_to_s01_data_fifo_RLAST;
  assign S_AXI_rresp[1:0] = s01_couplers_to_s01_data_fifo_RRESP;
  assign S_AXI_rvalid = s01_couplers_to_s01_data_fifo_RVALID;
  assign S_AXI_wready = s01_couplers_to_s01_data_fifo_WREADY;
  assign s01_couplers_to_s01_data_fifo_ARADDR = S_AXI_araddr[63:0];
  assign s01_couplers_to_s01_data_fifo_ARBURST = S_AXI_arburst[1:0];
  assign s01_couplers_to_s01_data_fifo_ARCACHE = S_AXI_arcache[3:0];
  assign s01_couplers_to_s01_data_fifo_ARID = S_AXI_arid[3:0];
  assign s01_couplers_to_s01_data_fifo_ARLEN = S_AXI_arlen[7:0];
  assign s01_couplers_to_s01_data_fifo_ARLOCK = S_AXI_arlock[0];
  assign s01_couplers_to_s01_data_fifo_ARPROT = S_AXI_arprot[2:0];
  assign s01_couplers_to_s01_data_fifo_ARQOS = S_AXI_arqos[3:0];
  assign s01_couplers_to_s01_data_fifo_ARREGION = S_AXI_arregion[3:0];
  assign s01_couplers_to_s01_data_fifo_ARSIZE = S_AXI_arsize[2:0];
  assign s01_couplers_to_s01_data_fifo_ARVALID = S_AXI_arvalid;
  assign s01_couplers_to_s01_data_fifo_AWADDR = S_AXI_awaddr[63:0];
  assign s01_couplers_to_s01_data_fifo_AWBURST = S_AXI_awburst[1:0];
  assign s01_couplers_to_s01_data_fifo_AWCACHE = S_AXI_awcache[3:0];
  assign s01_couplers_to_s01_data_fifo_AWID = S_AXI_awid[3:0];
  assign s01_couplers_to_s01_data_fifo_AWLEN = S_AXI_awlen[7:0];
  assign s01_couplers_to_s01_data_fifo_AWLOCK = S_AXI_awlock[0];
  assign s01_couplers_to_s01_data_fifo_AWPROT = S_AXI_awprot[2:0];
  assign s01_couplers_to_s01_data_fifo_AWQOS = S_AXI_awqos[3:0];
  assign s01_couplers_to_s01_data_fifo_AWREGION = S_AXI_awregion[3:0];
  assign s01_couplers_to_s01_data_fifo_AWSIZE = S_AXI_awsize[2:0];
  assign s01_couplers_to_s01_data_fifo_AWVALID = S_AXI_awvalid;
  assign s01_couplers_to_s01_data_fifo_BREADY = S_AXI_bready;
  assign s01_couplers_to_s01_data_fifo_RREADY = S_AXI_rready;
  assign s01_couplers_to_s01_data_fifo_WDATA = S_AXI_wdata[255:0];
  assign s01_couplers_to_s01_data_fifo_WLAST = S_AXI_wlast;
  assign s01_couplers_to_s01_data_fifo_WSTRB = S_AXI_wstrb[31:0];
  assign s01_couplers_to_s01_data_fifo_WVALID = S_AXI_wvalid;
  assign s01_data_fifo_to_s01_couplers_ARREADY = M_AXI_arready;
  assign s01_data_fifo_to_s01_couplers_AWREADY = M_AXI_awready;
  assign s01_data_fifo_to_s01_couplers_BID = M_AXI_bid[5:0];
  assign s01_data_fifo_to_s01_couplers_BRESP = M_AXI_bresp[1:0];
  assign s01_data_fifo_to_s01_couplers_BVALID = M_AXI_bvalid;
  assign s01_data_fifo_to_s01_couplers_RDATA = M_AXI_rdata[255:0];
  assign s01_data_fifo_to_s01_couplers_RID = M_AXI_rid[5:0];
  assign s01_data_fifo_to_s01_couplers_RLAST = M_AXI_rlast;
  assign s01_data_fifo_to_s01_couplers_RRESP = M_AXI_rresp[1:0];
  assign s01_data_fifo_to_s01_couplers_RVALID = M_AXI_rvalid;
  assign s01_data_fifo_to_s01_couplers_WREADY = M_AXI_wready;
  dpd_jesd_s01_data_fifo_0 s01_data_fifo
       (.aclk(M_ACLK_1),
        .aresetn(M_ARESETN_1),
        .m_axi_araddr(s01_data_fifo_to_s01_couplers_ARADDR),
        .m_axi_arburst(s01_data_fifo_to_s01_couplers_ARBURST),
        .m_axi_arcache(s01_data_fifo_to_s01_couplers_ARCACHE),
        .m_axi_arid(s01_data_fifo_to_s01_couplers_ARID),
        .m_axi_arlen(s01_data_fifo_to_s01_couplers_ARLEN),
        .m_axi_arlock(s01_data_fifo_to_s01_couplers_ARLOCK),
        .m_axi_arprot(s01_data_fifo_to_s01_couplers_ARPROT),
        .m_axi_arqos(s01_data_fifo_to_s01_couplers_ARQOS),
        .m_axi_arready(s01_data_fifo_to_s01_couplers_ARREADY),
        .m_axi_arsize(s01_data_fifo_to_s01_couplers_ARSIZE),
        .m_axi_arvalid(s01_data_fifo_to_s01_couplers_ARVALID),
        .m_axi_awaddr(s01_data_fifo_to_s01_couplers_AWADDR),
        .m_axi_awburst(s01_data_fifo_to_s01_couplers_AWBURST),
        .m_axi_awcache(s01_data_fifo_to_s01_couplers_AWCACHE),
        .m_axi_awid(s01_data_fifo_to_s01_couplers_AWID),
        .m_axi_awlen(s01_data_fifo_to_s01_couplers_AWLEN),
        .m_axi_awlock(s01_data_fifo_to_s01_couplers_AWLOCK),
        .m_axi_awprot(s01_data_fifo_to_s01_couplers_AWPROT),
        .m_axi_awqos(s01_data_fifo_to_s01_couplers_AWQOS),
        .m_axi_awready(s01_data_fifo_to_s01_couplers_AWREADY),
        .m_axi_awsize(s01_data_fifo_to_s01_couplers_AWSIZE),
        .m_axi_awvalid(s01_data_fifo_to_s01_couplers_AWVALID),
        .m_axi_bid(s01_data_fifo_to_s01_couplers_BID[3:0]),
        .m_axi_bready(s01_data_fifo_to_s01_couplers_BREADY),
        .m_axi_bresp(s01_data_fifo_to_s01_couplers_BRESP),
        .m_axi_bvalid(s01_data_fifo_to_s01_couplers_BVALID),
        .m_axi_rdata(s01_data_fifo_to_s01_couplers_RDATA),
        .m_axi_rid(s01_data_fifo_to_s01_couplers_RID[3:0]),
        .m_axi_rlast(s01_data_fifo_to_s01_couplers_RLAST),
        .m_axi_rready(s01_data_fifo_to_s01_couplers_RREADY),
        .m_axi_rresp(s01_data_fifo_to_s01_couplers_RRESP),
        .m_axi_rvalid(s01_data_fifo_to_s01_couplers_RVALID),
        .m_axi_wdata(s01_data_fifo_to_s01_couplers_WDATA),
        .m_axi_wlast(s01_data_fifo_to_s01_couplers_WLAST),
        .m_axi_wready(s01_data_fifo_to_s01_couplers_WREADY),
        .m_axi_wstrb(s01_data_fifo_to_s01_couplers_WSTRB),
        .m_axi_wvalid(s01_data_fifo_to_s01_couplers_WVALID),
        .s_axi_araddr(s01_couplers_to_s01_data_fifo_ARADDR),
        .s_axi_arburst(s01_couplers_to_s01_data_fifo_ARBURST),
        .s_axi_arcache(s01_couplers_to_s01_data_fifo_ARCACHE),
        .s_axi_arid(s01_couplers_to_s01_data_fifo_ARID),
        .s_axi_arlen(s01_couplers_to_s01_data_fifo_ARLEN),
        .s_axi_arlock(s01_couplers_to_s01_data_fifo_ARLOCK),
        .s_axi_arprot(s01_couplers_to_s01_data_fifo_ARPROT),
        .s_axi_arqos(s01_couplers_to_s01_data_fifo_ARQOS),
        .s_axi_arready(s01_couplers_to_s01_data_fifo_ARREADY),
        .s_axi_arregion(s01_couplers_to_s01_data_fifo_ARREGION),
        .s_axi_arsize(s01_couplers_to_s01_data_fifo_ARSIZE),
        .s_axi_arvalid(s01_couplers_to_s01_data_fifo_ARVALID),
        .s_axi_awaddr(s01_couplers_to_s01_data_fifo_AWADDR),
        .s_axi_awburst(s01_couplers_to_s01_data_fifo_AWBURST),
        .s_axi_awcache(s01_couplers_to_s01_data_fifo_AWCACHE),
        .s_axi_awid(s01_couplers_to_s01_data_fifo_AWID),
        .s_axi_awlen(s01_couplers_to_s01_data_fifo_AWLEN),
        .s_axi_awlock(s01_couplers_to_s01_data_fifo_AWLOCK),
        .s_axi_awprot(s01_couplers_to_s01_data_fifo_AWPROT),
        .s_axi_awqos(s01_couplers_to_s01_data_fifo_AWQOS),
        .s_axi_awready(s01_couplers_to_s01_data_fifo_AWREADY),
        .s_axi_awregion(s01_couplers_to_s01_data_fifo_AWREGION),
        .s_axi_awsize(s01_couplers_to_s01_data_fifo_AWSIZE),
        .s_axi_awvalid(s01_couplers_to_s01_data_fifo_AWVALID),
        .s_axi_bid(s01_couplers_to_s01_data_fifo_BID),
        .s_axi_bready(s01_couplers_to_s01_data_fifo_BREADY),
        .s_axi_bresp(s01_couplers_to_s01_data_fifo_BRESP),
        .s_axi_bvalid(s01_couplers_to_s01_data_fifo_BVALID),
        .s_axi_rdata(s01_couplers_to_s01_data_fifo_RDATA),
        .s_axi_rid(s01_couplers_to_s01_data_fifo_RID),
        .s_axi_rlast(s01_couplers_to_s01_data_fifo_RLAST),
        .s_axi_rready(s01_couplers_to_s01_data_fifo_RREADY),
        .s_axi_rresp(s01_couplers_to_s01_data_fifo_RRESP),
        .s_axi_rvalid(s01_couplers_to_s01_data_fifo_RVALID),
        .s_axi_wdata(s01_couplers_to_s01_data_fifo_WDATA),
        .s_axi_wlast(s01_couplers_to_s01_data_fifo_WLAST),
        .s_axi_wready(s01_couplers_to_s01_data_fifo_WREADY),
        .s_axi_wstrb(s01_couplers_to_s01_data_fifo_WSTRB),
        .s_axi_wvalid(s01_couplers_to_s01_data_fifo_WVALID));
endmodule

module s02_couplers_imp_MJS606
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arburst,
    M_AXI_arcache,
    M_AXI_arlen,
    M_AXI_arlock,
    M_AXI_arprot,
    M_AXI_arqos,
    M_AXI_arready,
    M_AXI_arsize,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awburst,
    M_AXI_awcache,
    M_AXI_awlen,
    M_AXI_awlock,
    M_AXI_awprot,
    M_AXI_awqos,
    M_AXI_awready,
    M_AXI_awsize,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rlast,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wlast,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arburst,
    S_AXI_arcache,
    S_AXI_arlen,
    S_AXI_arlock,
    S_AXI_arprot,
    S_AXI_arqos,
    S_AXI_arready,
    S_AXI_arregion,
    S_AXI_arsize,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awburst,
    S_AXI_awcache,
    S_AXI_awlen,
    S_AXI_awlock,
    S_AXI_awprot,
    S_AXI_awqos,
    S_AXI_awready,
    S_AXI_awregion,
    S_AXI_awsize,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rlast,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wlast,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [39:0]M_AXI_araddr;
  output [1:0]M_AXI_arburst;
  output [3:0]M_AXI_arcache;
  output [7:0]M_AXI_arlen;
  output [0:0]M_AXI_arlock;
  output [2:0]M_AXI_arprot;
  output [3:0]M_AXI_arqos;
  input M_AXI_arready;
  output [2:0]M_AXI_arsize;
  output M_AXI_arvalid;
  output [39:0]M_AXI_awaddr;
  output [1:0]M_AXI_awburst;
  output [3:0]M_AXI_awcache;
  output [7:0]M_AXI_awlen;
  output [0:0]M_AXI_awlock;
  output [2:0]M_AXI_awprot;
  output [3:0]M_AXI_awqos;
  input M_AXI_awready;
  output [2:0]M_AXI_awsize;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [255:0]M_AXI_rdata;
  input M_AXI_rlast;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [255:0]M_AXI_wdata;
  output M_AXI_wlast;
  input M_AXI_wready;
  output [31:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [39:0]S_AXI_araddr;
  input [1:0]S_AXI_arburst;
  input [3:0]S_AXI_arcache;
  input [7:0]S_AXI_arlen;
  input [0:0]S_AXI_arlock;
  input [2:0]S_AXI_arprot;
  input [3:0]S_AXI_arqos;
  output S_AXI_arready;
  input [3:0]S_AXI_arregion;
  input [2:0]S_AXI_arsize;
  input S_AXI_arvalid;
  input [39:0]S_AXI_awaddr;
  input [1:0]S_AXI_awburst;
  input [3:0]S_AXI_awcache;
  input [7:0]S_AXI_awlen;
  input [0:0]S_AXI_awlock;
  input [2:0]S_AXI_awprot;
  input [3:0]S_AXI_awqos;
  output S_AXI_awready;
  input [3:0]S_AXI_awregion;
  input [2:0]S_AXI_awsize;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [255:0]S_AXI_rdata;
  output S_AXI_rlast;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [255:0]S_AXI_wdata;
  input S_AXI_wlast;
  output S_AXI_wready;
  input [31:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire M_ACLK_1;
  wire M_ARESETN_1;
  wire S_ACLK_1;
  wire S_ARESETN_1;
  wire [39:0]auto_cc_to_s02_data_fifo_ARADDR;
  wire [1:0]auto_cc_to_s02_data_fifo_ARBURST;
  wire [3:0]auto_cc_to_s02_data_fifo_ARCACHE;
  wire [7:0]auto_cc_to_s02_data_fifo_ARLEN;
  wire [0:0]auto_cc_to_s02_data_fifo_ARLOCK;
  wire [2:0]auto_cc_to_s02_data_fifo_ARPROT;
  wire [3:0]auto_cc_to_s02_data_fifo_ARQOS;
  wire auto_cc_to_s02_data_fifo_ARREADY;
  wire [3:0]auto_cc_to_s02_data_fifo_ARREGION;
  wire [2:0]auto_cc_to_s02_data_fifo_ARSIZE;
  wire auto_cc_to_s02_data_fifo_ARVALID;
  wire [39:0]auto_cc_to_s02_data_fifo_AWADDR;
  wire [1:0]auto_cc_to_s02_data_fifo_AWBURST;
  wire [3:0]auto_cc_to_s02_data_fifo_AWCACHE;
  wire [7:0]auto_cc_to_s02_data_fifo_AWLEN;
  wire [0:0]auto_cc_to_s02_data_fifo_AWLOCK;
  wire [2:0]auto_cc_to_s02_data_fifo_AWPROT;
  wire [3:0]auto_cc_to_s02_data_fifo_AWQOS;
  wire auto_cc_to_s02_data_fifo_AWREADY;
  wire [3:0]auto_cc_to_s02_data_fifo_AWREGION;
  wire [2:0]auto_cc_to_s02_data_fifo_AWSIZE;
  wire auto_cc_to_s02_data_fifo_AWVALID;
  wire auto_cc_to_s02_data_fifo_BREADY;
  wire [1:0]auto_cc_to_s02_data_fifo_BRESP;
  wire auto_cc_to_s02_data_fifo_BVALID;
  wire [255:0]auto_cc_to_s02_data_fifo_RDATA;
  wire auto_cc_to_s02_data_fifo_RLAST;
  wire auto_cc_to_s02_data_fifo_RREADY;
  wire [1:0]auto_cc_to_s02_data_fifo_RRESP;
  wire auto_cc_to_s02_data_fifo_RVALID;
  wire [255:0]auto_cc_to_s02_data_fifo_WDATA;
  wire auto_cc_to_s02_data_fifo_WLAST;
  wire auto_cc_to_s02_data_fifo_WREADY;
  wire [31:0]auto_cc_to_s02_data_fifo_WSTRB;
  wire auto_cc_to_s02_data_fifo_WVALID;
  wire [39:0]s02_couplers_to_auto_cc_ARADDR;
  wire [1:0]s02_couplers_to_auto_cc_ARBURST;
  wire [3:0]s02_couplers_to_auto_cc_ARCACHE;
  wire [7:0]s02_couplers_to_auto_cc_ARLEN;
  wire [0:0]s02_couplers_to_auto_cc_ARLOCK;
  wire [2:0]s02_couplers_to_auto_cc_ARPROT;
  wire [3:0]s02_couplers_to_auto_cc_ARQOS;
  wire s02_couplers_to_auto_cc_ARREADY;
  wire [3:0]s02_couplers_to_auto_cc_ARREGION;
  wire [2:0]s02_couplers_to_auto_cc_ARSIZE;
  wire s02_couplers_to_auto_cc_ARVALID;
  wire [39:0]s02_couplers_to_auto_cc_AWADDR;
  wire [1:0]s02_couplers_to_auto_cc_AWBURST;
  wire [3:0]s02_couplers_to_auto_cc_AWCACHE;
  wire [7:0]s02_couplers_to_auto_cc_AWLEN;
  wire [0:0]s02_couplers_to_auto_cc_AWLOCK;
  wire [2:0]s02_couplers_to_auto_cc_AWPROT;
  wire [3:0]s02_couplers_to_auto_cc_AWQOS;
  wire s02_couplers_to_auto_cc_AWREADY;
  wire [3:0]s02_couplers_to_auto_cc_AWREGION;
  wire [2:0]s02_couplers_to_auto_cc_AWSIZE;
  wire s02_couplers_to_auto_cc_AWVALID;
  wire s02_couplers_to_auto_cc_BREADY;
  wire [1:0]s02_couplers_to_auto_cc_BRESP;
  wire s02_couplers_to_auto_cc_BVALID;
  wire [255:0]s02_couplers_to_auto_cc_RDATA;
  wire s02_couplers_to_auto_cc_RLAST;
  wire s02_couplers_to_auto_cc_RREADY;
  wire [1:0]s02_couplers_to_auto_cc_RRESP;
  wire s02_couplers_to_auto_cc_RVALID;
  wire [255:0]s02_couplers_to_auto_cc_WDATA;
  wire s02_couplers_to_auto_cc_WLAST;
  wire s02_couplers_to_auto_cc_WREADY;
  wire [31:0]s02_couplers_to_auto_cc_WSTRB;
  wire s02_couplers_to_auto_cc_WVALID;
  wire [39:0]s02_data_fifo_to_s02_couplers_ARADDR;
  wire [1:0]s02_data_fifo_to_s02_couplers_ARBURST;
  wire [3:0]s02_data_fifo_to_s02_couplers_ARCACHE;
  wire [7:0]s02_data_fifo_to_s02_couplers_ARLEN;
  wire [0:0]s02_data_fifo_to_s02_couplers_ARLOCK;
  wire [2:0]s02_data_fifo_to_s02_couplers_ARPROT;
  wire [3:0]s02_data_fifo_to_s02_couplers_ARQOS;
  wire s02_data_fifo_to_s02_couplers_ARREADY;
  wire [2:0]s02_data_fifo_to_s02_couplers_ARSIZE;
  wire s02_data_fifo_to_s02_couplers_ARVALID;
  wire [39:0]s02_data_fifo_to_s02_couplers_AWADDR;
  wire [1:0]s02_data_fifo_to_s02_couplers_AWBURST;
  wire [3:0]s02_data_fifo_to_s02_couplers_AWCACHE;
  wire [7:0]s02_data_fifo_to_s02_couplers_AWLEN;
  wire [0:0]s02_data_fifo_to_s02_couplers_AWLOCK;
  wire [2:0]s02_data_fifo_to_s02_couplers_AWPROT;
  wire [3:0]s02_data_fifo_to_s02_couplers_AWQOS;
  wire s02_data_fifo_to_s02_couplers_AWREADY;
  wire [2:0]s02_data_fifo_to_s02_couplers_AWSIZE;
  wire s02_data_fifo_to_s02_couplers_AWVALID;
  wire s02_data_fifo_to_s02_couplers_BREADY;
  wire [1:0]s02_data_fifo_to_s02_couplers_BRESP;
  wire s02_data_fifo_to_s02_couplers_BVALID;
  wire [255:0]s02_data_fifo_to_s02_couplers_RDATA;
  wire s02_data_fifo_to_s02_couplers_RLAST;
  wire s02_data_fifo_to_s02_couplers_RREADY;
  wire [1:0]s02_data_fifo_to_s02_couplers_RRESP;
  wire s02_data_fifo_to_s02_couplers_RVALID;
  wire [255:0]s02_data_fifo_to_s02_couplers_WDATA;
  wire s02_data_fifo_to_s02_couplers_WLAST;
  wire s02_data_fifo_to_s02_couplers_WREADY;
  wire [31:0]s02_data_fifo_to_s02_couplers_WSTRB;
  wire s02_data_fifo_to_s02_couplers_WVALID;

  assign M_ACLK_1 = M_ACLK;
  assign M_ARESETN_1 = M_ARESETN;
  assign M_AXI_araddr[39:0] = s02_data_fifo_to_s02_couplers_ARADDR;
  assign M_AXI_arburst[1:0] = s02_data_fifo_to_s02_couplers_ARBURST;
  assign M_AXI_arcache[3:0] = s02_data_fifo_to_s02_couplers_ARCACHE;
  assign M_AXI_arlen[7:0] = s02_data_fifo_to_s02_couplers_ARLEN;
  assign M_AXI_arlock[0] = s02_data_fifo_to_s02_couplers_ARLOCK;
  assign M_AXI_arprot[2:0] = s02_data_fifo_to_s02_couplers_ARPROT;
  assign M_AXI_arqos[3:0] = s02_data_fifo_to_s02_couplers_ARQOS;
  assign M_AXI_arsize[2:0] = s02_data_fifo_to_s02_couplers_ARSIZE;
  assign M_AXI_arvalid = s02_data_fifo_to_s02_couplers_ARVALID;
  assign M_AXI_awaddr[39:0] = s02_data_fifo_to_s02_couplers_AWADDR;
  assign M_AXI_awburst[1:0] = s02_data_fifo_to_s02_couplers_AWBURST;
  assign M_AXI_awcache[3:0] = s02_data_fifo_to_s02_couplers_AWCACHE;
  assign M_AXI_awlen[7:0] = s02_data_fifo_to_s02_couplers_AWLEN;
  assign M_AXI_awlock[0] = s02_data_fifo_to_s02_couplers_AWLOCK;
  assign M_AXI_awprot[2:0] = s02_data_fifo_to_s02_couplers_AWPROT;
  assign M_AXI_awqos[3:0] = s02_data_fifo_to_s02_couplers_AWQOS;
  assign M_AXI_awsize[2:0] = s02_data_fifo_to_s02_couplers_AWSIZE;
  assign M_AXI_awvalid = s02_data_fifo_to_s02_couplers_AWVALID;
  assign M_AXI_bready = s02_data_fifo_to_s02_couplers_BREADY;
  assign M_AXI_rready = s02_data_fifo_to_s02_couplers_RREADY;
  assign M_AXI_wdata[255:0] = s02_data_fifo_to_s02_couplers_WDATA;
  assign M_AXI_wlast = s02_data_fifo_to_s02_couplers_WLAST;
  assign M_AXI_wstrb[31:0] = s02_data_fifo_to_s02_couplers_WSTRB;
  assign M_AXI_wvalid = s02_data_fifo_to_s02_couplers_WVALID;
  assign S_ACLK_1 = S_ACLK;
  assign S_ARESETN_1 = S_ARESETN;
  assign S_AXI_arready = s02_couplers_to_auto_cc_ARREADY;
  assign S_AXI_awready = s02_couplers_to_auto_cc_AWREADY;
  assign S_AXI_bresp[1:0] = s02_couplers_to_auto_cc_BRESP;
  assign S_AXI_bvalid = s02_couplers_to_auto_cc_BVALID;
  assign S_AXI_rdata[255:0] = s02_couplers_to_auto_cc_RDATA;
  assign S_AXI_rlast = s02_couplers_to_auto_cc_RLAST;
  assign S_AXI_rresp[1:0] = s02_couplers_to_auto_cc_RRESP;
  assign S_AXI_rvalid = s02_couplers_to_auto_cc_RVALID;
  assign S_AXI_wready = s02_couplers_to_auto_cc_WREADY;
  assign s02_couplers_to_auto_cc_ARADDR = S_AXI_araddr[39:0];
  assign s02_couplers_to_auto_cc_ARBURST = S_AXI_arburst[1:0];
  assign s02_couplers_to_auto_cc_ARCACHE = S_AXI_arcache[3:0];
  assign s02_couplers_to_auto_cc_ARLEN = S_AXI_arlen[7:0];
  assign s02_couplers_to_auto_cc_ARLOCK = S_AXI_arlock[0];
  assign s02_couplers_to_auto_cc_ARPROT = S_AXI_arprot[2:0];
  assign s02_couplers_to_auto_cc_ARQOS = S_AXI_arqos[3:0];
  assign s02_couplers_to_auto_cc_ARREGION = S_AXI_arregion[3:0];
  assign s02_couplers_to_auto_cc_ARSIZE = S_AXI_arsize[2:0];
  assign s02_couplers_to_auto_cc_ARVALID = S_AXI_arvalid;
  assign s02_couplers_to_auto_cc_AWADDR = S_AXI_awaddr[39:0];
  assign s02_couplers_to_auto_cc_AWBURST = S_AXI_awburst[1:0];
  assign s02_couplers_to_auto_cc_AWCACHE = S_AXI_awcache[3:0];
  assign s02_couplers_to_auto_cc_AWLEN = S_AXI_awlen[7:0];
  assign s02_couplers_to_auto_cc_AWLOCK = S_AXI_awlock[0];
  assign s02_couplers_to_auto_cc_AWPROT = S_AXI_awprot[2:0];
  assign s02_couplers_to_auto_cc_AWQOS = S_AXI_awqos[3:0];
  assign s02_couplers_to_auto_cc_AWREGION = S_AXI_awregion[3:0];
  assign s02_couplers_to_auto_cc_AWSIZE = S_AXI_awsize[2:0];
  assign s02_couplers_to_auto_cc_AWVALID = S_AXI_awvalid;
  assign s02_couplers_to_auto_cc_BREADY = S_AXI_bready;
  assign s02_couplers_to_auto_cc_RREADY = S_AXI_rready;
  assign s02_couplers_to_auto_cc_WDATA = S_AXI_wdata[255:0];
  assign s02_couplers_to_auto_cc_WLAST = S_AXI_wlast;
  assign s02_couplers_to_auto_cc_WSTRB = S_AXI_wstrb[31:0];
  assign s02_couplers_to_auto_cc_WVALID = S_AXI_wvalid;
  assign s02_data_fifo_to_s02_couplers_ARREADY = M_AXI_arready;
  assign s02_data_fifo_to_s02_couplers_AWREADY = M_AXI_awready;
  assign s02_data_fifo_to_s02_couplers_BRESP = M_AXI_bresp[1:0];
  assign s02_data_fifo_to_s02_couplers_BVALID = M_AXI_bvalid;
  assign s02_data_fifo_to_s02_couplers_RDATA = M_AXI_rdata[255:0];
  assign s02_data_fifo_to_s02_couplers_RLAST = M_AXI_rlast;
  assign s02_data_fifo_to_s02_couplers_RRESP = M_AXI_rresp[1:0];
  assign s02_data_fifo_to_s02_couplers_RVALID = M_AXI_rvalid;
  assign s02_data_fifo_to_s02_couplers_WREADY = M_AXI_wready;
  dpd_jesd_auto_cc_1 auto_cc
       (.m_axi_aclk(M_ACLK_1),
        .m_axi_araddr(auto_cc_to_s02_data_fifo_ARADDR),
        .m_axi_arburst(auto_cc_to_s02_data_fifo_ARBURST),
        .m_axi_arcache(auto_cc_to_s02_data_fifo_ARCACHE),
        .m_axi_aresetn(M_ARESETN_1),
        .m_axi_arlen(auto_cc_to_s02_data_fifo_ARLEN),
        .m_axi_arlock(auto_cc_to_s02_data_fifo_ARLOCK),
        .m_axi_arprot(auto_cc_to_s02_data_fifo_ARPROT),
        .m_axi_arqos(auto_cc_to_s02_data_fifo_ARQOS),
        .m_axi_arready(auto_cc_to_s02_data_fifo_ARREADY),
        .m_axi_arregion(auto_cc_to_s02_data_fifo_ARREGION),
        .m_axi_arsize(auto_cc_to_s02_data_fifo_ARSIZE),
        .m_axi_arvalid(auto_cc_to_s02_data_fifo_ARVALID),
        .m_axi_awaddr(auto_cc_to_s02_data_fifo_AWADDR),
        .m_axi_awburst(auto_cc_to_s02_data_fifo_AWBURST),
        .m_axi_awcache(auto_cc_to_s02_data_fifo_AWCACHE),
        .m_axi_awlen(auto_cc_to_s02_data_fifo_AWLEN),
        .m_axi_awlock(auto_cc_to_s02_data_fifo_AWLOCK),
        .m_axi_awprot(auto_cc_to_s02_data_fifo_AWPROT),
        .m_axi_awqos(auto_cc_to_s02_data_fifo_AWQOS),
        .m_axi_awready(auto_cc_to_s02_data_fifo_AWREADY),
        .m_axi_awregion(auto_cc_to_s02_data_fifo_AWREGION),
        .m_axi_awsize(auto_cc_to_s02_data_fifo_AWSIZE),
        .m_axi_awvalid(auto_cc_to_s02_data_fifo_AWVALID),
        .m_axi_bready(auto_cc_to_s02_data_fifo_BREADY),
        .m_axi_bresp(auto_cc_to_s02_data_fifo_BRESP),
        .m_axi_bvalid(auto_cc_to_s02_data_fifo_BVALID),
        .m_axi_rdata(auto_cc_to_s02_data_fifo_RDATA),
        .m_axi_rlast(auto_cc_to_s02_data_fifo_RLAST),
        .m_axi_rready(auto_cc_to_s02_data_fifo_RREADY),
        .m_axi_rresp(auto_cc_to_s02_data_fifo_RRESP),
        .m_axi_rvalid(auto_cc_to_s02_data_fifo_RVALID),
        .m_axi_wdata(auto_cc_to_s02_data_fifo_WDATA),
        .m_axi_wlast(auto_cc_to_s02_data_fifo_WLAST),
        .m_axi_wready(auto_cc_to_s02_data_fifo_WREADY),
        .m_axi_wstrb(auto_cc_to_s02_data_fifo_WSTRB),
        .m_axi_wvalid(auto_cc_to_s02_data_fifo_WVALID),
        .s_axi_aclk(S_ACLK_1),
        .s_axi_araddr(s02_couplers_to_auto_cc_ARADDR),
        .s_axi_arburst(s02_couplers_to_auto_cc_ARBURST),
        .s_axi_arcache(s02_couplers_to_auto_cc_ARCACHE),
        .s_axi_aresetn(S_ARESETN_1),
        .s_axi_arlen(s02_couplers_to_auto_cc_ARLEN),
        .s_axi_arlock(s02_couplers_to_auto_cc_ARLOCK),
        .s_axi_arprot(s02_couplers_to_auto_cc_ARPROT),
        .s_axi_arqos(s02_couplers_to_auto_cc_ARQOS),
        .s_axi_arready(s02_couplers_to_auto_cc_ARREADY),
        .s_axi_arregion(s02_couplers_to_auto_cc_ARREGION),
        .s_axi_arsize(s02_couplers_to_auto_cc_ARSIZE),
        .s_axi_arvalid(s02_couplers_to_auto_cc_ARVALID),
        .s_axi_awaddr(s02_couplers_to_auto_cc_AWADDR),
        .s_axi_awburst(s02_couplers_to_auto_cc_AWBURST),
        .s_axi_awcache(s02_couplers_to_auto_cc_AWCACHE),
        .s_axi_awlen(s02_couplers_to_auto_cc_AWLEN),
        .s_axi_awlock(s02_couplers_to_auto_cc_AWLOCK),
        .s_axi_awprot(s02_couplers_to_auto_cc_AWPROT),
        .s_axi_awqos(s02_couplers_to_auto_cc_AWQOS),
        .s_axi_awready(s02_couplers_to_auto_cc_AWREADY),
        .s_axi_awregion(s02_couplers_to_auto_cc_AWREGION),
        .s_axi_awsize(s02_couplers_to_auto_cc_AWSIZE),
        .s_axi_awvalid(s02_couplers_to_auto_cc_AWVALID),
        .s_axi_bready(s02_couplers_to_auto_cc_BREADY),
        .s_axi_bresp(s02_couplers_to_auto_cc_BRESP),
        .s_axi_bvalid(s02_couplers_to_auto_cc_BVALID),
        .s_axi_rdata(s02_couplers_to_auto_cc_RDATA),
        .s_axi_rlast(s02_couplers_to_auto_cc_RLAST),
        .s_axi_rready(s02_couplers_to_auto_cc_RREADY),
        .s_axi_rresp(s02_couplers_to_auto_cc_RRESP),
        .s_axi_rvalid(s02_couplers_to_auto_cc_RVALID),
        .s_axi_wdata(s02_couplers_to_auto_cc_WDATA),
        .s_axi_wlast(s02_couplers_to_auto_cc_WLAST),
        .s_axi_wready(s02_couplers_to_auto_cc_WREADY),
        .s_axi_wstrb(s02_couplers_to_auto_cc_WSTRB),
        .s_axi_wvalid(s02_couplers_to_auto_cc_WVALID));
  dpd_jesd_s02_data_fifo_0 s02_data_fifo
       (.aclk(M_ACLK_1),
        .aresetn(M_ARESETN_1),
        .m_axi_araddr(s02_data_fifo_to_s02_couplers_ARADDR),
        .m_axi_arburst(s02_data_fifo_to_s02_couplers_ARBURST),
        .m_axi_arcache(s02_data_fifo_to_s02_couplers_ARCACHE),
        .m_axi_arlen(s02_data_fifo_to_s02_couplers_ARLEN),
        .m_axi_arlock(s02_data_fifo_to_s02_couplers_ARLOCK),
        .m_axi_arprot(s02_data_fifo_to_s02_couplers_ARPROT),
        .m_axi_arqos(s02_data_fifo_to_s02_couplers_ARQOS),
        .m_axi_arready(s02_data_fifo_to_s02_couplers_ARREADY),
        .m_axi_arsize(s02_data_fifo_to_s02_couplers_ARSIZE),
        .m_axi_arvalid(s02_data_fifo_to_s02_couplers_ARVALID),
        .m_axi_awaddr(s02_data_fifo_to_s02_couplers_AWADDR),
        .m_axi_awburst(s02_data_fifo_to_s02_couplers_AWBURST),
        .m_axi_awcache(s02_data_fifo_to_s02_couplers_AWCACHE),
        .m_axi_awlen(s02_data_fifo_to_s02_couplers_AWLEN),
        .m_axi_awlock(s02_data_fifo_to_s02_couplers_AWLOCK),
        .m_axi_awprot(s02_data_fifo_to_s02_couplers_AWPROT),
        .m_axi_awqos(s02_data_fifo_to_s02_couplers_AWQOS),
        .m_axi_awready(s02_data_fifo_to_s02_couplers_AWREADY),
        .m_axi_awsize(s02_data_fifo_to_s02_couplers_AWSIZE),
        .m_axi_awvalid(s02_data_fifo_to_s02_couplers_AWVALID),
        .m_axi_bready(s02_data_fifo_to_s02_couplers_BREADY),
        .m_axi_bresp(s02_data_fifo_to_s02_couplers_BRESP),
        .m_axi_bvalid(s02_data_fifo_to_s02_couplers_BVALID),
        .m_axi_rdata(s02_data_fifo_to_s02_couplers_RDATA),
        .m_axi_rlast(s02_data_fifo_to_s02_couplers_RLAST),
        .m_axi_rready(s02_data_fifo_to_s02_couplers_RREADY),
        .m_axi_rresp(s02_data_fifo_to_s02_couplers_RRESP),
        .m_axi_rvalid(s02_data_fifo_to_s02_couplers_RVALID),
        .m_axi_wdata(s02_data_fifo_to_s02_couplers_WDATA),
        .m_axi_wlast(s02_data_fifo_to_s02_couplers_WLAST),
        .m_axi_wready(s02_data_fifo_to_s02_couplers_WREADY),
        .m_axi_wstrb(s02_data_fifo_to_s02_couplers_WSTRB),
        .m_axi_wvalid(s02_data_fifo_to_s02_couplers_WVALID),
        .s_axi_araddr(auto_cc_to_s02_data_fifo_ARADDR),
        .s_axi_arburst(auto_cc_to_s02_data_fifo_ARBURST),
        .s_axi_arcache(auto_cc_to_s02_data_fifo_ARCACHE),
        .s_axi_arlen(auto_cc_to_s02_data_fifo_ARLEN),
        .s_axi_arlock(auto_cc_to_s02_data_fifo_ARLOCK),
        .s_axi_arprot(auto_cc_to_s02_data_fifo_ARPROT),
        .s_axi_arqos(auto_cc_to_s02_data_fifo_ARQOS),
        .s_axi_arready(auto_cc_to_s02_data_fifo_ARREADY),
        .s_axi_arregion(auto_cc_to_s02_data_fifo_ARREGION),
        .s_axi_arsize(auto_cc_to_s02_data_fifo_ARSIZE),
        .s_axi_arvalid(auto_cc_to_s02_data_fifo_ARVALID),
        .s_axi_awaddr(auto_cc_to_s02_data_fifo_AWADDR),
        .s_axi_awburst(auto_cc_to_s02_data_fifo_AWBURST),
        .s_axi_awcache(auto_cc_to_s02_data_fifo_AWCACHE),
        .s_axi_awlen(auto_cc_to_s02_data_fifo_AWLEN),
        .s_axi_awlock(auto_cc_to_s02_data_fifo_AWLOCK),
        .s_axi_awprot(auto_cc_to_s02_data_fifo_AWPROT),
        .s_axi_awqos(auto_cc_to_s02_data_fifo_AWQOS),
        .s_axi_awready(auto_cc_to_s02_data_fifo_AWREADY),
        .s_axi_awregion(auto_cc_to_s02_data_fifo_AWREGION),
        .s_axi_awsize(auto_cc_to_s02_data_fifo_AWSIZE),
        .s_axi_awvalid(auto_cc_to_s02_data_fifo_AWVALID),
        .s_axi_bready(auto_cc_to_s02_data_fifo_BREADY),
        .s_axi_bresp(auto_cc_to_s02_data_fifo_BRESP),
        .s_axi_bvalid(auto_cc_to_s02_data_fifo_BVALID),
        .s_axi_rdata(auto_cc_to_s02_data_fifo_RDATA),
        .s_axi_rlast(auto_cc_to_s02_data_fifo_RLAST),
        .s_axi_rready(auto_cc_to_s02_data_fifo_RREADY),
        .s_axi_rresp(auto_cc_to_s02_data_fifo_RRESP),
        .s_axi_rvalid(auto_cc_to_s02_data_fifo_RVALID),
        .s_axi_wdata(auto_cc_to_s02_data_fifo_WDATA),
        .s_axi_wlast(auto_cc_to_s02_data_fifo_WLAST),
        .s_axi_wready(auto_cc_to_s02_data_fifo_WREADY),
        .s_axi_wstrb(auto_cc_to_s02_data_fifo_WSTRB),
        .s_axi_wvalid(auto_cc_to_s02_data_fifo_WVALID));
endmodule

module s03_couplers_imp_1GQS493
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arburst,
    M_AXI_arcache,
    M_AXI_arlen,
    M_AXI_arlock,
    M_AXI_arprot,
    M_AXI_arqos,
    M_AXI_arready,
    M_AXI_arsize,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awburst,
    M_AXI_awcache,
    M_AXI_awlen,
    M_AXI_awlock,
    M_AXI_awprot,
    M_AXI_awqos,
    M_AXI_awready,
    M_AXI_awsize,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rlast,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wlast,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arburst,
    S_AXI_arcache,
    S_AXI_arlen,
    S_AXI_arlock,
    S_AXI_arprot,
    S_AXI_arqos,
    S_AXI_arready,
    S_AXI_arregion,
    S_AXI_arsize,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awburst,
    S_AXI_awcache,
    S_AXI_awlen,
    S_AXI_awlock,
    S_AXI_awprot,
    S_AXI_awqos,
    S_AXI_awready,
    S_AXI_awregion,
    S_AXI_awsize,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rlast,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wlast,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [63:0]M_AXI_araddr;
  output [1:0]M_AXI_arburst;
  output [3:0]M_AXI_arcache;
  output [7:0]M_AXI_arlen;
  output [0:0]M_AXI_arlock;
  output [2:0]M_AXI_arprot;
  output [3:0]M_AXI_arqos;
  input M_AXI_arready;
  output [2:0]M_AXI_arsize;
  output M_AXI_arvalid;
  output [63:0]M_AXI_awaddr;
  output [1:0]M_AXI_awburst;
  output [3:0]M_AXI_awcache;
  output [7:0]M_AXI_awlen;
  output [0:0]M_AXI_awlock;
  output [2:0]M_AXI_awprot;
  output [3:0]M_AXI_awqos;
  input M_AXI_awready;
  output [2:0]M_AXI_awsize;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [255:0]M_AXI_rdata;
  input M_AXI_rlast;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [255:0]M_AXI_wdata;
  output M_AXI_wlast;
  input M_AXI_wready;
  output [31:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [63:0]S_AXI_araddr;
  input [1:0]S_AXI_arburst;
  input [3:0]S_AXI_arcache;
  input [7:0]S_AXI_arlen;
  input [0:0]S_AXI_arlock;
  input [2:0]S_AXI_arprot;
  input [3:0]S_AXI_arqos;
  output S_AXI_arready;
  input [3:0]S_AXI_arregion;
  input [2:0]S_AXI_arsize;
  input S_AXI_arvalid;
  input [63:0]S_AXI_awaddr;
  input [1:0]S_AXI_awburst;
  input [3:0]S_AXI_awcache;
  input [7:0]S_AXI_awlen;
  input [0:0]S_AXI_awlock;
  input [2:0]S_AXI_awprot;
  input [3:0]S_AXI_awqos;
  output S_AXI_awready;
  input [3:0]S_AXI_awregion;
  input [2:0]S_AXI_awsize;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [255:0]S_AXI_rdata;
  output S_AXI_rlast;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [255:0]S_AXI_wdata;
  input S_AXI_wlast;
  output S_AXI_wready;
  input [31:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire M_ACLK_1;
  wire M_ARESETN_1;
  wire [63:0]s03_couplers_to_s03_data_fifo_ARADDR;
  wire [1:0]s03_couplers_to_s03_data_fifo_ARBURST;
  wire [3:0]s03_couplers_to_s03_data_fifo_ARCACHE;
  wire [7:0]s03_couplers_to_s03_data_fifo_ARLEN;
  wire [0:0]s03_couplers_to_s03_data_fifo_ARLOCK;
  wire [2:0]s03_couplers_to_s03_data_fifo_ARPROT;
  wire [3:0]s03_couplers_to_s03_data_fifo_ARQOS;
  wire s03_couplers_to_s03_data_fifo_ARREADY;
  wire [3:0]s03_couplers_to_s03_data_fifo_ARREGION;
  wire [2:0]s03_couplers_to_s03_data_fifo_ARSIZE;
  wire s03_couplers_to_s03_data_fifo_ARVALID;
  wire [63:0]s03_couplers_to_s03_data_fifo_AWADDR;
  wire [1:0]s03_couplers_to_s03_data_fifo_AWBURST;
  wire [3:0]s03_couplers_to_s03_data_fifo_AWCACHE;
  wire [7:0]s03_couplers_to_s03_data_fifo_AWLEN;
  wire [0:0]s03_couplers_to_s03_data_fifo_AWLOCK;
  wire [2:0]s03_couplers_to_s03_data_fifo_AWPROT;
  wire [3:0]s03_couplers_to_s03_data_fifo_AWQOS;
  wire s03_couplers_to_s03_data_fifo_AWREADY;
  wire [3:0]s03_couplers_to_s03_data_fifo_AWREGION;
  wire [2:0]s03_couplers_to_s03_data_fifo_AWSIZE;
  wire s03_couplers_to_s03_data_fifo_AWVALID;
  wire s03_couplers_to_s03_data_fifo_BREADY;
  wire [1:0]s03_couplers_to_s03_data_fifo_BRESP;
  wire s03_couplers_to_s03_data_fifo_BVALID;
  wire [255:0]s03_couplers_to_s03_data_fifo_RDATA;
  wire s03_couplers_to_s03_data_fifo_RLAST;
  wire s03_couplers_to_s03_data_fifo_RREADY;
  wire [1:0]s03_couplers_to_s03_data_fifo_RRESP;
  wire s03_couplers_to_s03_data_fifo_RVALID;
  wire [255:0]s03_couplers_to_s03_data_fifo_WDATA;
  wire s03_couplers_to_s03_data_fifo_WLAST;
  wire s03_couplers_to_s03_data_fifo_WREADY;
  wire [31:0]s03_couplers_to_s03_data_fifo_WSTRB;
  wire s03_couplers_to_s03_data_fifo_WVALID;
  wire [63:0]s03_data_fifo_to_s03_couplers_ARADDR;
  wire [1:0]s03_data_fifo_to_s03_couplers_ARBURST;
  wire [3:0]s03_data_fifo_to_s03_couplers_ARCACHE;
  wire [7:0]s03_data_fifo_to_s03_couplers_ARLEN;
  wire [0:0]s03_data_fifo_to_s03_couplers_ARLOCK;
  wire [2:0]s03_data_fifo_to_s03_couplers_ARPROT;
  wire [3:0]s03_data_fifo_to_s03_couplers_ARQOS;
  wire s03_data_fifo_to_s03_couplers_ARREADY;
  wire [2:0]s03_data_fifo_to_s03_couplers_ARSIZE;
  wire s03_data_fifo_to_s03_couplers_ARVALID;
  wire [63:0]s03_data_fifo_to_s03_couplers_AWADDR;
  wire [1:0]s03_data_fifo_to_s03_couplers_AWBURST;
  wire [3:0]s03_data_fifo_to_s03_couplers_AWCACHE;
  wire [7:0]s03_data_fifo_to_s03_couplers_AWLEN;
  wire [0:0]s03_data_fifo_to_s03_couplers_AWLOCK;
  wire [2:0]s03_data_fifo_to_s03_couplers_AWPROT;
  wire [3:0]s03_data_fifo_to_s03_couplers_AWQOS;
  wire s03_data_fifo_to_s03_couplers_AWREADY;
  wire [2:0]s03_data_fifo_to_s03_couplers_AWSIZE;
  wire s03_data_fifo_to_s03_couplers_AWVALID;
  wire s03_data_fifo_to_s03_couplers_BREADY;
  wire [1:0]s03_data_fifo_to_s03_couplers_BRESP;
  wire s03_data_fifo_to_s03_couplers_BVALID;
  wire [255:0]s03_data_fifo_to_s03_couplers_RDATA;
  wire s03_data_fifo_to_s03_couplers_RLAST;
  wire s03_data_fifo_to_s03_couplers_RREADY;
  wire [1:0]s03_data_fifo_to_s03_couplers_RRESP;
  wire s03_data_fifo_to_s03_couplers_RVALID;
  wire [255:0]s03_data_fifo_to_s03_couplers_WDATA;
  wire s03_data_fifo_to_s03_couplers_WLAST;
  wire s03_data_fifo_to_s03_couplers_WREADY;
  wire [31:0]s03_data_fifo_to_s03_couplers_WSTRB;
  wire s03_data_fifo_to_s03_couplers_WVALID;

  assign M_ACLK_1 = M_ACLK;
  assign M_ARESETN_1 = M_ARESETN;
  assign M_AXI_araddr[63:0] = s03_data_fifo_to_s03_couplers_ARADDR;
  assign M_AXI_arburst[1:0] = s03_data_fifo_to_s03_couplers_ARBURST;
  assign M_AXI_arcache[3:0] = s03_data_fifo_to_s03_couplers_ARCACHE;
  assign M_AXI_arlen[7:0] = s03_data_fifo_to_s03_couplers_ARLEN;
  assign M_AXI_arlock[0] = s03_data_fifo_to_s03_couplers_ARLOCK;
  assign M_AXI_arprot[2:0] = s03_data_fifo_to_s03_couplers_ARPROT;
  assign M_AXI_arqos[3:0] = s03_data_fifo_to_s03_couplers_ARQOS;
  assign M_AXI_arsize[2:0] = s03_data_fifo_to_s03_couplers_ARSIZE;
  assign M_AXI_arvalid = s03_data_fifo_to_s03_couplers_ARVALID;
  assign M_AXI_awaddr[63:0] = s03_data_fifo_to_s03_couplers_AWADDR;
  assign M_AXI_awburst[1:0] = s03_data_fifo_to_s03_couplers_AWBURST;
  assign M_AXI_awcache[3:0] = s03_data_fifo_to_s03_couplers_AWCACHE;
  assign M_AXI_awlen[7:0] = s03_data_fifo_to_s03_couplers_AWLEN;
  assign M_AXI_awlock[0] = s03_data_fifo_to_s03_couplers_AWLOCK;
  assign M_AXI_awprot[2:0] = s03_data_fifo_to_s03_couplers_AWPROT;
  assign M_AXI_awqos[3:0] = s03_data_fifo_to_s03_couplers_AWQOS;
  assign M_AXI_awsize[2:0] = s03_data_fifo_to_s03_couplers_AWSIZE;
  assign M_AXI_awvalid = s03_data_fifo_to_s03_couplers_AWVALID;
  assign M_AXI_bready = s03_data_fifo_to_s03_couplers_BREADY;
  assign M_AXI_rready = s03_data_fifo_to_s03_couplers_RREADY;
  assign M_AXI_wdata[255:0] = s03_data_fifo_to_s03_couplers_WDATA;
  assign M_AXI_wlast = s03_data_fifo_to_s03_couplers_WLAST;
  assign M_AXI_wstrb[31:0] = s03_data_fifo_to_s03_couplers_WSTRB;
  assign M_AXI_wvalid = s03_data_fifo_to_s03_couplers_WVALID;
  assign S_AXI_arready = s03_couplers_to_s03_data_fifo_ARREADY;
  assign S_AXI_awready = s03_couplers_to_s03_data_fifo_AWREADY;
  assign S_AXI_bresp[1:0] = s03_couplers_to_s03_data_fifo_BRESP;
  assign S_AXI_bvalid = s03_couplers_to_s03_data_fifo_BVALID;
  assign S_AXI_rdata[255:0] = s03_couplers_to_s03_data_fifo_RDATA;
  assign S_AXI_rlast = s03_couplers_to_s03_data_fifo_RLAST;
  assign S_AXI_rresp[1:0] = s03_couplers_to_s03_data_fifo_RRESP;
  assign S_AXI_rvalid = s03_couplers_to_s03_data_fifo_RVALID;
  assign S_AXI_wready = s03_couplers_to_s03_data_fifo_WREADY;
  assign s03_couplers_to_s03_data_fifo_ARADDR = S_AXI_araddr[63:0];
  assign s03_couplers_to_s03_data_fifo_ARBURST = S_AXI_arburst[1:0];
  assign s03_couplers_to_s03_data_fifo_ARCACHE = S_AXI_arcache[3:0];
  assign s03_couplers_to_s03_data_fifo_ARLEN = S_AXI_arlen[7:0];
  assign s03_couplers_to_s03_data_fifo_ARLOCK = S_AXI_arlock[0];
  assign s03_couplers_to_s03_data_fifo_ARPROT = S_AXI_arprot[2:0];
  assign s03_couplers_to_s03_data_fifo_ARQOS = S_AXI_arqos[3:0];
  assign s03_couplers_to_s03_data_fifo_ARREGION = S_AXI_arregion[3:0];
  assign s03_couplers_to_s03_data_fifo_ARSIZE = S_AXI_arsize[2:0];
  assign s03_couplers_to_s03_data_fifo_ARVALID = S_AXI_arvalid;
  assign s03_couplers_to_s03_data_fifo_AWADDR = S_AXI_awaddr[63:0];
  assign s03_couplers_to_s03_data_fifo_AWBURST = S_AXI_awburst[1:0];
  assign s03_couplers_to_s03_data_fifo_AWCACHE = S_AXI_awcache[3:0];
  assign s03_couplers_to_s03_data_fifo_AWLEN = S_AXI_awlen[7:0];
  assign s03_couplers_to_s03_data_fifo_AWLOCK = S_AXI_awlock[0];
  assign s03_couplers_to_s03_data_fifo_AWPROT = S_AXI_awprot[2:0];
  assign s03_couplers_to_s03_data_fifo_AWQOS = S_AXI_awqos[3:0];
  assign s03_couplers_to_s03_data_fifo_AWREGION = S_AXI_awregion[3:0];
  assign s03_couplers_to_s03_data_fifo_AWSIZE = S_AXI_awsize[2:0];
  assign s03_couplers_to_s03_data_fifo_AWVALID = S_AXI_awvalid;
  assign s03_couplers_to_s03_data_fifo_BREADY = S_AXI_bready;
  assign s03_couplers_to_s03_data_fifo_RREADY = S_AXI_rready;
  assign s03_couplers_to_s03_data_fifo_WDATA = S_AXI_wdata[255:0];
  assign s03_couplers_to_s03_data_fifo_WLAST = S_AXI_wlast;
  assign s03_couplers_to_s03_data_fifo_WSTRB = S_AXI_wstrb[31:0];
  assign s03_couplers_to_s03_data_fifo_WVALID = S_AXI_wvalid;
  assign s03_data_fifo_to_s03_couplers_ARREADY = M_AXI_arready;
  assign s03_data_fifo_to_s03_couplers_AWREADY = M_AXI_awready;
  assign s03_data_fifo_to_s03_couplers_BRESP = M_AXI_bresp[1:0];
  assign s03_data_fifo_to_s03_couplers_BVALID = M_AXI_bvalid;
  assign s03_data_fifo_to_s03_couplers_RDATA = M_AXI_rdata[255:0];
  assign s03_data_fifo_to_s03_couplers_RLAST = M_AXI_rlast;
  assign s03_data_fifo_to_s03_couplers_RRESP = M_AXI_rresp[1:0];
  assign s03_data_fifo_to_s03_couplers_RVALID = M_AXI_rvalid;
  assign s03_data_fifo_to_s03_couplers_WREADY = M_AXI_wready;
  dpd_jesd_s03_data_fifo_0 s03_data_fifo
       (.aclk(M_ACLK_1),
        .aresetn(M_ARESETN_1),
        .m_axi_araddr(s03_data_fifo_to_s03_couplers_ARADDR),
        .m_axi_arburst(s03_data_fifo_to_s03_couplers_ARBURST),
        .m_axi_arcache(s03_data_fifo_to_s03_couplers_ARCACHE),
        .m_axi_arlen(s03_data_fifo_to_s03_couplers_ARLEN),
        .m_axi_arlock(s03_data_fifo_to_s03_couplers_ARLOCK),
        .m_axi_arprot(s03_data_fifo_to_s03_couplers_ARPROT),
        .m_axi_arqos(s03_data_fifo_to_s03_couplers_ARQOS),
        .m_axi_arready(s03_data_fifo_to_s03_couplers_ARREADY),
        .m_axi_arsize(s03_data_fifo_to_s03_couplers_ARSIZE),
        .m_axi_arvalid(s03_data_fifo_to_s03_couplers_ARVALID),
        .m_axi_awaddr(s03_data_fifo_to_s03_couplers_AWADDR),
        .m_axi_awburst(s03_data_fifo_to_s03_couplers_AWBURST),
        .m_axi_awcache(s03_data_fifo_to_s03_couplers_AWCACHE),
        .m_axi_awlen(s03_data_fifo_to_s03_couplers_AWLEN),
        .m_axi_awlock(s03_data_fifo_to_s03_couplers_AWLOCK),
        .m_axi_awprot(s03_data_fifo_to_s03_couplers_AWPROT),
        .m_axi_awqos(s03_data_fifo_to_s03_couplers_AWQOS),
        .m_axi_awready(s03_data_fifo_to_s03_couplers_AWREADY),
        .m_axi_awsize(s03_data_fifo_to_s03_couplers_AWSIZE),
        .m_axi_awvalid(s03_data_fifo_to_s03_couplers_AWVALID),
        .m_axi_bready(s03_data_fifo_to_s03_couplers_BREADY),
        .m_axi_bresp(s03_data_fifo_to_s03_couplers_BRESP),
        .m_axi_bvalid(s03_data_fifo_to_s03_couplers_BVALID),
        .m_axi_rdata(s03_data_fifo_to_s03_couplers_RDATA),
        .m_axi_rlast(s03_data_fifo_to_s03_couplers_RLAST),
        .m_axi_rready(s03_data_fifo_to_s03_couplers_RREADY),
        .m_axi_rresp(s03_data_fifo_to_s03_couplers_RRESP),
        .m_axi_rvalid(s03_data_fifo_to_s03_couplers_RVALID),
        .m_axi_wdata(s03_data_fifo_to_s03_couplers_WDATA),
        .m_axi_wlast(s03_data_fifo_to_s03_couplers_WLAST),
        .m_axi_wready(s03_data_fifo_to_s03_couplers_WREADY),
        .m_axi_wstrb(s03_data_fifo_to_s03_couplers_WSTRB),
        .m_axi_wvalid(s03_data_fifo_to_s03_couplers_WVALID),
        .s_axi_araddr(s03_couplers_to_s03_data_fifo_ARADDR),
        .s_axi_arburst(s03_couplers_to_s03_data_fifo_ARBURST),
        .s_axi_arcache(s03_couplers_to_s03_data_fifo_ARCACHE),
        .s_axi_arlen(s03_couplers_to_s03_data_fifo_ARLEN),
        .s_axi_arlock(s03_couplers_to_s03_data_fifo_ARLOCK),
        .s_axi_arprot(s03_couplers_to_s03_data_fifo_ARPROT),
        .s_axi_arqos(s03_couplers_to_s03_data_fifo_ARQOS),
        .s_axi_arready(s03_couplers_to_s03_data_fifo_ARREADY),
        .s_axi_arregion(s03_couplers_to_s03_data_fifo_ARREGION),
        .s_axi_arsize(s03_couplers_to_s03_data_fifo_ARSIZE),
        .s_axi_arvalid(s03_couplers_to_s03_data_fifo_ARVALID),
        .s_axi_awaddr(s03_couplers_to_s03_data_fifo_AWADDR),
        .s_axi_awburst(s03_couplers_to_s03_data_fifo_AWBURST),
        .s_axi_awcache(s03_couplers_to_s03_data_fifo_AWCACHE),
        .s_axi_awlen(s03_couplers_to_s03_data_fifo_AWLEN),
        .s_axi_awlock(s03_couplers_to_s03_data_fifo_AWLOCK),
        .s_axi_awprot(s03_couplers_to_s03_data_fifo_AWPROT),
        .s_axi_awqos(s03_couplers_to_s03_data_fifo_AWQOS),
        .s_axi_awready(s03_couplers_to_s03_data_fifo_AWREADY),
        .s_axi_awregion(s03_couplers_to_s03_data_fifo_AWREGION),
        .s_axi_awsize(s03_couplers_to_s03_data_fifo_AWSIZE),
        .s_axi_awvalid(s03_couplers_to_s03_data_fifo_AWVALID),
        .s_axi_bready(s03_couplers_to_s03_data_fifo_BREADY),
        .s_axi_bresp(s03_couplers_to_s03_data_fifo_BRESP),
        .s_axi_bvalid(s03_couplers_to_s03_data_fifo_BVALID),
        .s_axi_rdata(s03_couplers_to_s03_data_fifo_RDATA),
        .s_axi_rlast(s03_couplers_to_s03_data_fifo_RLAST),
        .s_axi_rready(s03_couplers_to_s03_data_fifo_RREADY),
        .s_axi_rresp(s03_couplers_to_s03_data_fifo_RRESP),
        .s_axi_rvalid(s03_couplers_to_s03_data_fifo_RVALID),
        .s_axi_wdata(s03_couplers_to_s03_data_fifo_WDATA),
        .s_axi_wlast(s03_couplers_to_s03_data_fifo_WLAST),
        .s_axi_wready(s03_couplers_to_s03_data_fifo_WREADY),
        .s_axi_wstrb(s03_couplers_to_s03_data_fifo_WSTRB),
        .s_axi_wvalid(s03_couplers_to_s03_data_fifo_WVALID));
endmodule
