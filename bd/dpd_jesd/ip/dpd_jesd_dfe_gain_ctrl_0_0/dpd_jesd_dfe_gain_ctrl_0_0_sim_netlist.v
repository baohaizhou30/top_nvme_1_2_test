// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Fri Mar 27 10:36:49 2026
// Host        : DESKTOP-I7GOOLL running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               E:/9026fpga/top_nvme/top/ordu_top.srcs/sources_1/bd/dpd_jesd/ip/dpd_jesd_dfe_gain_ctrl_0_0/dpd_jesd_dfe_gain_ctrl_0_0_sim_netlist.v
// Design      : dpd_jesd_dfe_gain_ctrl_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xczu9cg-ffvc900-2-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "dpd_jesd_dfe_gain_ctrl_0_0,dfe_gain_ctrl,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "dfe_gain_ctrl,Vivado 2019.2" *) 
(* NotValidForBitStream *)
module dpd_jesd_dfe_gain_ctrl_0_0
   (s_axi_ctrl_aclk,
    s_axi_ctrl_aresetn,
    s_axi_ctrl_awaddr,
    s_axi_ctrl_awvalid,
    s_axi_ctrl_awready,
    s_axi_ctrl_wdata,
    s_axi_ctrl_wvalid,
    s_axi_ctrl_wready,
    s_axi_ctrl_bresp,
    s_axi_ctrl_bvalid,
    s_axi_ctrl_bready,
    s_axi_ctrl_araddr,
    s_axi_ctrl_arvalid,
    s_axi_ctrl_arready,
    s_axi_ctrl_rdata,
    s_axi_ctrl_rvalid,
    s_axi_ctrl_rready,
    s_axi_ctrl_rresp,
    dfe_aclk,
    dfe_aresetn,
    s_axis_din_tdata,
    s_axis_din_tvalid,
    s_axis_din_tlast,
    s_axis_din_tuser,
    s_axis_din_tready,
    m_axis_dout_tdata,
    m_axis_dout_tvalid,
    m_axis_dout_tlast,
    m_axis_dout_tuser,
    m_axis_dout_tready);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 s_axi_ctrl_aclk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axi_ctrl_aclk, ASSOCIATED_BUSIF s_axi_ctrl, ASSOCIATED_RESET s_axi_ctrl_aresetn, FREQ_HZ 200000000, PHASE 0.0, CLK_DOMAIN dpd_jesd_clk_wiz_0_0_clk_srst_out, INSERT_VIP 0" *) input s_axi_ctrl_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 s_axi_ctrl_aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axi_ctrl_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s_axi_ctrl_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_ctrl AWADDR" *) input [31:0]s_axi_ctrl_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_ctrl AWVALID" *) input s_axi_ctrl_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_ctrl AWREADY" *) output s_axi_ctrl_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_ctrl WDATA" *) input [31:0]s_axi_ctrl_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_ctrl WVALID" *) input s_axi_ctrl_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_ctrl WREADY" *) output s_axi_ctrl_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_ctrl BRESP" *) output [1:0]s_axi_ctrl_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_ctrl BVALID" *) output s_axi_ctrl_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_ctrl BREADY" *) input s_axi_ctrl_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_ctrl ARADDR" *) input [31:0]s_axi_ctrl_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_ctrl ARVALID" *) input s_axi_ctrl_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_ctrl ARREADY" *) output s_axi_ctrl_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_ctrl RDATA" *) output [31:0]s_axi_ctrl_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_ctrl RVALID" *) output s_axi_ctrl_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_ctrl RREADY" *) input s_axi_ctrl_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_ctrl RRESP" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axi_ctrl, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 200000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 0, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN dpd_jesd_clk_wiz_0_0_clk_srst_out, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) output [1:0]s_axi_ctrl_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 dfe_aclk CLK" *) (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF s_axis_din:m_axis_dout" *) input dfe_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 dfe_aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME dfe_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input dfe_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_din TDATA" *) input [127:0]s_axis_din_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_din TVALID" *) input s_axis_din_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_din TLAST" *) input s_axis_din_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_din TUSER" *) input [31:0]s_axis_din_tuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_din TREADY" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis_din, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 32, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 491520000, PHASE 0.0, CLK_DOMAIN dpd_jesd_clk_wiz_1_0_clk_122M, LAYERED_METADATA undef, INSERT_VIP 0" *) output s_axis_din_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_dout TDATA" *) output [127:0]m_axis_dout_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_dout TVALID" *) output m_axis_dout_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_dout TLAST" *) output m_axis_dout_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_dout TUSER" *) output [31:0]m_axis_dout_tuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_dout TREADY" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m_axis_dout, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 32, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 491520000, PHASE 0.0, CLK_DOMAIN dpd_jesd_clk_wiz_1_0_clk_122M, LAYERED_METADATA undef, INSERT_VIP 0" *) input m_axis_dout_tready;

  wire \<const1> ;
  wire dfe_aclk;
  wire dfe_aresetn;
  wire [127:0]m_axis_dout_tdata;
  wire m_axis_dout_tlast;
  wire [31:0]m_axis_dout_tuser;
  wire m_axis_dout_tvalid;
  wire s_axi_ctrl_aclk;
  wire [31:0]s_axi_ctrl_araddr;
  wire s_axi_ctrl_aresetn;
  wire s_axi_ctrl_arready;
  wire s_axi_ctrl_arvalid;
  wire [31:0]s_axi_ctrl_awaddr;
  wire s_axi_ctrl_awready;
  wire s_axi_ctrl_awvalid;
  wire s_axi_ctrl_bready;
  wire [1:0]s_axi_ctrl_bresp;
  wire s_axi_ctrl_bvalid;
  wire [31:0]s_axi_ctrl_rdata;
  wire s_axi_ctrl_rready;
  wire [1:0]s_axi_ctrl_rresp;
  wire s_axi_ctrl_rvalid;
  wire [31:0]s_axi_ctrl_wdata;
  wire s_axi_ctrl_wready;
  wire s_axi_ctrl_wvalid;
  wire [127:0]s_axis_din_tdata;
  wire s_axis_din_tlast;
  wire [31:0]s_axis_din_tuser;
  wire s_axis_din_tvalid;

  assign s_axis_din_tready = \<const1> ;
  VCC VCC
       (.P(\<const1> ));
  dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl inst
       (.dfe_aclk(dfe_aclk),
        .dfe_aresetn(dfe_aresetn),
        .m_axis_dout_tdata(m_axis_dout_tdata),
        .m_axis_dout_tlast(m_axis_dout_tlast),
        .m_axis_dout_tuser(m_axis_dout_tuser),
        .m_axis_dout_tvalid(m_axis_dout_tvalid),
        .s_axi_ctrl_aclk(s_axi_ctrl_aclk),
        .s_axi_ctrl_araddr(s_axi_ctrl_araddr),
        .s_axi_ctrl_aresetn(s_axi_ctrl_aresetn),
        .s_axi_ctrl_arready(s_axi_ctrl_arready),
        .s_axi_ctrl_arvalid(s_axi_ctrl_arvalid),
        .s_axi_ctrl_awaddr(s_axi_ctrl_awaddr),
        .s_axi_ctrl_awready(s_axi_ctrl_awready),
        .s_axi_ctrl_awvalid(s_axi_ctrl_awvalid),
        .s_axi_ctrl_bready(s_axi_ctrl_bready),
        .s_axi_ctrl_bresp(s_axi_ctrl_bresp),
        .s_axi_ctrl_bvalid(s_axi_ctrl_bvalid),
        .s_axi_ctrl_rdata(s_axi_ctrl_rdata),
        .s_axi_ctrl_rready(s_axi_ctrl_rready),
        .s_axi_ctrl_rresp(s_axi_ctrl_rresp),
        .s_axi_ctrl_rvalid(s_axi_ctrl_rvalid),
        .s_axi_ctrl_wdata(s_axi_ctrl_wdata),
        .s_axi_ctrl_wready(s_axi_ctrl_wready),
        .s_axi_ctrl_wvalid(s_axi_ctrl_wvalid),
        .s_axis_din_tdata(s_axis_din_tdata),
        .s_axis_din_tlast(s_axis_din_tlast),
        .s_axis_din_tuser(s_axis_din_tuser),
        .s_axis_din_tvalid(s_axis_din_tvalid));
endmodule

(* ORIG_REF_NAME = "dfe_gain_ctrl" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl
   (s_axi_ctrl_awready,
    s_axi_ctrl_wready,
    s_axi_ctrl_bresp,
    s_axi_ctrl_bvalid,
    s_axi_ctrl_arready,
    s_axi_ctrl_rdata,
    s_axi_ctrl_rvalid,
    s_axi_ctrl_rresp,
    m_axis_dout_tdata,
    m_axis_dout_tuser,
    m_axis_dout_tlast,
    m_axis_dout_tvalid,
    s_axi_ctrl_aclk,
    s_axi_ctrl_awaddr,
    s_axi_ctrl_awvalid,
    s_axi_ctrl_wdata,
    s_axi_ctrl_wvalid,
    s_axi_ctrl_bready,
    s_axi_ctrl_araddr,
    s_axi_ctrl_arvalid,
    s_axi_ctrl_rready,
    dfe_aclk,
    s_axis_din_tdata,
    s_axis_din_tuser,
    s_axis_din_tlast,
    s_axis_din_tvalid,
    s_axi_ctrl_aresetn,
    dfe_aresetn);
  output s_axi_ctrl_awready;
  output s_axi_ctrl_wready;
  output [1:0]s_axi_ctrl_bresp;
  output s_axi_ctrl_bvalid;
  output s_axi_ctrl_arready;
  output [31:0]s_axi_ctrl_rdata;
  output s_axi_ctrl_rvalid;
  output [1:0]s_axi_ctrl_rresp;
  output [127:0]m_axis_dout_tdata;
  output [31:0]m_axis_dout_tuser;
  output m_axis_dout_tlast;
  output m_axis_dout_tvalid;
  input s_axi_ctrl_aclk;
  input [31:0]s_axi_ctrl_awaddr;
  input s_axi_ctrl_awvalid;
  input [31:0]s_axi_ctrl_wdata;
  input s_axi_ctrl_wvalid;
  input s_axi_ctrl_bready;
  input [31:0]s_axi_ctrl_araddr;
  input s_axi_ctrl_arvalid;
  input s_axi_ctrl_rready;
  input dfe_aclk;
  input [127:0]s_axis_din_tdata;
  input [31:0]s_axis_din_tuser;
  input s_axis_din_tlast;
  input s_axis_din_tvalid;
  input s_axi_ctrl_aresetn;
  input dfe_aresetn;

  wire ctrl_tready_0;
  wire ctrl_tready_1;
  wire ctrl_tready_2;
  wire ctrl_tready_3;
  wire dfe_aclk;
  wire dfe_aresetn;
  wire \g_ant[3].i_dfe_gain_ctrl_dp_n_40 ;
  wire [127:0]m_axis_dout_tdata;
  wire m_axis_dout_tlast;
  wire [31:0]m_axis_dout_tuser;
  wire m_axis_dout_tvalid;
  wire p_0_in;
  wire s_axi_ctrl_aclk;
  wire [31:0]s_axi_ctrl_araddr;
  wire s_axi_ctrl_aresetn;
  wire s_axi_ctrl_aresetn_d;
  wire s_axi_ctrl_arready;
  wire s_axi_ctrl_arvalid;
  wire [31:0]s_axi_ctrl_awaddr;
  wire s_axi_ctrl_awready;
  wire s_axi_ctrl_awvalid;
  wire s_axi_ctrl_bready;
  wire [1:0]s_axi_ctrl_bresp;
  wire s_axi_ctrl_bvalid;
  wire [31:0]s_axi_ctrl_rdata;
  wire s_axi_ctrl_rready;
  wire [1:0]s_axi_ctrl_rresp;
  wire s_axi_ctrl_rvalid;
  wire [31:0]s_axi_ctrl_wdata;
  wire s_axi_ctrl_wready;
  wire s_axi_ctrl_wvalid;
  wire [127:0]s_axis_din_tdata;
  wire s_axis_din_tlast;
  wire [31:0]s_axis_din_tuser;
  wire s_axis_din_tvalid;
  wire [127:0]wr_reg_tdata;
  wire [3:0]wr_reg_tvalid;

  dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__1 \g_ant[0].i_dfe_gain_ctrl_dp 
       (.SR(\g_ant[3].i_dfe_gain_ctrl_dp_n_40 ),
        .dfe_aclk(dfe_aclk),
        .m_axis_dout_tdata(m_axis_dout_tdata[31:0]),
        .m_axis_dout_tlast(m_axis_dout_tlast),
        .m_axis_dout_tuser(m_axis_dout_tuser[7:0]),
        .m_axis_dout_tvalid(m_axis_dout_tvalid),
        .m_axis_tdata(wr_reg_tdata[31:0]),
        .m_axis_tready(ctrl_tready_0),
        .m_axis_tvalid(wr_reg_tvalid[0]),
        .p_0_in(p_0_in),
        .s_axi_ctrl_aclk(s_axi_ctrl_aclk),
        .s_axi_ctrl_aresetn_d(s_axi_ctrl_aresetn_d),
        .s_axis_din_tdata(s_axis_din_tdata[31:0]),
        .s_axis_din_tlast(s_axis_din_tlast),
        .s_axis_din_tuser(s_axis_din_tuser[7:0]),
        .s_axis_din_tvalid(s_axis_din_tvalid));
  dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__2 \g_ant[1].i_dfe_gain_ctrl_dp 
       (.SR(\g_ant[3].i_dfe_gain_ctrl_dp_n_40 ),
        .dfe_aclk(dfe_aclk),
        .m_axis_dout_tdata(m_axis_dout_tdata[63:32]),
        .m_axis_dout_tuser(m_axis_dout_tuser[15:8]),
        .m_axis_tdata(wr_reg_tdata[63:32]),
        .m_axis_tready(ctrl_tready_1),
        .m_axis_tvalid(wr_reg_tvalid[1]),
        .p_0_in(p_0_in),
        .s_axi_ctrl_aclk(s_axi_ctrl_aclk),
        .s_axi_ctrl_aresetn_d(s_axi_ctrl_aresetn_d),
        .s_axis_din_tdata(s_axis_din_tdata[63:32]),
        .s_axis_din_tlast(s_axis_din_tlast),
        .s_axis_din_tuser(s_axis_din_tuser[15:8]),
        .s_axis_din_tvalid(s_axis_din_tvalid));
  dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__3 \g_ant[2].i_dfe_gain_ctrl_dp 
       (.SR(\g_ant[3].i_dfe_gain_ctrl_dp_n_40 ),
        .dfe_aclk(dfe_aclk),
        .m_axis_dout_tdata(m_axis_dout_tdata[95:64]),
        .m_axis_dout_tuser(m_axis_dout_tuser[23:16]),
        .m_axis_tdata(wr_reg_tdata[95:64]),
        .m_axis_tready(ctrl_tready_2),
        .m_axis_tvalid(wr_reg_tvalid[2]),
        .p_0_in(p_0_in),
        .s_axi_ctrl_aclk(s_axi_ctrl_aclk),
        .s_axi_ctrl_aresetn_d(s_axi_ctrl_aresetn_d),
        .s_axis_din_tdata(s_axis_din_tdata[95:64]),
        .s_axis_din_tlast(s_axis_din_tlast),
        .s_axis_din_tuser(s_axis_din_tuser[23:16]),
        .s_axis_din_tvalid(s_axis_din_tvalid));
  dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp \g_ant[3].i_dfe_gain_ctrl_dp 
       (.SR(\g_ant[3].i_dfe_gain_ctrl_dp_n_40 ),
        .dfe_aclk(dfe_aclk),
        .dfe_aresetn(dfe_aresetn),
        .m_axis_dout_tdata(m_axis_dout_tdata[127:96]),
        .m_axis_dout_tuser(m_axis_dout_tuser[31:24]),
        .m_axis_tdata(wr_reg_tdata[127:96]),
        .m_axis_tready(ctrl_tready_3),
        .m_axis_tvalid(wr_reg_tvalid[3]),
        .p_0_in(p_0_in),
        .s_axi_ctrl_aclk(s_axi_ctrl_aclk),
        .s_axi_ctrl_aresetn_d(s_axi_ctrl_aresetn_d),
        .s_axis_din_tdata(s_axis_din_tdata[127:96]),
        .s_axis_din_tlast(s_axis_din_tlast),
        .s_axis_din_tuser(s_axis_din_tuser[31:24]),
        .s_axis_din_tvalid(s_axis_din_tvalid));
  dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg i_dfe_ctrl_reg
       (.m_axis_tdata(wr_reg_tdata),
        .m_axis_tready({ctrl_tready_3,ctrl_tready_2,ctrl_tready_1,ctrl_tready_0}),
        .m_axis_tvalid(wr_reg_tvalid),
        .s_axi_ctrl_aclk(s_axi_ctrl_aclk),
        .s_axi_ctrl_araddr(s_axi_ctrl_araddr),
        .s_axi_ctrl_aresetn_d(s_axi_ctrl_aresetn_d),
        .s_axi_ctrl_arready(s_axi_ctrl_arready),
        .s_axi_ctrl_arvalid(s_axi_ctrl_arvalid),
        .s_axi_ctrl_awaddr(s_axi_ctrl_awaddr),
        .s_axi_ctrl_awready(s_axi_ctrl_awready),
        .s_axi_ctrl_awvalid(s_axi_ctrl_awvalid),
        .s_axi_ctrl_bready(s_axi_ctrl_bready),
        .s_axi_ctrl_bresp(s_axi_ctrl_bresp),
        .s_axi_ctrl_bvalid(s_axi_ctrl_bvalid),
        .s_axi_ctrl_rdata(s_axi_ctrl_rdata),
        .s_axi_ctrl_rready(s_axi_ctrl_rready),
        .s_axi_ctrl_rresp(s_axi_ctrl_rresp),
        .s_axi_ctrl_rvalid(s_axi_ctrl_rvalid),
        .s_axi_ctrl_wdata(s_axi_ctrl_wdata),
        .s_axi_ctrl_wready(s_axi_ctrl_wready),
        .s_axi_ctrl_wvalid(s_axi_ctrl_wvalid));
  FDRE #(
    .INIT(1'b0)) 
    s_axi_ctrl_aresetn_d_reg
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(s_axi_ctrl_aresetn),
        .Q(s_axi_ctrl_aresetn_d),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "dfe_gain_ctrl_dp" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp
   (m_axis_dout_tdata,
    m_axis_dout_tuser,
    SR,
    m_axis_tready,
    p_0_in,
    s_axi_ctrl_aclk,
    m_axis_tdata,
    dfe_aclk,
    s_axis_din_tdata,
    s_axis_din_tuser,
    s_axis_din_tlast,
    s_axis_din_tvalid,
    s_axi_ctrl_aresetn_d,
    m_axis_tvalid,
    dfe_aresetn);
  output [31:0]m_axis_dout_tdata;
  output [7:0]m_axis_dout_tuser;
  output [0:0]SR;
  output [0:0]m_axis_tready;
  output p_0_in;
  input s_axi_ctrl_aclk;
  input [31:0]m_axis_tdata;
  input dfe_aclk;
  input [31:0]s_axis_din_tdata;
  input [7:0]s_axis_din_tuser;
  input s_axis_din_tlast;
  input s_axis_din_tvalid;
  input s_axi_ctrl_aresetn_d;
  input [0:0]m_axis_tvalid;
  input dfe_aresetn;

  wire [0:0]SR;
  wire ctrl2_tvalid;
  wire dfe_aclk;
  wire dfe_aresetn;
  wire [15:0]i_gain;
  wire i_gain_ctrl_sync_n_10;
  wire i_gain_ctrl_sync_n_11;
  wire i_gain_ctrl_sync_n_12;
  wire i_gain_ctrl_sync_n_13;
  wire i_gain_ctrl_sync_n_14;
  wire i_gain_ctrl_sync_n_15;
  wire i_gain_ctrl_sync_n_16;
  wire i_gain_ctrl_sync_n_17;
  wire i_gain_ctrl_sync_n_18;
  wire i_gain_ctrl_sync_n_19;
  wire i_gain_ctrl_sync_n_20;
  wire i_gain_ctrl_sync_n_21;
  wire i_gain_ctrl_sync_n_22;
  wire i_gain_ctrl_sync_n_23;
  wire i_gain_ctrl_sync_n_24;
  wire i_gain_ctrl_sync_n_25;
  wire i_gain_ctrl_sync_n_26;
  wire i_gain_ctrl_sync_n_27;
  wire i_gain_ctrl_sync_n_28;
  wire i_gain_ctrl_sync_n_29;
  wire i_gain_ctrl_sync_n_3;
  wire i_gain_ctrl_sync_n_30;
  wire i_gain_ctrl_sync_n_31;
  wire i_gain_ctrl_sync_n_32;
  wire i_gain_ctrl_sync_n_33;
  wire i_gain_ctrl_sync_n_4;
  wire i_gain_ctrl_sync_n_5;
  wire i_gain_ctrl_sync_n_6;
  wire i_gain_ctrl_sync_n_7;
  wire i_gain_ctrl_sync_n_8;
  wire i_gain_ctrl_sync_n_9;
  wire i_gain_stage_n_40;
  wire i_gain_stage_n_41;
  wire [31:0]m_axis_dout_tdata;
  wire [7:0]m_axis_dout_tuser;
  wire [31:0]m_axis_tdata;
  wire [0:0]m_axis_tready;
  wire [0:0]m_axis_tvalid;
  wire p_0_in;
  wire [15:1]q_gain;
  wire s_axi_ctrl_aclk;
  wire s_axi_ctrl_aresetn_d;
  wire [31:0]s_axis_din_tdata;
  wire s_axis_din_tlast;
  wire [7:0]s_axis_din_tuser;
  wire s_axis_din_tvalid;

  LUT1 #(
    .INIT(2'h1)) 
    \i_gain[15]_i_1__2 
       (.I0(dfe_aresetn),
        .O(SR));
  dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm i_gain_ctrl_sync
       (.D({i_gain_ctrl_sync_n_4,i_gain_ctrl_sync_n_5,i_gain_ctrl_sync_n_6,i_gain_ctrl_sync_n_7,i_gain_ctrl_sync_n_8,i_gain_ctrl_sync_n_9,i_gain_ctrl_sync_n_10,i_gain_ctrl_sync_n_11,i_gain_ctrl_sync_n_12,i_gain_ctrl_sync_n_13,i_gain_ctrl_sync_n_14,i_gain_ctrl_sync_n_15,i_gain_ctrl_sync_n_16,i_gain_ctrl_sync_n_17,i_gain_ctrl_sync_n_18}),
        .E(ctrl2_tvalid),
        .\dest_hsdata_ff_reg[0] (i_gain_ctrl_sync_n_3),
        .\dest_hsdata_ff_reg[15] ({i_gain_ctrl_sync_n_19,i_gain_ctrl_sync_n_20,i_gain_ctrl_sync_n_21,i_gain_ctrl_sync_n_22,i_gain_ctrl_sync_n_23,i_gain_ctrl_sync_n_24,i_gain_ctrl_sync_n_25,i_gain_ctrl_sync_n_26,i_gain_ctrl_sync_n_27,i_gain_ctrl_sync_n_28,i_gain_ctrl_sync_n_29,i_gain_ctrl_sync_n_30,i_gain_ctrl_sync_n_31,i_gain_ctrl_sync_n_32,i_gain_ctrl_sync_n_33}),
        .dfe_aclk(dfe_aclk),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tready(m_axis_tready),
        .m_axis_tvalid(m_axis_tvalid),
        .p_0_in(p_0_in),
        .s_axi_ctrl_aclk(s_axi_ctrl_aclk),
        .s_axi_ctrl_aresetn_d(s_axi_ctrl_aresetn_d));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[0] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_3),
        .Q(i_gain[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[10] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_9),
        .Q(i_gain[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[11] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_8),
        .Q(i_gain[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[12] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_7),
        .Q(i_gain[12]),
        .R(SR));
  FDSE #(
    .INIT(1'b1)) 
    \i_gain_reg[13] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_6),
        .Q(i_gain[13]),
        .S(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[14] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_5),
        .Q(i_gain[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[15] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_4),
        .Q(i_gain[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[1] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_18),
        .Q(i_gain[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[2] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_17),
        .Q(i_gain[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[3] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_16),
        .Q(i_gain[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[4] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_15),
        .Q(i_gain[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[5] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_14),
        .Q(i_gain[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[6] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_13),
        .Q(i_gain[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[7] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_12),
        .Q(i_gain[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[8] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_11),
        .Q(i_gain[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[9] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_10),
        .Q(i_gain[9]),
        .R(SR));
  (* C_ANTENNAS = "1" *) 
  (* C_HAS_GAIN = "1" *) 
  (* C_OUTPUT_REG = "2" *) 
  (* C_PHASES = "1" *) 
  dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap i_gain_stage
       (.aclk(dfe_aclk),
        .i_gain(i_gain),
        .m_axis_dout_tdata(m_axis_dout_tdata),
        .m_axis_dout_tlast(i_gain_stage_n_40),
        .m_axis_dout_tuser(m_axis_dout_tuser),
        .m_axis_dout_tvalid(i_gain_stage_n_41),
        .q_gain({q_gain,i_gain[0]}),
        .s_axis_din_tdata(s_axis_din_tdata),
        .s_axis_din_tlast(s_axis_din_tlast),
        .s_axis_din_tuser(s_axis_din_tuser),
        .s_axis_din_tvalid(s_axis_din_tvalid));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[10] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_24),
        .Q(q_gain[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[11] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_23),
        .Q(q_gain[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[12] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_22),
        .Q(q_gain[12]),
        .R(SR));
  FDSE #(
    .INIT(1'b1)) 
    \q_gain_reg[13] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_21),
        .Q(q_gain[13]),
        .S(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[14] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_20),
        .Q(q_gain[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[15] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_19),
        .Q(q_gain[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[1] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_33),
        .Q(q_gain[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[2] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_32),
        .Q(q_gain[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[3] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_31),
        .Q(q_gain[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[4] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_30),
        .Q(q_gain[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[5] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_29),
        .Q(q_gain[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[6] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_28),
        .Q(q_gain[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[7] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_27),
        .Q(q_gain[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[8] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_26),
        .Q(q_gain[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[9] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_25),
        .Q(q_gain[9]),
        .R(SR));
endmodule

(* ORIG_REF_NAME = "dfe_gain_ctrl_dp" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__1
   (m_axis_dout_tdata,
    m_axis_dout_tuser,
    m_axis_dout_tlast,
    m_axis_dout_tvalid,
    m_axis_tready,
    s_axi_ctrl_aclk,
    m_axis_tdata,
    dfe_aclk,
    s_axis_din_tdata,
    s_axis_din_tuser,
    s_axis_din_tlast,
    s_axis_din_tvalid,
    SR,
    p_0_in,
    s_axi_ctrl_aresetn_d,
    m_axis_tvalid);
  output [31:0]m_axis_dout_tdata;
  output [7:0]m_axis_dout_tuser;
  output m_axis_dout_tlast;
  output m_axis_dout_tvalid;
  output [0:0]m_axis_tready;
  input s_axi_ctrl_aclk;
  input [31:0]m_axis_tdata;
  input dfe_aclk;
  input [31:0]s_axis_din_tdata;
  input [7:0]s_axis_din_tuser;
  input s_axis_din_tlast;
  input s_axis_din_tvalid;
  input [0:0]SR;
  input p_0_in;
  input s_axi_ctrl_aresetn_d;
  input [0:0]m_axis_tvalid;

  wire [0:0]SR;
  wire ctrl2_tvalid;
  wire dfe_aclk;
  wire [15:0]i_gain;
  wire i_gain_ctrl_sync_n_18;
  wire i_gain_ctrl_sync_n_19;
  wire i_gain_ctrl_sync_n_20;
  wire i_gain_ctrl_sync_n_21;
  wire i_gain_ctrl_sync_n_22;
  wire i_gain_ctrl_sync_n_23;
  wire i_gain_ctrl_sync_n_24;
  wire i_gain_ctrl_sync_n_25;
  wire i_gain_ctrl_sync_n_26;
  wire i_gain_ctrl_sync_n_27;
  wire i_gain_ctrl_sync_n_28;
  wire i_gain_ctrl_sync_n_29;
  wire i_gain_ctrl_sync_n_30;
  wire i_gain_ctrl_sync_n_31;
  wire i_gain_ctrl_sync_n_32;
  wire [31:0]m_axis_dout_tdata;
  wire m_axis_dout_tlast;
  wire [7:0]m_axis_dout_tuser;
  wire m_axis_dout_tvalid;
  wire [31:0]m_axis_tdata;
  wire [0:0]m_axis_tready;
  wire [0:0]m_axis_tvalid;
  wire p_0_in;
  wire [15:0]p_1_in;
  wire [15:1]q_gain;
  wire s_axi_ctrl_aclk;
  wire s_axi_ctrl_aresetn_d;
  wire [31:0]s_axis_din_tdata;
  wire s_axis_din_tlast;
  wire [7:0]s_axis_din_tuser;
  wire s_axis_din_tvalid;

  dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__1 i_gain_ctrl_sync
       (.D({i_gain_ctrl_sync_n_18,i_gain_ctrl_sync_n_19,i_gain_ctrl_sync_n_20,i_gain_ctrl_sync_n_21,i_gain_ctrl_sync_n_22,i_gain_ctrl_sync_n_23,i_gain_ctrl_sync_n_24,i_gain_ctrl_sync_n_25,i_gain_ctrl_sync_n_26,i_gain_ctrl_sync_n_27,i_gain_ctrl_sync_n_28,i_gain_ctrl_sync_n_29,i_gain_ctrl_sync_n_30,i_gain_ctrl_sync_n_31,i_gain_ctrl_sync_n_32}),
        .E(ctrl2_tvalid),
        .dfe_aclk(dfe_aclk),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tready(m_axis_tready),
        .m_axis_tvalid(m_axis_tvalid),
        .p_0_in(p_0_in),
        .p_1_in(p_1_in),
        .s_axi_ctrl_aclk(s_axi_ctrl_aclk),
        .s_axi_ctrl_aresetn_d(s_axi_ctrl_aresetn_d));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[0] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(p_1_in[0]),
        .Q(i_gain[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[10] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(p_1_in[10]),
        .Q(i_gain[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[11] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(p_1_in[11]),
        .Q(i_gain[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[12] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(p_1_in[12]),
        .Q(i_gain[12]),
        .R(SR));
  FDSE #(
    .INIT(1'b1)) 
    \i_gain_reg[13] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(p_1_in[13]),
        .Q(i_gain[13]),
        .S(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[14] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(p_1_in[14]),
        .Q(i_gain[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[15] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(p_1_in[15]),
        .Q(i_gain[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[1] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(p_1_in[1]),
        .Q(i_gain[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[2] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(p_1_in[2]),
        .Q(i_gain[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[3] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(p_1_in[3]),
        .Q(i_gain[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[4] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(p_1_in[4]),
        .Q(i_gain[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[5] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(p_1_in[5]),
        .Q(i_gain[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[6] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(p_1_in[6]),
        .Q(i_gain[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[7] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(p_1_in[7]),
        .Q(i_gain[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[8] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(p_1_in[8]),
        .Q(i_gain[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[9] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(p_1_in[9]),
        .Q(i_gain[9]),
        .R(SR));
  (* C_ANTENNAS = "1" *) 
  (* C_HAS_GAIN = "1" *) 
  (* C_OUTPUT_REG = "2" *) 
  (* C_PHASES = "1" *) 
  dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__4 i_gain_stage
       (.aclk(dfe_aclk),
        .i_gain(i_gain),
        .m_axis_dout_tdata(m_axis_dout_tdata),
        .m_axis_dout_tlast(m_axis_dout_tlast),
        .m_axis_dout_tuser(m_axis_dout_tuser),
        .m_axis_dout_tvalid(m_axis_dout_tvalid),
        .q_gain({q_gain,i_gain[0]}),
        .s_axis_din_tdata(s_axis_din_tdata),
        .s_axis_din_tlast(s_axis_din_tlast),
        .s_axis_din_tuser(s_axis_din_tuser),
        .s_axis_din_tvalid(s_axis_din_tvalid));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[10] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_23),
        .Q(q_gain[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[11] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_22),
        .Q(q_gain[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[12] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_21),
        .Q(q_gain[12]),
        .R(SR));
  FDSE #(
    .INIT(1'b1)) 
    \q_gain_reg[13] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_20),
        .Q(q_gain[13]),
        .S(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[14] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_19),
        .Q(q_gain[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[15] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_18),
        .Q(q_gain[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[1] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_32),
        .Q(q_gain[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[2] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_31),
        .Q(q_gain[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[3] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_30),
        .Q(q_gain[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[4] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_29),
        .Q(q_gain[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[5] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_28),
        .Q(q_gain[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[6] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_27),
        .Q(q_gain[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[7] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_26),
        .Q(q_gain[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[8] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_25),
        .Q(q_gain[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[9] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_24),
        .Q(q_gain[9]),
        .R(SR));
endmodule

(* ORIG_REF_NAME = "dfe_gain_ctrl_dp" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__2
   (m_axis_dout_tdata,
    m_axis_dout_tuser,
    m_axis_tready,
    s_axi_ctrl_aclk,
    m_axis_tdata,
    dfe_aclk,
    s_axis_din_tdata,
    s_axis_din_tuser,
    s_axis_din_tlast,
    s_axis_din_tvalid,
    SR,
    p_0_in,
    s_axi_ctrl_aresetn_d,
    m_axis_tvalid);
  output [31:0]m_axis_dout_tdata;
  output [7:0]m_axis_dout_tuser;
  output [0:0]m_axis_tready;
  input s_axi_ctrl_aclk;
  input [31:0]m_axis_tdata;
  input dfe_aclk;
  input [31:0]s_axis_din_tdata;
  input [7:0]s_axis_din_tuser;
  input s_axis_din_tlast;
  input s_axis_din_tvalid;
  input [0:0]SR;
  input p_0_in;
  input s_axi_ctrl_aresetn_d;
  input [0:0]m_axis_tvalid;

  wire [0:0]SR;
  wire ctrl2_tvalid;
  wire dfe_aclk;
  wire [15:0]i_gain;
  wire i_gain_ctrl_sync_n_10;
  wire i_gain_ctrl_sync_n_11;
  wire i_gain_ctrl_sync_n_12;
  wire i_gain_ctrl_sync_n_13;
  wire i_gain_ctrl_sync_n_14;
  wire i_gain_ctrl_sync_n_15;
  wire i_gain_ctrl_sync_n_16;
  wire i_gain_ctrl_sync_n_17;
  wire i_gain_ctrl_sync_n_18;
  wire i_gain_ctrl_sync_n_19;
  wire i_gain_ctrl_sync_n_2;
  wire i_gain_ctrl_sync_n_20;
  wire i_gain_ctrl_sync_n_21;
  wire i_gain_ctrl_sync_n_22;
  wire i_gain_ctrl_sync_n_23;
  wire i_gain_ctrl_sync_n_24;
  wire i_gain_ctrl_sync_n_25;
  wire i_gain_ctrl_sync_n_26;
  wire i_gain_ctrl_sync_n_27;
  wire i_gain_ctrl_sync_n_28;
  wire i_gain_ctrl_sync_n_29;
  wire i_gain_ctrl_sync_n_3;
  wire i_gain_ctrl_sync_n_30;
  wire i_gain_ctrl_sync_n_31;
  wire i_gain_ctrl_sync_n_32;
  wire i_gain_ctrl_sync_n_4;
  wire i_gain_ctrl_sync_n_5;
  wire i_gain_ctrl_sync_n_6;
  wire i_gain_ctrl_sync_n_7;
  wire i_gain_ctrl_sync_n_8;
  wire i_gain_ctrl_sync_n_9;
  wire i_gain_stage_n_40;
  wire i_gain_stage_n_41;
  wire [31:0]m_axis_dout_tdata;
  wire [7:0]m_axis_dout_tuser;
  wire [31:0]m_axis_tdata;
  wire [0:0]m_axis_tready;
  wire [0:0]m_axis_tvalid;
  wire p_0_in;
  wire [15:1]q_gain;
  wire s_axi_ctrl_aclk;
  wire s_axi_ctrl_aresetn_d;
  wire [31:0]s_axis_din_tdata;
  wire s_axis_din_tlast;
  wire [7:0]s_axis_din_tuser;
  wire s_axis_din_tvalid;

  dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__2 i_gain_ctrl_sync
       (.D({i_gain_ctrl_sync_n_3,i_gain_ctrl_sync_n_4,i_gain_ctrl_sync_n_5,i_gain_ctrl_sync_n_6,i_gain_ctrl_sync_n_7,i_gain_ctrl_sync_n_8,i_gain_ctrl_sync_n_9,i_gain_ctrl_sync_n_10,i_gain_ctrl_sync_n_11,i_gain_ctrl_sync_n_12,i_gain_ctrl_sync_n_13,i_gain_ctrl_sync_n_14,i_gain_ctrl_sync_n_15,i_gain_ctrl_sync_n_16,i_gain_ctrl_sync_n_17}),
        .E(ctrl2_tvalid),
        .\dest_hsdata_ff_reg[0] (i_gain_ctrl_sync_n_2),
        .\dest_hsdata_ff_reg[15] ({i_gain_ctrl_sync_n_18,i_gain_ctrl_sync_n_19,i_gain_ctrl_sync_n_20,i_gain_ctrl_sync_n_21,i_gain_ctrl_sync_n_22,i_gain_ctrl_sync_n_23,i_gain_ctrl_sync_n_24,i_gain_ctrl_sync_n_25,i_gain_ctrl_sync_n_26,i_gain_ctrl_sync_n_27,i_gain_ctrl_sync_n_28,i_gain_ctrl_sync_n_29,i_gain_ctrl_sync_n_30,i_gain_ctrl_sync_n_31,i_gain_ctrl_sync_n_32}),
        .dfe_aclk(dfe_aclk),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tready(m_axis_tready),
        .m_axis_tvalid(m_axis_tvalid),
        .p_0_in(p_0_in),
        .s_axi_ctrl_aclk(s_axi_ctrl_aclk),
        .s_axi_ctrl_aresetn_d(s_axi_ctrl_aresetn_d));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[0] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_2),
        .Q(i_gain[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[10] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_8),
        .Q(i_gain[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[11] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_7),
        .Q(i_gain[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[12] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_6),
        .Q(i_gain[12]),
        .R(SR));
  FDSE #(
    .INIT(1'b1)) 
    \i_gain_reg[13] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_5),
        .Q(i_gain[13]),
        .S(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[14] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_4),
        .Q(i_gain[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[15] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_3),
        .Q(i_gain[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[1] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_17),
        .Q(i_gain[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[2] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_16),
        .Q(i_gain[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[3] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_15),
        .Q(i_gain[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[4] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_14),
        .Q(i_gain[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[5] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_13),
        .Q(i_gain[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[6] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_12),
        .Q(i_gain[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[7] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_11),
        .Q(i_gain[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[8] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_10),
        .Q(i_gain[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[9] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_9),
        .Q(i_gain[9]),
        .R(SR));
  (* C_ANTENNAS = "1" *) 
  (* C_HAS_GAIN = "1" *) 
  (* C_OUTPUT_REG = "2" *) 
  (* C_PHASES = "1" *) 
  dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__5 i_gain_stage
       (.aclk(dfe_aclk),
        .i_gain(i_gain),
        .m_axis_dout_tdata(m_axis_dout_tdata),
        .m_axis_dout_tlast(i_gain_stage_n_40),
        .m_axis_dout_tuser(m_axis_dout_tuser),
        .m_axis_dout_tvalid(i_gain_stage_n_41),
        .q_gain({q_gain,i_gain[0]}),
        .s_axis_din_tdata(s_axis_din_tdata),
        .s_axis_din_tlast(s_axis_din_tlast),
        .s_axis_din_tuser(s_axis_din_tuser),
        .s_axis_din_tvalid(s_axis_din_tvalid));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[10] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_23),
        .Q(q_gain[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[11] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_22),
        .Q(q_gain[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[12] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_21),
        .Q(q_gain[12]),
        .R(SR));
  FDSE #(
    .INIT(1'b1)) 
    \q_gain_reg[13] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_20),
        .Q(q_gain[13]),
        .S(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[14] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_19),
        .Q(q_gain[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[15] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_18),
        .Q(q_gain[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[1] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_32),
        .Q(q_gain[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[2] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_31),
        .Q(q_gain[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[3] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_30),
        .Q(q_gain[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[4] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_29),
        .Q(q_gain[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[5] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_28),
        .Q(q_gain[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[6] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_27),
        .Q(q_gain[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[7] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_26),
        .Q(q_gain[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[8] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_25),
        .Q(q_gain[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[9] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_24),
        .Q(q_gain[9]),
        .R(SR));
endmodule

(* ORIG_REF_NAME = "dfe_gain_ctrl_dp" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_dfe_gain_ctrl_dp__xdcDup__3
   (m_axis_dout_tdata,
    m_axis_dout_tuser,
    m_axis_tready,
    s_axi_ctrl_aclk,
    m_axis_tdata,
    dfe_aclk,
    s_axis_din_tdata,
    s_axis_din_tuser,
    s_axis_din_tlast,
    s_axis_din_tvalid,
    SR,
    p_0_in,
    s_axi_ctrl_aresetn_d,
    m_axis_tvalid);
  output [31:0]m_axis_dout_tdata;
  output [7:0]m_axis_dout_tuser;
  output [0:0]m_axis_tready;
  input s_axi_ctrl_aclk;
  input [31:0]m_axis_tdata;
  input dfe_aclk;
  input [31:0]s_axis_din_tdata;
  input [7:0]s_axis_din_tuser;
  input s_axis_din_tlast;
  input s_axis_din_tvalid;
  input [0:0]SR;
  input p_0_in;
  input s_axi_ctrl_aresetn_d;
  input [0:0]m_axis_tvalid;

  wire [0:0]SR;
  wire ctrl2_tvalid;
  wire dfe_aclk;
  wire [15:0]i_gain;
  wire i_gain_ctrl_sync_n_10;
  wire i_gain_ctrl_sync_n_11;
  wire i_gain_ctrl_sync_n_12;
  wire i_gain_ctrl_sync_n_13;
  wire i_gain_ctrl_sync_n_14;
  wire i_gain_ctrl_sync_n_15;
  wire i_gain_ctrl_sync_n_16;
  wire i_gain_ctrl_sync_n_17;
  wire i_gain_ctrl_sync_n_18;
  wire i_gain_ctrl_sync_n_19;
  wire i_gain_ctrl_sync_n_2;
  wire i_gain_ctrl_sync_n_20;
  wire i_gain_ctrl_sync_n_21;
  wire i_gain_ctrl_sync_n_22;
  wire i_gain_ctrl_sync_n_23;
  wire i_gain_ctrl_sync_n_24;
  wire i_gain_ctrl_sync_n_25;
  wire i_gain_ctrl_sync_n_26;
  wire i_gain_ctrl_sync_n_27;
  wire i_gain_ctrl_sync_n_28;
  wire i_gain_ctrl_sync_n_29;
  wire i_gain_ctrl_sync_n_3;
  wire i_gain_ctrl_sync_n_30;
  wire i_gain_ctrl_sync_n_31;
  wire i_gain_ctrl_sync_n_32;
  wire i_gain_ctrl_sync_n_4;
  wire i_gain_ctrl_sync_n_5;
  wire i_gain_ctrl_sync_n_6;
  wire i_gain_ctrl_sync_n_7;
  wire i_gain_ctrl_sync_n_8;
  wire i_gain_ctrl_sync_n_9;
  wire i_gain_stage_n_40;
  wire i_gain_stage_n_41;
  wire [31:0]m_axis_dout_tdata;
  wire [7:0]m_axis_dout_tuser;
  wire [31:0]m_axis_tdata;
  wire [0:0]m_axis_tready;
  wire [0:0]m_axis_tvalid;
  wire p_0_in;
  wire [15:1]q_gain;
  wire s_axi_ctrl_aclk;
  wire s_axi_ctrl_aresetn_d;
  wire [31:0]s_axis_din_tdata;
  wire s_axis_din_tlast;
  wire [7:0]s_axis_din_tuser;
  wire s_axis_din_tvalid;

  dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__3 i_gain_ctrl_sync
       (.D({i_gain_ctrl_sync_n_3,i_gain_ctrl_sync_n_4,i_gain_ctrl_sync_n_5,i_gain_ctrl_sync_n_6,i_gain_ctrl_sync_n_7,i_gain_ctrl_sync_n_8,i_gain_ctrl_sync_n_9,i_gain_ctrl_sync_n_10,i_gain_ctrl_sync_n_11,i_gain_ctrl_sync_n_12,i_gain_ctrl_sync_n_13,i_gain_ctrl_sync_n_14,i_gain_ctrl_sync_n_15,i_gain_ctrl_sync_n_16,i_gain_ctrl_sync_n_17}),
        .E(ctrl2_tvalid),
        .\dest_hsdata_ff_reg[0] (i_gain_ctrl_sync_n_2),
        .\dest_hsdata_ff_reg[15] ({i_gain_ctrl_sync_n_18,i_gain_ctrl_sync_n_19,i_gain_ctrl_sync_n_20,i_gain_ctrl_sync_n_21,i_gain_ctrl_sync_n_22,i_gain_ctrl_sync_n_23,i_gain_ctrl_sync_n_24,i_gain_ctrl_sync_n_25,i_gain_ctrl_sync_n_26,i_gain_ctrl_sync_n_27,i_gain_ctrl_sync_n_28,i_gain_ctrl_sync_n_29,i_gain_ctrl_sync_n_30,i_gain_ctrl_sync_n_31,i_gain_ctrl_sync_n_32}),
        .dfe_aclk(dfe_aclk),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tready(m_axis_tready),
        .m_axis_tvalid(m_axis_tvalid),
        .p_0_in(p_0_in),
        .s_axi_ctrl_aclk(s_axi_ctrl_aclk),
        .s_axi_ctrl_aresetn_d(s_axi_ctrl_aresetn_d));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[0] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_2),
        .Q(i_gain[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[10] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_8),
        .Q(i_gain[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[11] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_7),
        .Q(i_gain[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[12] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_6),
        .Q(i_gain[12]),
        .R(SR));
  FDSE #(
    .INIT(1'b1)) 
    \i_gain_reg[13] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_5),
        .Q(i_gain[13]),
        .S(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[14] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_4),
        .Q(i_gain[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[15] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_3),
        .Q(i_gain[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[1] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_17),
        .Q(i_gain[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[2] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_16),
        .Q(i_gain[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[3] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_15),
        .Q(i_gain[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[4] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_14),
        .Q(i_gain[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[5] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_13),
        .Q(i_gain[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[6] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_12),
        .Q(i_gain[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[7] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_11),
        .Q(i_gain[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[8] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_10),
        .Q(i_gain[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \i_gain_reg[9] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_9),
        .Q(i_gain[9]),
        .R(SR));
  (* C_ANTENNAS = "1" *) 
  (* C_HAS_GAIN = "1" *) 
  (* C_OUTPUT_REG = "2" *) 
  (* C_PHASES = "1" *) 
  dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__6 i_gain_stage
       (.aclk(dfe_aclk),
        .i_gain(i_gain),
        .m_axis_dout_tdata(m_axis_dout_tdata),
        .m_axis_dout_tlast(i_gain_stage_n_40),
        .m_axis_dout_tuser(m_axis_dout_tuser),
        .m_axis_dout_tvalid(i_gain_stage_n_41),
        .q_gain({q_gain,i_gain[0]}),
        .s_axis_din_tdata(s_axis_din_tdata),
        .s_axis_din_tlast(s_axis_din_tlast),
        .s_axis_din_tuser(s_axis_din_tuser),
        .s_axis_din_tvalid(s_axis_din_tvalid));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[10] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_23),
        .Q(q_gain[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[11] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_22),
        .Q(q_gain[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[12] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_21),
        .Q(q_gain[12]),
        .R(SR));
  FDSE #(
    .INIT(1'b1)) 
    \q_gain_reg[13] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_20),
        .Q(q_gain[13]),
        .S(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[14] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_19),
        .Q(q_gain[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[15] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_18),
        .Q(q_gain[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[1] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_32),
        .Q(q_gain[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[2] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_31),
        .Q(q_gain[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[3] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_30),
        .Q(q_gain[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[4] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_29),
        .Q(q_gain[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[5] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_28),
        .Q(q_gain[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[6] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_27),
        .Q(q_gain[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[7] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_26),
        .Q(q_gain[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[8] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_25),
        .Q(q_gain[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \q_gain_reg[9] 
       (.C(dfe_aclk),
        .CE(ctrl2_tvalid),
        .D(i_gain_ctrl_sync_n_24),
        .Q(q_gain[9]),
        .R(SR));
endmodule

(* ORIG_REF_NAME = "dfe_reg" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg
   (s_axi_ctrl_awready,
    s_axi_ctrl_wready,
    s_axi_ctrl_bresp,
    s_axi_ctrl_bvalid,
    m_axis_tdata,
    m_axis_tvalid,
    s_axi_ctrl_arready,
    s_axi_ctrl_rdata,
    s_axi_ctrl_rvalid,
    s_axi_ctrl_rresp,
    s_axi_ctrl_aclk,
    s_axi_ctrl_aresetn_d,
    s_axi_ctrl_awaddr,
    s_axi_ctrl_awvalid,
    s_axi_ctrl_wdata,
    s_axi_ctrl_wvalid,
    s_axi_ctrl_bready,
    m_axis_tready,
    s_axi_ctrl_araddr,
    s_axi_ctrl_arvalid,
    s_axi_ctrl_rready);
  output s_axi_ctrl_awready;
  output s_axi_ctrl_wready;
  output [1:0]s_axi_ctrl_bresp;
  output s_axi_ctrl_bvalid;
  output [127:0]m_axis_tdata;
  output [3:0]m_axis_tvalid;
  output s_axi_ctrl_arready;
  output [31:0]s_axi_ctrl_rdata;
  output s_axi_ctrl_rvalid;
  output [1:0]s_axi_ctrl_rresp;
  input s_axi_ctrl_aclk;
  input s_axi_ctrl_aresetn_d;
  input [31:0]s_axi_ctrl_awaddr;
  input s_axi_ctrl_awvalid;
  input [31:0]s_axi_ctrl_wdata;
  input s_axi_ctrl_wvalid;
  input s_axi_ctrl_bready;
  input [3:0]m_axis_tready;
  input [31:0]s_axi_ctrl_araddr;
  input s_axi_ctrl_arvalid;
  input s_axi_ctrl_rready;

  wire i_dfe_reg_s2mm_n_36;
  wire i_dfe_reg_s2mm_n_37;
  wire i_dfe_reg_s2mm_n_38;
  wire i_dfe_reg_s2mm_n_39;
  wire [127:0]m_axis_tdata;
  wire [3:0]m_axis_tready;
  wire [3:0]m_axis_tvalid;
  wire s_axi_ctrl_aclk;
  wire [31:0]s_axi_ctrl_araddr;
  wire s_axi_ctrl_aresetn_d;
  wire s_axi_ctrl_arready;
  wire s_axi_ctrl_arvalid;
  wire [31:0]s_axi_ctrl_awaddr;
  wire s_axi_ctrl_awready;
  wire s_axi_ctrl_awvalid;
  wire s_axi_ctrl_bready;
  wire [1:0]s_axi_ctrl_bresp;
  wire s_axi_ctrl_bvalid;
  wire [31:0]s_axi_ctrl_rdata;
  wire s_axi_ctrl_rready;
  wire [1:0]s_axi_ctrl_rresp;
  wire s_axi_ctrl_rvalid;
  wire [31:0]s_axi_ctrl_wdata;
  wire s_axi_ctrl_wready;
  wire s_axi_ctrl_wvalid;

  (* c_addr_width = "32" *) 
  (* c_data_width = "32" *) 
  (* c_n_regs = "4" *) 
  dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_mm2s i_dfe_reg_mm2s
       (.aclk(s_axi_ctrl_aclk),
        .aresetn(s_axi_ctrl_aresetn_d),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tready(m_axis_tready),
        .m_axis_tvalid(m_axis_tvalid),
        .s_axi_awaddr(s_axi_ctrl_awaddr),
        .s_axi_awready(s_axi_ctrl_awready),
        .s_axi_awvalid(s_axi_ctrl_awvalid),
        .s_axi_bready(s_axi_ctrl_bready),
        .s_axi_bresp(s_axi_ctrl_bresp),
        .s_axi_bvalid(s_axi_ctrl_bvalid),
        .s_axi_wdata(s_axi_ctrl_wdata),
        .s_axi_wready(s_axi_ctrl_wready),
        .s_axi_wvalid(s_axi_ctrl_wvalid),
        .stream_mode({1'b1,1'b1,1'b1,1'b1}));
  (* c_addr_width = "32" *) 
  (* c_data_width = "32" *) 
  (* c_n_regs = "4" *) 
  dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_s2mm i_dfe_reg_s2mm
       (.aclk(s_axi_ctrl_aclk),
        .aresetn(s_axi_ctrl_aresetn_d),
        .s_axi_araddr(s_axi_ctrl_araddr),
        .s_axi_arready(s_axi_ctrl_arready),
        .s_axi_arvalid(s_axi_ctrl_arvalid),
        .s_axi_rdata(s_axi_ctrl_rdata),
        .s_axi_rready(s_axi_ctrl_rready),
        .s_axi_rresp(s_axi_ctrl_rresp),
        .s_axi_rvalid(s_axi_ctrl_rvalid),
        .s_axis_tdata({m_axis_tdata[127:126],1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,m_axis_tdata[111:94],1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,m_axis_tdata[79:62],1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,m_axis_tdata[47:30],1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,m_axis_tdata[15:0]}),
        .s_axis_tready({i_dfe_reg_s2mm_n_36,i_dfe_reg_s2mm_n_37,i_dfe_reg_s2mm_n_38,i_dfe_reg_s2mm_n_39}),
        .s_axis_tvalid({1'b1,1'b1,1'b1,1'b1}),
        .stream_mode({1'b0,1'b0,1'b0,1'b0}));
endmodule

(* ORIG_REF_NAME = "dfe_reg_mm2s" *) (* c_addr_width = "32" *) (* c_data_width = "32" *) 
(* c_n_regs = "4" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_mm2s
   (aclk,
    aresetn,
    s_axi_awaddr,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    m_axis_tdata,
    m_axis_tvalid,
    m_axis_tready,
    stream_mode);
  input aclk;
  input aresetn;
  input [31:0]s_axi_awaddr;
  input s_axi_awvalid;
  output s_axi_awready;
  input [31:0]s_axi_wdata;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  output [127:0]m_axis_tdata;
  output [3:0]m_axis_tvalid;
  input [3:0]m_axis_tready;
  input [3:0]stream_mode;

  wire \<const0> ;
  wire \FSM_sequential_wstate[1]_i_1_n_0 ;
  wire aclk;
  wire addr;
  wire aresetn;
  wire aresetn_d;
  wire [127:0]m_axis_tdata;
  wire \m_axis_tdata[127]_i_1_n_0 ;
  wire \m_axis_tdata[31]_i_1_n_0 ;
  wire \m_axis_tdata[63]_i_1_n_0 ;
  wire \m_axis_tdata[95]_i_1_n_0 ;
  wire [3:0]m_axis_tready;
  wire [3:0]m_axis_tvalid;
  wire \m_axis_tvalid_i[0]_i_1_n_0 ;
  wire \m_axis_tvalid_i[1]_i_1_n_0 ;
  wire \m_axis_tvalid_i[2]_i_1_n_0 ;
  wire \m_axis_tvalid_i[3]_i_1_n_0 ;
  wire [1:0]p_0_in;
  wire p_2_in;
  wire [3:2]p_3_out;
  wire p_4_in;
  wire p_6_in;
  wire [1:0]reg_enable;
  wire \reg_enable_reg_n_0_[0] ;
  wire [31:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awready_i_i_1_n_0;
  wire s_axi_awready_i_i_2_n_0;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire s_axi_bvalid;
  wire s_axi_bvalid_i_i_1_n_0;
  wire [31:0]s_axi_wdata;
  wire s_axi_wready;
  wire s_axi_wready_i_i_1_n_0;
  wire s_axi_wvalid;
  wire [3:0]stream_mode;
  wire [1:0]wstate;
  wire [1:0]wstate__0;

  assign s_axi_bresp[1] = \<const0> ;
  assign s_axi_bresp[0] = \<const0> ;
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT3 #(
    .INIT(8'h07)) 
    \FSM_sequential_wstate[0]_i_1 
       (.I0(s_axi_bready),
        .I1(wstate[1]),
        .I2(wstate[0]),
        .O(wstate__0[0]));
  LUT5 #(
    .INIT(32'hAAFFF0CC)) 
    \FSM_sequential_wstate[1]_i_1 
       (.I0(s_axi_bready),
        .I1(s_axi_awvalid),
        .I2(s_axi_wvalid),
        .I3(wstate[1]),
        .I4(wstate[0]),
        .O(\FSM_sequential_wstate[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT3 #(
    .INIT(8'h34)) 
    \FSM_sequential_wstate[1]_i_2 
       (.I0(s_axi_bready),
        .I1(wstate[1]),
        .I2(wstate[0]),
        .O(wstate__0[1]));
  (* FSM_ENCODED_STATES = "decode_state:01,data_state:10,resp_state:11,addr_state:00" *) 
  FDRE \FSM_sequential_wstate_reg[0] 
       (.C(aclk),
        .CE(\FSM_sequential_wstate[1]_i_1_n_0 ),
        .D(wstate__0[0]),
        .Q(wstate[0]),
        .R(s_axi_awready_i_i_1_n_0));
  (* FSM_ENCODED_STATES = "decode_state:01,data_state:10,resp_state:11,addr_state:00" *) 
  FDRE \FSM_sequential_wstate_reg[1] 
       (.C(aclk),
        .CE(\FSM_sequential_wstate[1]_i_1_n_0 ),
        .D(wstate__0[1]),
        .Q(wstate[1]),
        .R(s_axi_awready_i_i_1_n_0));
  GND GND
       (.G(\<const0> ));
  LUT3 #(
    .INIT(8'h04)) 
    \addr[3]_i_1 
       (.I0(wstate[1]),
        .I1(s_axi_awvalid),
        .I2(wstate[0]),
        .O(addr));
  FDRE #(
    .INIT(1'b0)) 
    \addr_reg[2] 
       (.C(aclk),
        .CE(addr),
        .D(s_axi_awaddr[2]),
        .Q(p_0_in[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \addr_reg[3] 
       (.C(aclk),
        .CE(addr),
        .D(s_axi_awaddr[3]),
        .Q(p_0_in[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    aresetn_d_reg
       (.C(aclk),
        .CE(1'b1),
        .D(aresetn),
        .Q(aresetn_d),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h4000)) 
    \m_axis_tdata[127]_i_1 
       (.I0(wstate[0]),
        .I1(wstate[1]),
        .I2(s_axi_wvalid),
        .I3(p_6_in),
        .O(\m_axis_tdata[127]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h4000)) 
    \m_axis_tdata[31]_i_1 
       (.I0(wstate[0]),
        .I1(wstate[1]),
        .I2(s_axi_wvalid),
        .I3(\reg_enable_reg_n_0_[0] ),
        .O(\m_axis_tdata[31]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h4000)) 
    \m_axis_tdata[63]_i_1 
       (.I0(wstate[0]),
        .I1(wstate[1]),
        .I2(s_axi_wvalid),
        .I3(p_2_in),
        .O(\m_axis_tdata[63]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h4000)) 
    \m_axis_tdata[95]_i_1 
       (.I0(wstate[0]),
        .I1(wstate[1]),
        .I2(s_axi_wvalid),
        .I3(p_4_in),
        .O(\m_axis_tdata[95]_i_1_n_0 ));
  FDRE \m_axis_tdata_reg[0] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[0]),
        .Q(m_axis_tdata[0]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[100] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[4]),
        .Q(m_axis_tdata[100]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[101] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[5]),
        .Q(m_axis_tdata[101]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[102] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[6]),
        .Q(m_axis_tdata[102]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[103] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[7]),
        .Q(m_axis_tdata[103]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[104] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[8]),
        .Q(m_axis_tdata[104]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[105] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[9]),
        .Q(m_axis_tdata[105]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[106] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[10]),
        .Q(m_axis_tdata[106]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[107] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[11]),
        .Q(m_axis_tdata[107]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[108] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[12]),
        .Q(m_axis_tdata[108]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[109] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[13]),
        .Q(m_axis_tdata[109]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[10] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[10]),
        .Q(m_axis_tdata[10]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[110] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[14]),
        .Q(m_axis_tdata[110]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[111] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[15]),
        .Q(m_axis_tdata[111]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[112] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[16]),
        .Q(m_axis_tdata[112]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[113] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[17]),
        .Q(m_axis_tdata[113]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[114] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[18]),
        .Q(m_axis_tdata[114]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[115] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[19]),
        .Q(m_axis_tdata[115]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[116] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[20]),
        .Q(m_axis_tdata[116]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[117] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[21]),
        .Q(m_axis_tdata[117]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[118] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[22]),
        .Q(m_axis_tdata[118]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[119] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[23]),
        .Q(m_axis_tdata[119]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[11] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[11]),
        .Q(m_axis_tdata[11]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[120] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[24]),
        .Q(m_axis_tdata[120]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[121] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[25]),
        .Q(m_axis_tdata[121]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[122] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[26]),
        .Q(m_axis_tdata[122]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[123] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[27]),
        .Q(m_axis_tdata[123]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[124] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[28]),
        .Q(m_axis_tdata[124]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[125] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[29]),
        .Q(m_axis_tdata[125]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[126] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[30]),
        .Q(m_axis_tdata[126]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[127] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[31]),
        .Q(m_axis_tdata[127]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[12] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[12]),
        .Q(m_axis_tdata[12]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[13] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[13]),
        .Q(m_axis_tdata[13]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[14] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[14]),
        .Q(m_axis_tdata[14]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[15] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[15]),
        .Q(m_axis_tdata[15]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[16] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[16]),
        .Q(m_axis_tdata[16]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[17] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[17]),
        .Q(m_axis_tdata[17]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[18] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[18]),
        .Q(m_axis_tdata[18]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[19] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[19]),
        .Q(m_axis_tdata[19]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[1] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[1]),
        .Q(m_axis_tdata[1]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[20] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[20]),
        .Q(m_axis_tdata[20]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[21] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[21]),
        .Q(m_axis_tdata[21]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[22] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[22]),
        .Q(m_axis_tdata[22]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[23] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[23]),
        .Q(m_axis_tdata[23]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[24] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[24]),
        .Q(m_axis_tdata[24]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[25] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[25]),
        .Q(m_axis_tdata[25]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[26] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[26]),
        .Q(m_axis_tdata[26]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[27] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[27]),
        .Q(m_axis_tdata[27]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[28] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[28]),
        .Q(m_axis_tdata[28]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[29] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[29]),
        .Q(m_axis_tdata[29]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[2] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[2]),
        .Q(m_axis_tdata[2]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[30] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[30]),
        .Q(m_axis_tdata[30]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[31] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[31]),
        .Q(m_axis_tdata[31]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[32] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[0]),
        .Q(m_axis_tdata[32]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[33] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[1]),
        .Q(m_axis_tdata[33]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[34] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[2]),
        .Q(m_axis_tdata[34]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[35] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[3]),
        .Q(m_axis_tdata[35]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[36] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[4]),
        .Q(m_axis_tdata[36]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[37] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[5]),
        .Q(m_axis_tdata[37]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[38] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[6]),
        .Q(m_axis_tdata[38]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[39] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[7]),
        .Q(m_axis_tdata[39]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[3] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[3]),
        .Q(m_axis_tdata[3]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[40] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[8]),
        .Q(m_axis_tdata[40]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[41] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[9]),
        .Q(m_axis_tdata[41]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[42] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[10]),
        .Q(m_axis_tdata[42]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[43] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[11]),
        .Q(m_axis_tdata[43]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[44] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[12]),
        .Q(m_axis_tdata[44]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[45] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[13]),
        .Q(m_axis_tdata[45]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[46] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[14]),
        .Q(m_axis_tdata[46]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[47] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[15]),
        .Q(m_axis_tdata[47]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[48] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[16]),
        .Q(m_axis_tdata[48]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[49] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[17]),
        .Q(m_axis_tdata[49]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[4] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[4]),
        .Q(m_axis_tdata[4]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[50] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[18]),
        .Q(m_axis_tdata[50]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[51] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[19]),
        .Q(m_axis_tdata[51]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[52] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[20]),
        .Q(m_axis_tdata[52]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[53] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[21]),
        .Q(m_axis_tdata[53]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[54] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[22]),
        .Q(m_axis_tdata[54]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[55] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[23]),
        .Q(m_axis_tdata[55]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[56] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[24]),
        .Q(m_axis_tdata[56]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[57] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[25]),
        .Q(m_axis_tdata[57]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[58] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[26]),
        .Q(m_axis_tdata[58]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[59] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[27]),
        .Q(m_axis_tdata[59]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[5] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[5]),
        .Q(m_axis_tdata[5]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[60] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[28]),
        .Q(m_axis_tdata[60]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[61] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[29]),
        .Q(m_axis_tdata[61]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[62] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[30]),
        .Q(m_axis_tdata[62]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[63] 
       (.C(aclk),
        .CE(\m_axis_tdata[63]_i_1_n_0 ),
        .D(s_axi_wdata[31]),
        .Q(m_axis_tdata[63]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[64] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[0]),
        .Q(m_axis_tdata[64]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[65] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[1]),
        .Q(m_axis_tdata[65]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[66] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[2]),
        .Q(m_axis_tdata[66]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[67] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[3]),
        .Q(m_axis_tdata[67]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[68] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[4]),
        .Q(m_axis_tdata[68]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[69] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[5]),
        .Q(m_axis_tdata[69]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[6] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[6]),
        .Q(m_axis_tdata[6]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[70] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[6]),
        .Q(m_axis_tdata[70]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[71] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[7]),
        .Q(m_axis_tdata[71]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[72] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[8]),
        .Q(m_axis_tdata[72]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[73] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[9]),
        .Q(m_axis_tdata[73]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[74] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[10]),
        .Q(m_axis_tdata[74]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[75] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[11]),
        .Q(m_axis_tdata[75]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[76] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[12]),
        .Q(m_axis_tdata[76]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[77] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[13]),
        .Q(m_axis_tdata[77]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[78] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[14]),
        .Q(m_axis_tdata[78]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[79] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[15]),
        .Q(m_axis_tdata[79]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[7] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[7]),
        .Q(m_axis_tdata[7]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[80] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[16]),
        .Q(m_axis_tdata[80]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[81] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[17]),
        .Q(m_axis_tdata[81]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[82] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[18]),
        .Q(m_axis_tdata[82]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[83] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[19]),
        .Q(m_axis_tdata[83]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[84] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[20]),
        .Q(m_axis_tdata[84]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[85] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[21]),
        .Q(m_axis_tdata[85]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[86] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[22]),
        .Q(m_axis_tdata[86]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[87] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[23]),
        .Q(m_axis_tdata[87]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[88] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[24]),
        .Q(m_axis_tdata[88]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[89] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[25]),
        .Q(m_axis_tdata[89]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[8] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[8]),
        .Q(m_axis_tdata[8]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[90] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[26]),
        .Q(m_axis_tdata[90]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[91] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[27]),
        .Q(m_axis_tdata[91]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[92] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[28]),
        .Q(m_axis_tdata[92]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[93] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[29]),
        .Q(m_axis_tdata[93]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[94] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[30]),
        .Q(m_axis_tdata[94]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[95] 
       (.C(aclk),
        .CE(\m_axis_tdata[95]_i_1_n_0 ),
        .D(s_axi_wdata[31]),
        .Q(m_axis_tdata[95]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[96] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[0]),
        .Q(m_axis_tdata[96]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[97] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[1]),
        .Q(m_axis_tdata[97]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[98] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[2]),
        .Q(m_axis_tdata[98]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[99] 
       (.C(aclk),
        .CE(\m_axis_tdata[127]_i_1_n_0 ),
        .D(s_axi_wdata[3]),
        .Q(m_axis_tdata[99]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tdata_reg[9] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(s_axi_wdata[9]),
        .Q(m_axis_tdata[9]),
        .R(s_axi_awready_i_i_1_n_0));
  LUT4 #(
    .INIT(16'hFF4F)) 
    \m_axis_tvalid_i[0]_i_1 
       (.I0(m_axis_tready[0]),
        .I1(m_axis_tvalid[0]),
        .I2(stream_mode[0]),
        .I3(\m_axis_tdata[31]_i_1_n_0 ),
        .O(\m_axis_tvalid_i[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFF4F)) 
    \m_axis_tvalid_i[1]_i_1 
       (.I0(m_axis_tready[1]),
        .I1(m_axis_tvalid[1]),
        .I2(stream_mode[1]),
        .I3(\m_axis_tdata[63]_i_1_n_0 ),
        .O(\m_axis_tvalid_i[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFF4F)) 
    \m_axis_tvalid_i[2]_i_1 
       (.I0(m_axis_tready[2]),
        .I1(m_axis_tvalid[2]),
        .I2(stream_mode[2]),
        .I3(\m_axis_tdata[95]_i_1_n_0 ),
        .O(\m_axis_tvalid_i[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFF4F)) 
    \m_axis_tvalid_i[3]_i_1 
       (.I0(m_axis_tready[3]),
        .I1(m_axis_tvalid[3]),
        .I2(stream_mode[3]),
        .I3(\m_axis_tdata[127]_i_1_n_0 ),
        .O(\m_axis_tvalid_i[3]_i_1_n_0 ));
  FDRE \m_axis_tvalid_i_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\m_axis_tvalid_i[0]_i_1_n_0 ),
        .Q(m_axis_tvalid[0]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tvalid_i_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\m_axis_tvalid_i[1]_i_1_n_0 ),
        .Q(m_axis_tvalid[1]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tvalid_i_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\m_axis_tvalid_i[2]_i_1_n_0 ),
        .Q(m_axis_tvalid[2]),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE \m_axis_tvalid_i_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\m_axis_tvalid_i[3]_i_1_n_0 ),
        .Q(m_axis_tvalid[3]),
        .R(s_axi_awready_i_i_1_n_0));
  LUT5 #(
    .INIT(32'h11011111)) 
    \reg_enable[0]_i_1 
       (.I0(p_0_in[1]),
        .I1(p_0_in[0]),
        .I2(stream_mode[0]),
        .I3(m_axis_tready[0]),
        .I4(m_axis_tvalid[0]),
        .O(reg_enable[0]));
  LUT5 #(
    .INIT(32'h44044444)) 
    \reg_enable[1]_i_1 
       (.I0(p_0_in[1]),
        .I1(p_0_in[0]),
        .I2(stream_mode[1]),
        .I3(m_axis_tready[1]),
        .I4(m_axis_tvalid[1]),
        .O(reg_enable[1]));
  LUT5 #(
    .INIT(32'h44044444)) 
    \reg_enable[2]_i_1 
       (.I0(p_0_in[0]),
        .I1(p_0_in[1]),
        .I2(stream_mode[2]),
        .I3(m_axis_tready[2]),
        .I4(m_axis_tvalid[2]),
        .O(p_3_out[2]));
  LUT5 #(
    .INIT(32'h88088888)) 
    \reg_enable[3]_i_1 
       (.I0(p_0_in[1]),
        .I1(p_0_in[0]),
        .I2(stream_mode[3]),
        .I3(m_axis_tready[3]),
        .I4(m_axis_tvalid[3]),
        .O(p_3_out[3]));
  FDRE #(
    .INIT(1'b0)) 
    \reg_enable_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(reg_enable[0]),
        .Q(\reg_enable_reg_n_0_[0] ),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \reg_enable_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(reg_enable[1]),
        .Q(p_2_in),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \reg_enable_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_3_out[2]),
        .Q(p_4_in),
        .R(s_axi_awready_i_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \reg_enable_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_3_out[3]),
        .Q(p_6_in),
        .R(s_axi_awready_i_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    s_axi_awready_i_i_1
       (.I0(aresetn_d),
        .O(s_axi_awready_i_i_1_n_0));
  LUT6 #(
    .INIT(64'hFF222222F2222222)) 
    s_axi_awready_i_i_2
       (.I0(s_axi_awready),
        .I1(s_axi_awvalid),
        .I2(s_axi_wvalid),
        .I3(wstate[1]),
        .I4(s_axi_bready),
        .I5(wstate[0]),
        .O(s_axi_awready_i_i_2_n_0));
  FDSE s_axi_awready_i_reg
       (.C(aclk),
        .CE(1'b1),
        .D(s_axi_awready_i_i_2_n_0),
        .Q(s_axi_awready),
        .S(s_axi_awready_i_i_1_n_0));
  LUT5 #(
    .INIT(32'h4F444444)) 
    s_axi_bvalid_i_i_1
       (.I0(s_axi_bready),
        .I1(s_axi_bvalid),
        .I2(wstate[0]),
        .I3(wstate[1]),
        .I4(s_axi_wvalid),
        .O(s_axi_bvalid_i_i_1_n_0));
  FDRE s_axi_bvalid_i_reg
       (.C(aclk),
        .CE(1'b1),
        .D(s_axi_bvalid_i_i_1_n_0),
        .Q(s_axi_bvalid),
        .R(s_axi_awready_i_i_1_n_0));
  LUT4 #(
    .INIT(16'h4F44)) 
    s_axi_wready_i_i_1
       (.I0(s_axi_wvalid),
        .I1(s_axi_wready),
        .I2(wstate[1]),
        .I3(wstate[0]),
        .O(s_axi_wready_i_i_1_n_0));
  FDRE s_axi_wready_i_reg
       (.C(aclk),
        .CE(1'b1),
        .D(s_axi_wready_i_i_1_n_0),
        .Q(s_axi_wready),
        .R(s_axi_awready_i_i_1_n_0));
endmodule

(* ORIG_REF_NAME = "dfe_reg_s2mm" *) (* c_addr_width = "32" *) (* c_data_width = "32" *) 
(* c_n_regs = "4" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_s2mm
   (aclk,
    aresetn,
    s_axi_araddr,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rvalid,
    s_axi_rready,
    s_axi_rresp,
    s_axis_tdata,
    s_axis_tvalid,
    s_axis_tready,
    stream_mode);
  input aclk;
  input aresetn;
  input [31:0]s_axi_araddr;
  input s_axi_arvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output s_axi_rvalid;
  input s_axi_rready;
  output [1:0]s_axi_rresp;
  input [127:0]s_axis_tdata;
  input [3:0]s_axis_tvalid;
  output [3:0]s_axis_tready;
  input [3:0]stream_mode;

  wire \<const0> ;
  wire \FSM_sequential_rstate[1]_i_1_n_0 ;
  wire aclk;
  wire addr;
  wire aresetn;
  wire aresetn_d;
  wire [1:0]p_0_in;
  wire [31:0]p_0_in__0;
  wire p_2_in;
  wire [3:2]p_3_out;
  wire p_4_in;
  wire [1:0]reg_enable;
  wire \reg_enable_reg_n_0_[0] ;
  wire \reg_enable_reg_n_0_[3] ;
  wire [1:0]rstate;
  wire [1:0]rstate__0;
  wire [31:0]s_axi_araddr;
  wire s_axi_arready;
  wire s_axi_arready_i_i_1_n_0;
  wire s_axi_arready_i_i_2_n_0;
  wire s_axi_arvalid;
  wire [31:0]s_axi_rdata;
  wire \s_axi_rdata[31]_i_1_n_0 ;
  wire s_axi_rready;
  wire s_axi_rvalid;
  wire s_axi_rvalid_i_i_1_n_0;
  wire [127:0]s_axis_tdata;
  wire [3:0]s_axis_tready;
  wire \s_axis_tready_i[0]_i_1_n_0 ;
  wire \s_axis_tready_i[1]_i_1_n_0 ;
  wire \s_axis_tready_i[2]_i_1_n_0 ;
  wire \s_axis_tready_i[3]_i_1_n_0 ;
  wire [3:0]s_axis_tvalid;
  wire [3:0]stream_mode;

  assign s_axi_rresp[1] = \<const0> ;
  assign s_axi_rresp[0] = \<const0> ;
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT3 #(
    .INIT(8'h15)) 
    \FSM_sequential_rstate[0]_i_1 
       (.I0(rstate[0]),
        .I1(s_axi_rready),
        .I2(rstate[1]),
        .O(rstate__0[0]));
  LUT4 #(
    .INIT(16'hFE5E)) 
    \FSM_sequential_rstate[1]_i_1 
       (.I0(rstate[0]),
        .I1(s_axi_arvalid),
        .I2(rstate[1]),
        .I3(s_axi_rready),
        .O(\FSM_sequential_rstate[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT3 #(
    .INIT(8'h26)) 
    \FSM_sequential_rstate[1]_i_2 
       (.I0(rstate[0]),
        .I1(rstate[1]),
        .I2(s_axi_rready),
        .O(rstate__0[1]));
  (* FSM_ENCODED_STATES = "decode_state:01,data_state:10,resp_state:11,addr_state:00" *) 
  FDRE \FSM_sequential_rstate_reg[0] 
       (.C(aclk),
        .CE(\FSM_sequential_rstate[1]_i_1_n_0 ),
        .D(rstate__0[0]),
        .Q(rstate[0]),
        .R(s_axi_arready_i_i_1_n_0));
  (* FSM_ENCODED_STATES = "decode_state:01,data_state:10,resp_state:11,addr_state:00" *) 
  FDRE \FSM_sequential_rstate_reg[1] 
       (.C(aclk),
        .CE(\FSM_sequential_rstate[1]_i_1_n_0 ),
        .D(rstate__0[1]),
        .Q(rstate[1]),
        .R(s_axi_arready_i_i_1_n_0));
  GND GND
       (.G(\<const0> ));
  LUT3 #(
    .INIT(8'h02)) 
    \addr[3]_i_1 
       (.I0(s_axi_arvalid),
        .I1(rstate[0]),
        .I2(rstate[1]),
        .O(addr));
  FDRE #(
    .INIT(1'b0)) 
    \addr_reg[2] 
       (.C(aclk),
        .CE(addr),
        .D(s_axi_araddr[2]),
        .Q(p_0_in[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \addr_reg[3] 
       (.C(aclk),
        .CE(addr),
        .D(s_axi_araddr[3]),
        .Q(p_0_in[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    aresetn_d_reg
       (.C(aclk),
        .CE(1'b1),
        .D(aresetn),
        .Q(aresetn_d),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h000B)) 
    \reg_enable[0]_i_1 
       (.I0(s_axis_tvalid[0]),
        .I1(stream_mode[0]),
        .I2(p_0_in[0]),
        .I3(p_0_in[1]),
        .O(reg_enable[0]));
  LUT4 #(
    .INIT(16'h4500)) 
    \reg_enable[1]_i_1 
       (.I0(p_0_in[1]),
        .I1(s_axis_tvalid[1]),
        .I2(stream_mode[1]),
        .I3(p_0_in[0]),
        .O(reg_enable[1]));
  LUT4 #(
    .INIT(16'h4500)) 
    \reg_enable[2]_i_1 
       (.I0(p_0_in[0]),
        .I1(s_axis_tvalid[2]),
        .I2(stream_mode[2]),
        .I3(p_0_in[1]),
        .O(p_3_out[2]));
  LUT4 #(
    .INIT(16'h8088)) 
    \reg_enable[3]_i_1 
       (.I0(p_0_in[1]),
        .I1(p_0_in[0]),
        .I2(s_axis_tvalid[3]),
        .I3(stream_mode[3]),
        .O(p_3_out[3]));
  FDRE #(
    .INIT(1'b0)) 
    \reg_enable_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(reg_enable[0]),
        .Q(\reg_enable_reg_n_0_[0] ),
        .R(s_axi_arready_i_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \reg_enable_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(reg_enable[1]),
        .Q(p_2_in),
        .R(s_axi_arready_i_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \reg_enable_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_3_out[2]),
        .Q(p_4_in),
        .R(s_axi_arready_i_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \reg_enable_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_3_out[3]),
        .Q(\reg_enable_reg_n_0_[3] ),
        .R(s_axi_arready_i_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    s_axi_arready_i_i_1
       (.I0(aresetn_d),
        .O(s_axi_arready_i_i_1_n_0));
  LUT4 #(
    .INIT(16'hF444)) 
    s_axi_arready_i_i_2
       (.I0(s_axi_arvalid),
        .I1(s_axi_arready),
        .I2(s_axi_rready),
        .I3(rstate[1]),
        .O(s_axi_arready_i_i_2_n_0));
  FDSE s_axi_arready_i_reg
       (.C(aclk),
        .CE(1'b1),
        .D(s_axi_arready_i_i_2_n_0),
        .Q(s_axi_arready),
        .S(s_axi_arready_i_i_1_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[0]_i_1 
       (.I0(s_axis_tdata[96]),
        .I1(s_axis_tdata[32]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[64]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[0]),
        .O(p_0_in__0[0]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[10]_i_1 
       (.I0(s_axis_tdata[106]),
        .I1(s_axis_tdata[42]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[74]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[10]),
        .O(p_0_in__0[10]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[11]_i_1 
       (.I0(s_axis_tdata[107]),
        .I1(s_axis_tdata[43]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[75]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[11]),
        .O(p_0_in__0[11]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[12]_i_1 
       (.I0(s_axis_tdata[108]),
        .I1(s_axis_tdata[44]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[76]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[12]),
        .O(p_0_in__0[12]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[13]_i_1 
       (.I0(s_axis_tdata[109]),
        .I1(s_axis_tdata[45]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[77]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[13]),
        .O(p_0_in__0[13]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[14]_i_1 
       (.I0(s_axis_tdata[110]),
        .I1(s_axis_tdata[46]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[78]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[14]),
        .O(p_0_in__0[14]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[15]_i_1 
       (.I0(s_axis_tdata[111]),
        .I1(s_axis_tdata[47]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[79]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[15]),
        .O(p_0_in__0[15]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[16]_i_1 
       (.I0(s_axis_tdata[112]),
        .I1(s_axis_tdata[48]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[80]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[16]),
        .O(p_0_in__0[16]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[17]_i_1 
       (.I0(s_axis_tdata[113]),
        .I1(s_axis_tdata[49]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[81]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[17]),
        .O(p_0_in__0[17]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[18]_i_1 
       (.I0(s_axis_tdata[114]),
        .I1(s_axis_tdata[50]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[82]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[18]),
        .O(p_0_in__0[18]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[19]_i_1 
       (.I0(s_axis_tdata[115]),
        .I1(s_axis_tdata[51]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[83]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[19]),
        .O(p_0_in__0[19]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[1]_i_1 
       (.I0(s_axis_tdata[97]),
        .I1(s_axis_tdata[33]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[65]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[1]),
        .O(p_0_in__0[1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[20]_i_1 
       (.I0(s_axis_tdata[116]),
        .I1(s_axis_tdata[52]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[84]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[20]),
        .O(p_0_in__0[20]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[21]_i_1 
       (.I0(s_axis_tdata[117]),
        .I1(s_axis_tdata[53]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[85]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[21]),
        .O(p_0_in__0[21]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[22]_i_1 
       (.I0(s_axis_tdata[118]),
        .I1(s_axis_tdata[54]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[86]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[22]),
        .O(p_0_in__0[22]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[23]_i_1 
       (.I0(s_axis_tdata[119]),
        .I1(s_axis_tdata[55]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[87]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[23]),
        .O(p_0_in__0[23]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[24]_i_1 
       (.I0(s_axis_tdata[120]),
        .I1(s_axis_tdata[56]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[88]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[24]),
        .O(p_0_in__0[24]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[25]_i_1 
       (.I0(s_axis_tdata[121]),
        .I1(s_axis_tdata[57]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[89]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[25]),
        .O(p_0_in__0[25]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[26]_i_1 
       (.I0(s_axis_tdata[122]),
        .I1(s_axis_tdata[58]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[90]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[26]),
        .O(p_0_in__0[26]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[27]_i_1 
       (.I0(s_axis_tdata[123]),
        .I1(s_axis_tdata[59]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[91]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[27]),
        .O(p_0_in__0[27]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[28]_i_1 
       (.I0(s_axis_tdata[124]),
        .I1(s_axis_tdata[60]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[92]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[28]),
        .O(p_0_in__0[28]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[29]_i_1 
       (.I0(s_axis_tdata[125]),
        .I1(s_axis_tdata[61]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[93]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[29]),
        .O(p_0_in__0[29]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[2]_i_1 
       (.I0(s_axis_tdata[98]),
        .I1(s_axis_tdata[34]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[66]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[2]),
        .O(p_0_in__0[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[30]_i_1 
       (.I0(s_axis_tdata[126]),
        .I1(s_axis_tdata[62]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[94]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[30]),
        .O(p_0_in__0[30]));
  LUT2 #(
    .INIT(4'h2)) 
    \s_axi_rdata[31]_i_1 
       (.I0(rstate[1]),
        .I1(rstate[0]),
        .O(\s_axi_rdata[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[31]_i_2 
       (.I0(s_axis_tdata[127]),
        .I1(s_axis_tdata[63]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[95]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[31]),
        .O(p_0_in__0[31]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[3]_i_1 
       (.I0(s_axis_tdata[99]),
        .I1(s_axis_tdata[35]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[67]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[3]),
        .O(p_0_in__0[3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[4]_i_1 
       (.I0(s_axis_tdata[100]),
        .I1(s_axis_tdata[36]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[68]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[4]),
        .O(p_0_in__0[4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[5]_i_1 
       (.I0(s_axis_tdata[101]),
        .I1(s_axis_tdata[37]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[69]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[5]),
        .O(p_0_in__0[5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[6]_i_1 
       (.I0(s_axis_tdata[102]),
        .I1(s_axis_tdata[38]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[70]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[6]),
        .O(p_0_in__0[6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[7]_i_1 
       (.I0(s_axis_tdata[103]),
        .I1(s_axis_tdata[39]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[71]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[7]),
        .O(p_0_in__0[7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[8]_i_1 
       (.I0(s_axis_tdata[104]),
        .I1(s_axis_tdata[40]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[72]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[8]),
        .O(p_0_in__0[8]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[9]_i_1 
       (.I0(s_axis_tdata[105]),
        .I1(s_axis_tdata[41]),
        .I2(p_0_in[0]),
        .I3(s_axis_tdata[73]),
        .I4(p_0_in[1]),
        .I5(s_axis_tdata[9]),
        .O(p_0_in__0[9]));
  FDRE \s_axi_rdata_reg[0] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[0]),
        .Q(s_axi_rdata[0]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[10] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[10]),
        .Q(s_axi_rdata[10]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[11] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[11]),
        .Q(s_axi_rdata[11]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[12] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[12]),
        .Q(s_axi_rdata[12]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[13] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[13]),
        .Q(s_axi_rdata[13]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[14] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[14]),
        .Q(s_axi_rdata[14]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[15] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[15]),
        .Q(s_axi_rdata[15]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[16] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[16]),
        .Q(s_axi_rdata[16]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[17] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[17]),
        .Q(s_axi_rdata[17]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[18] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[18]),
        .Q(s_axi_rdata[18]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[19] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[19]),
        .Q(s_axi_rdata[19]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[1] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[1]),
        .Q(s_axi_rdata[1]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[20] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[20]),
        .Q(s_axi_rdata[20]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[21] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[21]),
        .Q(s_axi_rdata[21]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[22] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[22]),
        .Q(s_axi_rdata[22]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[23] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[23]),
        .Q(s_axi_rdata[23]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[24] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[24]),
        .Q(s_axi_rdata[24]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[25] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[25]),
        .Q(s_axi_rdata[25]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[26] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[26]),
        .Q(s_axi_rdata[26]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[27] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[27]),
        .Q(s_axi_rdata[27]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[28] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[28]),
        .Q(s_axi_rdata[28]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[29] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[29]),
        .Q(s_axi_rdata[29]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[2] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[2]),
        .Q(s_axi_rdata[2]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[30] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[30]),
        .Q(s_axi_rdata[30]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[31] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[31]),
        .Q(s_axi_rdata[31]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[3] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[3]),
        .Q(s_axi_rdata[3]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[4] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[4]),
        .Q(s_axi_rdata[4]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[5] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[5]),
        .Q(s_axi_rdata[5]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[6] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[6]),
        .Q(s_axi_rdata[6]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[7] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[7]),
        .Q(s_axi_rdata[7]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[8] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[8]),
        .Q(s_axi_rdata[8]),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[9] 
       (.C(aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(p_0_in__0[9]),
        .Q(s_axi_rdata[9]),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h4F44)) 
    s_axi_rvalid_i_i_1
       (.I0(s_axi_rready),
        .I1(s_axi_rvalid),
        .I2(rstate[0]),
        .I3(rstate[1]),
        .O(s_axi_rvalid_i_i_1_n_0));
  FDRE s_axi_rvalid_i_reg
       (.C(aclk),
        .CE(1'b1),
        .D(s_axi_rvalid_i_i_1_n_0),
        .Q(s_axi_rvalid),
        .R(s_axi_arready_i_i_1_n_0));
  LUT6 #(
    .INIT(64'h5D5DFF5D5D5D5D5D)) 
    \s_axis_tready_i[0]_i_1 
       (.I0(stream_mode[0]),
        .I1(s_axis_tready[0]),
        .I2(s_axis_tvalid[0]),
        .I3(rstate[1]),
        .I4(rstate[0]),
        .I5(\reg_enable_reg_n_0_[0] ),
        .O(\s_axis_tready_i[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5D5DFF5D5D5D5D5D)) 
    \s_axis_tready_i[1]_i_1 
       (.I0(stream_mode[1]),
        .I1(s_axis_tready[1]),
        .I2(s_axis_tvalid[1]),
        .I3(rstate[1]),
        .I4(rstate[0]),
        .I5(p_2_in),
        .O(\s_axis_tready_i[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5D5DFF5D5D5D5D5D)) 
    \s_axis_tready_i[2]_i_1 
       (.I0(stream_mode[2]),
        .I1(s_axis_tready[2]),
        .I2(s_axis_tvalid[2]),
        .I3(rstate[1]),
        .I4(rstate[0]),
        .I5(p_4_in),
        .O(\s_axis_tready_i[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5D5DFF5D5D5D5D5D)) 
    \s_axis_tready_i[3]_i_1 
       (.I0(stream_mode[3]),
        .I1(s_axis_tready[3]),
        .I2(s_axis_tvalid[3]),
        .I3(rstate[1]),
        .I4(rstate[0]),
        .I5(\reg_enable_reg_n_0_[3] ),
        .O(\s_axis_tready_i[3]_i_1_n_0 ));
  FDRE \s_axis_tready_i_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\s_axis_tready_i[0]_i_1_n_0 ),
        .Q(s_axis_tready[0]),
        .R(s_axi_arready_i_i_1_n_0));
  FDRE \s_axis_tready_i_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\s_axis_tready_i[1]_i_1_n_0 ),
        .Q(s_axis_tready[1]),
        .R(s_axi_arready_i_i_1_n_0));
  FDRE \s_axis_tready_i_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\s_axis_tready_i[2]_i_1_n_0 ),
        .Q(s_axis_tready[2]),
        .R(s_axi_arready_i_i_1_n_0));
  FDRE \s_axis_tready_i_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\s_axis_tready_i[3]_i_1_n_0 ),
        .Q(s_axis_tready[3]),
        .R(s_axi_arready_i_i_1_n_0));
endmodule

(* ORIG_REF_NAME = "dfe_reg_sync_transfer_xpm" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm
   (E,
    m_axis_tready,
    p_0_in,
    \dest_hsdata_ff_reg[0] ,
    D,
    \dest_hsdata_ff_reg[15] ,
    s_axi_ctrl_aclk,
    m_axis_tdata,
    dfe_aclk,
    s_axi_ctrl_aresetn_d,
    m_axis_tvalid);
  output [0:0]E;
  output [0:0]m_axis_tready;
  output p_0_in;
  output \dest_hsdata_ff_reg[0] ;
  output [14:0]D;
  output [14:0]\dest_hsdata_ff_reg[15] ;
  input s_axi_ctrl_aclk;
  input [31:0]m_axis_tdata;
  input dfe_aclk;
  input s_axi_ctrl_aresetn_d;
  input [0:0]m_axis_tvalid;

  wire [14:0]D;
  wire [0:0]E;
  wire [31:0]ctrl2_tdata;
  wire \dest_hsdata_ff_reg[0] ;
  wire [14:0]\dest_hsdata_ff_reg[15] ;
  wire dfe_aclk;
  wire [31:0]m_axis_tdata;
  wire [0:0]m_axis_tready;
  wire [0:0]m_axis_tvalid;
  wire p_0_in;
  wire \q_gain[10]_i_2__2_n_0 ;
  wire \q_gain[13]_i_2__2_n_0 ;
  wire \q_gain[15]_i_2__2_n_0 ;
  wire \q_gain[4]_i_2__2_n_0 ;
  wire \q_gain[5]_i_2__2_n_0 ;
  wire \q_gain[8]_i_2__2_n_0 ;
  wire \q_gain[9]_i_2__2_n_0 ;
  wire s_axi_ctrl_aclk;
  wire s_axi_ctrl_aresetn_d;
  wire s_axis_tready_i_1__2_n_0;
  wire src_rcv;
  wire src_send_i_1__2_n_0;
  wire src_send_reg_n_0;

  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[0]_i_1__2 
       (.I0(ctrl2_tdata[0]),
        .I1(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[0] ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[10]_i_1__2 
       (.I0(ctrl2_tdata[10]),
        .I1(ctrl2_tdata[31]),
        .O(D[9]));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[11]_i_1__2 
       (.I0(ctrl2_tdata[11]),
        .I1(ctrl2_tdata[31]),
        .O(D[10]));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[12]_i_1__2 
       (.I0(ctrl2_tdata[12]),
        .I1(ctrl2_tdata[31]),
        .O(D[11]));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \i_gain[13]_i_1__2 
       (.I0(ctrl2_tdata[31]),
        .I1(ctrl2_tdata[13]),
        .O(D[12]));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[14]_i_1__2 
       (.I0(ctrl2_tdata[14]),
        .I1(ctrl2_tdata[31]),
        .O(D[13]));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[15]_i_1__1 
       (.I0(ctrl2_tdata[15]),
        .I1(ctrl2_tdata[31]),
        .O(D[14]));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[1]_i_1__2 
       (.I0(ctrl2_tdata[1]),
        .I1(ctrl2_tdata[31]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[2]_i_1__2 
       (.I0(ctrl2_tdata[2]),
        .I1(ctrl2_tdata[31]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[3]_i_1__2 
       (.I0(ctrl2_tdata[3]),
        .I1(ctrl2_tdata[31]),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[4]_i_1__2 
       (.I0(ctrl2_tdata[4]),
        .I1(ctrl2_tdata[31]),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[5]_i_1__2 
       (.I0(ctrl2_tdata[5]),
        .I1(ctrl2_tdata[31]),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[6]_i_1__2 
       (.I0(ctrl2_tdata[6]),
        .I1(ctrl2_tdata[31]),
        .O(D[5]));
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[7]_i_1__2 
       (.I0(ctrl2_tdata[7]),
        .I1(ctrl2_tdata[31]),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[8]_i_1__2 
       (.I0(ctrl2_tdata[8]),
        .I1(ctrl2_tdata[31]),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[9]_i_1__2 
       (.I0(ctrl2_tdata[9]),
        .I1(ctrl2_tdata[31]),
        .O(D[8]));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[10]_i_1__2 
       (.I0(ctrl2_tdata[10]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[10]_i_2__2_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [9]));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT5 #(
    .INIT(32'h00000010)) 
    \q_gain[10]_i_2__2 
       (.I0(ctrl2_tdata[8]),
        .I1(ctrl2_tdata[6]),
        .I2(\q_gain[8]_i_2__2_n_0 ),
        .I3(ctrl2_tdata[7]),
        .I4(ctrl2_tdata[9]),
        .O(\q_gain[10]_i_2__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[11]_i_1__2 
       (.I0(ctrl2_tdata[11]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[13]_i_2__2_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [10]));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT5 #(
    .INIT(32'h000066A6)) 
    \q_gain[12]_i_1__2 
       (.I0(ctrl2_tdata[12]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[13]_i_2__2_n_0 ),
        .I3(ctrl2_tdata[11]),
        .I4(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [11]));
  LUT6 #(
    .INIT(64'hBEBEBEBEBEEEBEBE)) 
    \q_gain[13]_i_1__2 
       (.I0(ctrl2_tdata[31]),
        .I1(ctrl2_tdata[13]),
        .I2(ctrl2_tdata[30]),
        .I3(ctrl2_tdata[11]),
        .I4(\q_gain[13]_i_2__2_n_0 ),
        .I5(ctrl2_tdata[12]),
        .O(\dest_hsdata_ff_reg[15] [12]));
  LUT6 #(
    .INIT(64'h0000000000000010)) 
    \q_gain[13]_i_2__2 
       (.I0(ctrl2_tdata[9]),
        .I1(ctrl2_tdata[7]),
        .I2(\q_gain[8]_i_2__2_n_0 ),
        .I3(ctrl2_tdata[6]),
        .I4(ctrl2_tdata[8]),
        .I5(ctrl2_tdata[10]),
        .O(\q_gain[13]_i_2__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[14]_i_1__2 
       (.I0(ctrl2_tdata[14]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[15]_i_2__2_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [13]));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT5 #(
    .INIT(32'h000066A6)) 
    \q_gain[15]_i_1__2 
       (.I0(ctrl2_tdata[15]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[15]_i_2__2_n_0 ),
        .I3(ctrl2_tdata[14]),
        .I4(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [14]));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \q_gain[15]_i_2__2 
       (.I0(ctrl2_tdata[12]),
        .I1(\q_gain[13]_i_2__2_n_0 ),
        .I2(ctrl2_tdata[11]),
        .I3(ctrl2_tdata[13]),
        .O(\q_gain[15]_i_2__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT4 #(
    .INIT(16'h006A)) 
    \q_gain[1]_i_1__2 
       (.I0(ctrl2_tdata[1]),
        .I1(ctrl2_tdata[30]),
        .I2(ctrl2_tdata[0]),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [0]));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT5 #(
    .INIT(32'h0000666A)) 
    \q_gain[2]_i_1__2 
       (.I0(ctrl2_tdata[2]),
        .I1(ctrl2_tdata[30]),
        .I2(ctrl2_tdata[1]),
        .I3(ctrl2_tdata[0]),
        .I4(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [1]));
  LUT6 #(
    .INIT(64'h000000006666666A)) 
    \q_gain[3]_i_1__2 
       (.I0(ctrl2_tdata[3]),
        .I1(ctrl2_tdata[30]),
        .I2(ctrl2_tdata[0]),
        .I3(ctrl2_tdata[1]),
        .I4(ctrl2_tdata[2]),
        .I5(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [2]));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[4]_i_1__2 
       (.I0(ctrl2_tdata[4]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[4]_i_2__2_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [3]));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    \q_gain[4]_i_2__2 
       (.I0(ctrl2_tdata[2]),
        .I1(ctrl2_tdata[1]),
        .I2(ctrl2_tdata[0]),
        .I3(ctrl2_tdata[3]),
        .O(\q_gain[4]_i_2__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[5]_i_1__2 
       (.I0(ctrl2_tdata[5]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[5]_i_2__2_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [4]));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \q_gain[5]_i_2__2 
       (.I0(ctrl2_tdata[3]),
        .I1(ctrl2_tdata[0]),
        .I2(ctrl2_tdata[1]),
        .I3(ctrl2_tdata[2]),
        .I4(ctrl2_tdata[4]),
        .O(\q_gain[5]_i_2__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[6]_i_1__2 
       (.I0(ctrl2_tdata[6]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[8]_i_2__2_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [5]));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT5 #(
    .INIT(32'h000066A6)) 
    \q_gain[7]_i_1__2 
       (.I0(ctrl2_tdata[7]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[8]_i_2__2_n_0 ),
        .I3(ctrl2_tdata[6]),
        .I4(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [6]));
  LUT6 #(
    .INIT(64'h0000000066666A66)) 
    \q_gain[8]_i_1__2 
       (.I0(ctrl2_tdata[8]),
        .I1(ctrl2_tdata[30]),
        .I2(ctrl2_tdata[6]),
        .I3(\q_gain[8]_i_2__2_n_0 ),
        .I4(ctrl2_tdata[7]),
        .I5(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [7]));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \q_gain[8]_i_2__2 
       (.I0(ctrl2_tdata[4]),
        .I1(ctrl2_tdata[2]),
        .I2(ctrl2_tdata[1]),
        .I3(ctrl2_tdata[0]),
        .I4(ctrl2_tdata[3]),
        .I5(ctrl2_tdata[5]),
        .O(\q_gain[8]_i_2__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[9]_i_1__2 
       (.I0(ctrl2_tdata[9]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[9]_i_2__2_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [8]));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \q_gain[9]_i_2__2 
       (.I0(ctrl2_tdata[7]),
        .I1(\q_gain[8]_i_2__2_n_0 ),
        .I2(ctrl2_tdata[6]),
        .I3(ctrl2_tdata[8]),
        .O(\q_gain[9]_i_2__2_n_0 ));
  LUT4 #(
    .INIT(16'h0002)) 
    s_axis_tready_i_1__2
       (.I0(s_axi_ctrl_aresetn_d),
        .I1(src_rcv),
        .I2(src_send_reg_n_0),
        .I3(m_axis_tvalid),
        .O(s_axis_tready_i_1__2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    s_axis_tready_reg
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(s_axis_tready_i_1__2_n_0),
        .Q(m_axis_tready),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    src_send_i_1
       (.I0(s_axi_ctrl_aresetn_d),
        .O(p_0_in));
  LUT3 #(
    .INIT(8'h0E)) 
    src_send_i_1__2
       (.I0(m_axis_tvalid),
        .I1(src_send_reg_n_0),
        .I2(src_rcv),
        .O(src_send_i_1__2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    src_send_reg
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(src_send_i_1__2_n_0),
        .Q(src_send_reg_n_0),
        .R(p_0_in));
  (* DEST_EXT_HSK = "0" *) 
  (* DEST_SYNC_FF = "2" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* SRC_SYNC_FF = "2" *) 
  (* VERSION = "0" *) 
  (* WIDTH = "32" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake xpm_cdc_handshake_inst
       (.dest_ack(1'b0),
        .dest_clk(dfe_aclk),
        .dest_out(ctrl2_tdata),
        .dest_req(E),
        .src_clk(s_axi_ctrl_aclk),
        .src_in(m_axis_tdata),
        .src_rcv(src_rcv),
        .src_send(src_send_reg_n_0));
endmodule

(* ORIG_REF_NAME = "dfe_reg_sync_transfer_xpm" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__1
   (E,
    m_axis_tready,
    p_1_in,
    D,
    s_axi_ctrl_aclk,
    m_axis_tdata,
    dfe_aclk,
    p_0_in,
    s_axi_ctrl_aresetn_d,
    m_axis_tvalid);
  output [0:0]E;
  output [0:0]m_axis_tready;
  output [15:0]p_1_in;
  output [14:0]D;
  input s_axi_ctrl_aclk;
  input [31:0]m_axis_tdata;
  input dfe_aclk;
  input p_0_in;
  input s_axi_ctrl_aresetn_d;
  input [0:0]m_axis_tvalid;

  wire [14:0]D;
  wire [0:0]E;
  wire [31:0]ctrl2_tdata;
  wire dfe_aclk;
  wire [31:0]m_axis_tdata;
  wire [0:0]m_axis_tready;
  wire [0:0]m_axis_tvalid;
  wire p_0_in;
  wire [15:0]p_1_in;
  wire \q_gain[10]_i_2_n_0 ;
  wire \q_gain[13]_i_2_n_0 ;
  wire \q_gain[15]_i_2_n_0 ;
  wire \q_gain[4]_i_2_n_0 ;
  wire \q_gain[5]_i_2_n_0 ;
  wire \q_gain[8]_i_2_n_0 ;
  wire \q_gain[9]_i_2_n_0 ;
  wire s_axi_ctrl_aclk;
  wire s_axi_ctrl_aresetn_d;
  wire s_axis_tready_i_1_n_0;
  wire src_rcv;
  wire src_send_i_2_n_0;
  wire src_send_reg_n_0;

  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[0]_i_1 
       (.I0(ctrl2_tdata[0]),
        .I1(ctrl2_tdata[31]),
        .O(p_1_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[10]_i_1 
       (.I0(ctrl2_tdata[10]),
        .I1(ctrl2_tdata[31]),
        .O(p_1_in[10]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[11]_i_1 
       (.I0(ctrl2_tdata[11]),
        .I1(ctrl2_tdata[31]),
        .O(p_1_in[11]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[12]_i_1 
       (.I0(ctrl2_tdata[12]),
        .I1(ctrl2_tdata[31]),
        .O(p_1_in[12]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \i_gain[13]_i_1 
       (.I0(ctrl2_tdata[31]),
        .I1(ctrl2_tdata[13]),
        .O(p_1_in[13]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[14]_i_1 
       (.I0(ctrl2_tdata[14]),
        .I1(ctrl2_tdata[31]),
        .O(p_1_in[14]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[15]_i_2 
       (.I0(ctrl2_tdata[15]),
        .I1(ctrl2_tdata[31]),
        .O(p_1_in[15]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[1]_i_1 
       (.I0(ctrl2_tdata[1]),
        .I1(ctrl2_tdata[31]),
        .O(p_1_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[2]_i_1 
       (.I0(ctrl2_tdata[2]),
        .I1(ctrl2_tdata[31]),
        .O(p_1_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[3]_i_1 
       (.I0(ctrl2_tdata[3]),
        .I1(ctrl2_tdata[31]),
        .O(p_1_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[4]_i_1 
       (.I0(ctrl2_tdata[4]),
        .I1(ctrl2_tdata[31]),
        .O(p_1_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[5]_i_1 
       (.I0(ctrl2_tdata[5]),
        .I1(ctrl2_tdata[31]),
        .O(p_1_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[6]_i_1 
       (.I0(ctrl2_tdata[6]),
        .I1(ctrl2_tdata[31]),
        .O(p_1_in[6]));
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[7]_i_1 
       (.I0(ctrl2_tdata[7]),
        .I1(ctrl2_tdata[31]),
        .O(p_1_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[8]_i_1 
       (.I0(ctrl2_tdata[8]),
        .I1(ctrl2_tdata[31]),
        .O(p_1_in[8]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[9]_i_1 
       (.I0(ctrl2_tdata[9]),
        .I1(ctrl2_tdata[31]),
        .O(p_1_in[9]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[10]_i_1 
       (.I0(ctrl2_tdata[10]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[10]_i_2_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(D[9]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00000010)) 
    \q_gain[10]_i_2 
       (.I0(ctrl2_tdata[8]),
        .I1(ctrl2_tdata[6]),
        .I2(\q_gain[8]_i_2_n_0 ),
        .I3(ctrl2_tdata[7]),
        .I4(ctrl2_tdata[9]),
        .O(\q_gain[10]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[11]_i_1 
       (.I0(ctrl2_tdata[11]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[13]_i_2_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(D[10]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h000066A6)) 
    \q_gain[12]_i_1 
       (.I0(ctrl2_tdata[12]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[13]_i_2_n_0 ),
        .I3(ctrl2_tdata[11]),
        .I4(ctrl2_tdata[31]),
        .O(D[11]));
  LUT6 #(
    .INIT(64'hBEBEBEBEBEEEBEBE)) 
    \q_gain[13]_i_1 
       (.I0(ctrl2_tdata[31]),
        .I1(ctrl2_tdata[13]),
        .I2(ctrl2_tdata[30]),
        .I3(ctrl2_tdata[11]),
        .I4(\q_gain[13]_i_2_n_0 ),
        .I5(ctrl2_tdata[12]),
        .O(D[12]));
  LUT6 #(
    .INIT(64'h0000000000000010)) 
    \q_gain[13]_i_2 
       (.I0(ctrl2_tdata[9]),
        .I1(ctrl2_tdata[7]),
        .I2(\q_gain[8]_i_2_n_0 ),
        .I3(ctrl2_tdata[6]),
        .I4(ctrl2_tdata[8]),
        .I5(ctrl2_tdata[10]),
        .O(\q_gain[13]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[14]_i_1 
       (.I0(ctrl2_tdata[14]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[15]_i_2_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(D[13]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h000066A6)) 
    \q_gain[15]_i_1 
       (.I0(ctrl2_tdata[15]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[15]_i_2_n_0 ),
        .I3(ctrl2_tdata[14]),
        .I4(ctrl2_tdata[31]),
        .O(D[14]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \q_gain[15]_i_2 
       (.I0(ctrl2_tdata[12]),
        .I1(\q_gain[13]_i_2_n_0 ),
        .I2(ctrl2_tdata[11]),
        .I3(ctrl2_tdata[13]),
        .O(\q_gain[15]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h006A)) 
    \q_gain[1]_i_1 
       (.I0(ctrl2_tdata[1]),
        .I1(ctrl2_tdata[30]),
        .I2(ctrl2_tdata[0]),
        .I3(ctrl2_tdata[31]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h0000666A)) 
    \q_gain[2]_i_1 
       (.I0(ctrl2_tdata[2]),
        .I1(ctrl2_tdata[30]),
        .I2(ctrl2_tdata[1]),
        .I3(ctrl2_tdata[0]),
        .I4(ctrl2_tdata[31]),
        .O(D[1]));
  LUT6 #(
    .INIT(64'h000000006666666A)) 
    \q_gain[3]_i_1 
       (.I0(ctrl2_tdata[3]),
        .I1(ctrl2_tdata[30]),
        .I2(ctrl2_tdata[0]),
        .I3(ctrl2_tdata[1]),
        .I4(ctrl2_tdata[2]),
        .I5(ctrl2_tdata[31]),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[4]_i_1 
       (.I0(ctrl2_tdata[4]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[4]_i_2_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    \q_gain[4]_i_2 
       (.I0(ctrl2_tdata[2]),
        .I1(ctrl2_tdata[1]),
        .I2(ctrl2_tdata[0]),
        .I3(ctrl2_tdata[3]),
        .O(\q_gain[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[5]_i_1 
       (.I0(ctrl2_tdata[5]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[5]_i_2_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \q_gain[5]_i_2 
       (.I0(ctrl2_tdata[3]),
        .I1(ctrl2_tdata[0]),
        .I2(ctrl2_tdata[1]),
        .I3(ctrl2_tdata[2]),
        .I4(ctrl2_tdata[4]),
        .O(\q_gain[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[6]_i_1 
       (.I0(ctrl2_tdata[6]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[8]_i_2_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h000066A6)) 
    \q_gain[7]_i_1 
       (.I0(ctrl2_tdata[7]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[8]_i_2_n_0 ),
        .I3(ctrl2_tdata[6]),
        .I4(ctrl2_tdata[31]),
        .O(D[6]));
  LUT6 #(
    .INIT(64'h0000000066666A66)) 
    \q_gain[8]_i_1 
       (.I0(ctrl2_tdata[8]),
        .I1(ctrl2_tdata[30]),
        .I2(ctrl2_tdata[6]),
        .I3(\q_gain[8]_i_2_n_0 ),
        .I4(ctrl2_tdata[7]),
        .I5(ctrl2_tdata[31]),
        .O(D[7]));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \q_gain[8]_i_2 
       (.I0(ctrl2_tdata[4]),
        .I1(ctrl2_tdata[2]),
        .I2(ctrl2_tdata[1]),
        .I3(ctrl2_tdata[0]),
        .I4(ctrl2_tdata[3]),
        .I5(ctrl2_tdata[5]),
        .O(\q_gain[8]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[9]_i_1 
       (.I0(ctrl2_tdata[9]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[9]_i_2_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(D[8]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \q_gain[9]_i_2 
       (.I0(ctrl2_tdata[7]),
        .I1(\q_gain[8]_i_2_n_0 ),
        .I2(ctrl2_tdata[6]),
        .I3(ctrl2_tdata[8]),
        .O(\q_gain[9]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0002)) 
    s_axis_tready_i_1
       (.I0(s_axi_ctrl_aresetn_d),
        .I1(src_rcv),
        .I2(src_send_reg_n_0),
        .I3(m_axis_tvalid),
        .O(s_axis_tready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    s_axis_tready_reg
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(s_axis_tready_i_1_n_0),
        .Q(m_axis_tready),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h0E)) 
    src_send_i_2
       (.I0(m_axis_tvalid),
        .I1(src_send_reg_n_0),
        .I2(src_rcv),
        .O(src_send_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    src_send_reg
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(src_send_i_2_n_0),
        .Q(src_send_reg_n_0),
        .R(p_0_in));
  (* DEST_EXT_HSK = "0" *) 
  (* DEST_SYNC_FF = "2" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* SRC_SYNC_FF = "2" *) 
  (* VERSION = "0" *) 
  (* WIDTH = "32" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__1 xpm_cdc_handshake_inst
       (.dest_ack(1'b0),
        .dest_clk(dfe_aclk),
        .dest_out(ctrl2_tdata),
        .dest_req(E),
        .src_clk(s_axi_ctrl_aclk),
        .src_in(m_axis_tdata),
        .src_rcv(src_rcv),
        .src_send(src_send_reg_n_0));
endmodule

(* ORIG_REF_NAME = "dfe_reg_sync_transfer_xpm" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__2
   (E,
    m_axis_tready,
    \dest_hsdata_ff_reg[0] ,
    D,
    \dest_hsdata_ff_reg[15] ,
    s_axi_ctrl_aclk,
    m_axis_tdata,
    dfe_aclk,
    p_0_in,
    s_axi_ctrl_aresetn_d,
    m_axis_tvalid);
  output [0:0]E;
  output [0:0]m_axis_tready;
  output \dest_hsdata_ff_reg[0] ;
  output [14:0]D;
  output [14:0]\dest_hsdata_ff_reg[15] ;
  input s_axi_ctrl_aclk;
  input [31:0]m_axis_tdata;
  input dfe_aclk;
  input p_0_in;
  input s_axi_ctrl_aresetn_d;
  input [0:0]m_axis_tvalid;

  wire [14:0]D;
  wire [0:0]E;
  wire [31:0]ctrl2_tdata;
  wire \dest_hsdata_ff_reg[0] ;
  wire [14:0]\dest_hsdata_ff_reg[15] ;
  wire dfe_aclk;
  wire [31:0]m_axis_tdata;
  wire [0:0]m_axis_tready;
  wire [0:0]m_axis_tvalid;
  wire p_0_in;
  wire \q_gain[10]_i_2__0_n_0 ;
  wire \q_gain[13]_i_2__0_n_0 ;
  wire \q_gain[15]_i_2__0_n_0 ;
  wire \q_gain[4]_i_2__0_n_0 ;
  wire \q_gain[5]_i_2__0_n_0 ;
  wire \q_gain[8]_i_2__0_n_0 ;
  wire \q_gain[9]_i_2__0_n_0 ;
  wire s_axi_ctrl_aclk;
  wire s_axi_ctrl_aresetn_d;
  wire s_axis_tready_i_1__0_n_0;
  wire src_rcv;
  wire src_send_i_1__0_n_0;
  wire src_send_reg_n_0;

  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[0]_i_1__0 
       (.I0(ctrl2_tdata[0]),
        .I1(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[0] ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[10]_i_1__0 
       (.I0(ctrl2_tdata[10]),
        .I1(ctrl2_tdata[31]),
        .O(D[9]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[11]_i_1__0 
       (.I0(ctrl2_tdata[11]),
        .I1(ctrl2_tdata[31]),
        .O(D[10]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[12]_i_1__0 
       (.I0(ctrl2_tdata[12]),
        .I1(ctrl2_tdata[31]),
        .O(D[11]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \i_gain[13]_i_1__0 
       (.I0(ctrl2_tdata[31]),
        .I1(ctrl2_tdata[13]),
        .O(D[12]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[14]_i_1__0 
       (.I0(ctrl2_tdata[14]),
        .I1(ctrl2_tdata[31]),
        .O(D[13]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[15]_i_1 
       (.I0(ctrl2_tdata[15]),
        .I1(ctrl2_tdata[31]),
        .O(D[14]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[1]_i_1__0 
       (.I0(ctrl2_tdata[1]),
        .I1(ctrl2_tdata[31]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[2]_i_1__0 
       (.I0(ctrl2_tdata[2]),
        .I1(ctrl2_tdata[31]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[3]_i_1__0 
       (.I0(ctrl2_tdata[3]),
        .I1(ctrl2_tdata[31]),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[4]_i_1__0 
       (.I0(ctrl2_tdata[4]),
        .I1(ctrl2_tdata[31]),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[5]_i_1__0 
       (.I0(ctrl2_tdata[5]),
        .I1(ctrl2_tdata[31]),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[6]_i_1__0 
       (.I0(ctrl2_tdata[6]),
        .I1(ctrl2_tdata[31]),
        .O(D[5]));
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[7]_i_1__0 
       (.I0(ctrl2_tdata[7]),
        .I1(ctrl2_tdata[31]),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[8]_i_1__0 
       (.I0(ctrl2_tdata[8]),
        .I1(ctrl2_tdata[31]),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[9]_i_1__0 
       (.I0(ctrl2_tdata[9]),
        .I1(ctrl2_tdata[31]),
        .O(D[8]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[10]_i_1__0 
       (.I0(ctrl2_tdata[10]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[10]_i_2__0_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [9]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT5 #(
    .INIT(32'h00000010)) 
    \q_gain[10]_i_2__0 
       (.I0(ctrl2_tdata[8]),
        .I1(ctrl2_tdata[6]),
        .I2(\q_gain[8]_i_2__0_n_0 ),
        .I3(ctrl2_tdata[7]),
        .I4(ctrl2_tdata[9]),
        .O(\q_gain[10]_i_2__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[11]_i_1__0 
       (.I0(ctrl2_tdata[11]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[13]_i_2__0_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [10]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT5 #(
    .INIT(32'h000066A6)) 
    \q_gain[12]_i_1__0 
       (.I0(ctrl2_tdata[12]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[13]_i_2__0_n_0 ),
        .I3(ctrl2_tdata[11]),
        .I4(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [11]));
  LUT6 #(
    .INIT(64'hBEBEBEBEBEEEBEBE)) 
    \q_gain[13]_i_1__0 
       (.I0(ctrl2_tdata[31]),
        .I1(ctrl2_tdata[13]),
        .I2(ctrl2_tdata[30]),
        .I3(ctrl2_tdata[11]),
        .I4(\q_gain[13]_i_2__0_n_0 ),
        .I5(ctrl2_tdata[12]),
        .O(\dest_hsdata_ff_reg[15] [12]));
  LUT6 #(
    .INIT(64'h0000000000000010)) 
    \q_gain[13]_i_2__0 
       (.I0(ctrl2_tdata[9]),
        .I1(ctrl2_tdata[7]),
        .I2(\q_gain[8]_i_2__0_n_0 ),
        .I3(ctrl2_tdata[6]),
        .I4(ctrl2_tdata[8]),
        .I5(ctrl2_tdata[10]),
        .O(\q_gain[13]_i_2__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[14]_i_1__0 
       (.I0(ctrl2_tdata[14]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[15]_i_2__0_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [13]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT5 #(
    .INIT(32'h000066A6)) 
    \q_gain[15]_i_1__0 
       (.I0(ctrl2_tdata[15]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[15]_i_2__0_n_0 ),
        .I3(ctrl2_tdata[14]),
        .I4(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [14]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \q_gain[15]_i_2__0 
       (.I0(ctrl2_tdata[12]),
        .I1(\q_gain[13]_i_2__0_n_0 ),
        .I2(ctrl2_tdata[11]),
        .I3(ctrl2_tdata[13]),
        .O(\q_gain[15]_i_2__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h006A)) 
    \q_gain[1]_i_1__0 
       (.I0(ctrl2_tdata[1]),
        .I1(ctrl2_tdata[30]),
        .I2(ctrl2_tdata[0]),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [0]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT5 #(
    .INIT(32'h0000666A)) 
    \q_gain[2]_i_1__0 
       (.I0(ctrl2_tdata[2]),
        .I1(ctrl2_tdata[30]),
        .I2(ctrl2_tdata[1]),
        .I3(ctrl2_tdata[0]),
        .I4(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [1]));
  LUT6 #(
    .INIT(64'h000000006666666A)) 
    \q_gain[3]_i_1__0 
       (.I0(ctrl2_tdata[3]),
        .I1(ctrl2_tdata[30]),
        .I2(ctrl2_tdata[0]),
        .I3(ctrl2_tdata[1]),
        .I4(ctrl2_tdata[2]),
        .I5(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [2]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[4]_i_1__0 
       (.I0(ctrl2_tdata[4]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[4]_i_2__0_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [3]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    \q_gain[4]_i_2__0 
       (.I0(ctrl2_tdata[2]),
        .I1(ctrl2_tdata[1]),
        .I2(ctrl2_tdata[0]),
        .I3(ctrl2_tdata[3]),
        .O(\q_gain[4]_i_2__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[5]_i_1__0 
       (.I0(ctrl2_tdata[5]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[5]_i_2__0_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [4]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \q_gain[5]_i_2__0 
       (.I0(ctrl2_tdata[3]),
        .I1(ctrl2_tdata[0]),
        .I2(ctrl2_tdata[1]),
        .I3(ctrl2_tdata[2]),
        .I4(ctrl2_tdata[4]),
        .O(\q_gain[5]_i_2__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[6]_i_1__0 
       (.I0(ctrl2_tdata[6]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[8]_i_2__0_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [5]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT5 #(
    .INIT(32'h000066A6)) 
    \q_gain[7]_i_1__0 
       (.I0(ctrl2_tdata[7]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[8]_i_2__0_n_0 ),
        .I3(ctrl2_tdata[6]),
        .I4(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [6]));
  LUT6 #(
    .INIT(64'h0000000066666A66)) 
    \q_gain[8]_i_1__0 
       (.I0(ctrl2_tdata[8]),
        .I1(ctrl2_tdata[30]),
        .I2(ctrl2_tdata[6]),
        .I3(\q_gain[8]_i_2__0_n_0 ),
        .I4(ctrl2_tdata[7]),
        .I5(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [7]));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \q_gain[8]_i_2__0 
       (.I0(ctrl2_tdata[4]),
        .I1(ctrl2_tdata[2]),
        .I2(ctrl2_tdata[1]),
        .I3(ctrl2_tdata[0]),
        .I4(ctrl2_tdata[3]),
        .I5(ctrl2_tdata[5]),
        .O(\q_gain[8]_i_2__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[9]_i_1__0 
       (.I0(ctrl2_tdata[9]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[9]_i_2__0_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [8]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \q_gain[9]_i_2__0 
       (.I0(ctrl2_tdata[7]),
        .I1(\q_gain[8]_i_2__0_n_0 ),
        .I2(ctrl2_tdata[6]),
        .I3(ctrl2_tdata[8]),
        .O(\q_gain[9]_i_2__0_n_0 ));
  LUT4 #(
    .INIT(16'h0002)) 
    s_axis_tready_i_1__0
       (.I0(s_axi_ctrl_aresetn_d),
        .I1(src_rcv),
        .I2(src_send_reg_n_0),
        .I3(m_axis_tvalid),
        .O(s_axis_tready_i_1__0_n_0));
  FDRE #(
    .INIT(1'b0)) 
    s_axis_tready_reg
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(s_axis_tready_i_1__0_n_0),
        .Q(m_axis_tready),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h0E)) 
    src_send_i_1__0
       (.I0(m_axis_tvalid),
        .I1(src_send_reg_n_0),
        .I2(src_rcv),
        .O(src_send_i_1__0_n_0));
  FDRE #(
    .INIT(1'b0)) 
    src_send_reg
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(src_send_i_1__0_n_0),
        .Q(src_send_reg_n_0),
        .R(p_0_in));
  (* DEST_EXT_HSK = "0" *) 
  (* DEST_SYNC_FF = "2" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* SRC_SYNC_FF = "2" *) 
  (* VERSION = "0" *) 
  (* WIDTH = "32" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__2 xpm_cdc_handshake_inst
       (.dest_ack(1'b0),
        .dest_clk(dfe_aclk),
        .dest_out(ctrl2_tdata),
        .dest_req(E),
        .src_clk(s_axi_ctrl_aclk),
        .src_in(m_axis_tdata),
        .src_rcv(src_rcv),
        .src_send(src_send_reg_n_0));
endmodule

(* ORIG_REF_NAME = "dfe_reg_sync_transfer_xpm" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_dfe_reg_sync_transfer_xpm__xdcDup__3
   (E,
    m_axis_tready,
    \dest_hsdata_ff_reg[0] ,
    D,
    \dest_hsdata_ff_reg[15] ,
    s_axi_ctrl_aclk,
    m_axis_tdata,
    dfe_aclk,
    p_0_in,
    s_axi_ctrl_aresetn_d,
    m_axis_tvalid);
  output [0:0]E;
  output [0:0]m_axis_tready;
  output \dest_hsdata_ff_reg[0] ;
  output [14:0]D;
  output [14:0]\dest_hsdata_ff_reg[15] ;
  input s_axi_ctrl_aclk;
  input [31:0]m_axis_tdata;
  input dfe_aclk;
  input p_0_in;
  input s_axi_ctrl_aresetn_d;
  input [0:0]m_axis_tvalid;

  wire [14:0]D;
  wire [0:0]E;
  wire [31:0]ctrl2_tdata;
  wire \dest_hsdata_ff_reg[0] ;
  wire [14:0]\dest_hsdata_ff_reg[15] ;
  wire dfe_aclk;
  wire [31:0]m_axis_tdata;
  wire [0:0]m_axis_tready;
  wire [0:0]m_axis_tvalid;
  wire p_0_in;
  wire \q_gain[10]_i_2__1_n_0 ;
  wire \q_gain[13]_i_2__1_n_0 ;
  wire \q_gain[15]_i_2__1_n_0 ;
  wire \q_gain[4]_i_2__1_n_0 ;
  wire \q_gain[5]_i_2__1_n_0 ;
  wire \q_gain[8]_i_2__1_n_0 ;
  wire \q_gain[9]_i_2__1_n_0 ;
  wire s_axi_ctrl_aclk;
  wire s_axi_ctrl_aresetn_d;
  wire s_axis_tready_i_1__1_n_0;
  wire src_rcv;
  wire src_send_i_1__1_n_0;
  wire src_send_reg_n_0;

  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[0]_i_1__1 
       (.I0(ctrl2_tdata[0]),
        .I1(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[0] ));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[10]_i_1__1 
       (.I0(ctrl2_tdata[10]),
        .I1(ctrl2_tdata[31]),
        .O(D[9]));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[11]_i_1__1 
       (.I0(ctrl2_tdata[11]),
        .I1(ctrl2_tdata[31]),
        .O(D[10]));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[12]_i_1__1 
       (.I0(ctrl2_tdata[12]),
        .I1(ctrl2_tdata[31]),
        .O(D[11]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \i_gain[13]_i_1__1 
       (.I0(ctrl2_tdata[31]),
        .I1(ctrl2_tdata[13]),
        .O(D[12]));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[14]_i_1__1 
       (.I0(ctrl2_tdata[14]),
        .I1(ctrl2_tdata[31]),
        .O(D[13]));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[15]_i_1__0 
       (.I0(ctrl2_tdata[15]),
        .I1(ctrl2_tdata[31]),
        .O(D[14]));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[1]_i_1__1 
       (.I0(ctrl2_tdata[1]),
        .I1(ctrl2_tdata[31]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[2]_i_1__1 
       (.I0(ctrl2_tdata[2]),
        .I1(ctrl2_tdata[31]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[3]_i_1__1 
       (.I0(ctrl2_tdata[3]),
        .I1(ctrl2_tdata[31]),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[4]_i_1__1 
       (.I0(ctrl2_tdata[4]),
        .I1(ctrl2_tdata[31]),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[5]_i_1__1 
       (.I0(ctrl2_tdata[5]),
        .I1(ctrl2_tdata[31]),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[6]_i_1__1 
       (.I0(ctrl2_tdata[6]),
        .I1(ctrl2_tdata[31]),
        .O(D[5]));
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[7]_i_1__1 
       (.I0(ctrl2_tdata[7]),
        .I1(ctrl2_tdata[31]),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[8]_i_1__1 
       (.I0(ctrl2_tdata[8]),
        .I1(ctrl2_tdata[31]),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \i_gain[9]_i_1__1 
       (.I0(ctrl2_tdata[9]),
        .I1(ctrl2_tdata[31]),
        .O(D[8]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[10]_i_1__1 
       (.I0(ctrl2_tdata[10]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[10]_i_2__1_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [9]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT5 #(
    .INIT(32'h00000010)) 
    \q_gain[10]_i_2__1 
       (.I0(ctrl2_tdata[8]),
        .I1(ctrl2_tdata[6]),
        .I2(\q_gain[8]_i_2__1_n_0 ),
        .I3(ctrl2_tdata[7]),
        .I4(ctrl2_tdata[9]),
        .O(\q_gain[10]_i_2__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[11]_i_1__1 
       (.I0(ctrl2_tdata[11]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[13]_i_2__1_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [10]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT5 #(
    .INIT(32'h000066A6)) 
    \q_gain[12]_i_1__1 
       (.I0(ctrl2_tdata[12]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[13]_i_2__1_n_0 ),
        .I3(ctrl2_tdata[11]),
        .I4(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [11]));
  LUT6 #(
    .INIT(64'hBEBEBEBEBEEEBEBE)) 
    \q_gain[13]_i_1__1 
       (.I0(ctrl2_tdata[31]),
        .I1(ctrl2_tdata[13]),
        .I2(ctrl2_tdata[30]),
        .I3(ctrl2_tdata[11]),
        .I4(\q_gain[13]_i_2__1_n_0 ),
        .I5(ctrl2_tdata[12]),
        .O(\dest_hsdata_ff_reg[15] [12]));
  LUT6 #(
    .INIT(64'h0000000000000010)) 
    \q_gain[13]_i_2__1 
       (.I0(ctrl2_tdata[9]),
        .I1(ctrl2_tdata[7]),
        .I2(\q_gain[8]_i_2__1_n_0 ),
        .I3(ctrl2_tdata[6]),
        .I4(ctrl2_tdata[8]),
        .I5(ctrl2_tdata[10]),
        .O(\q_gain[13]_i_2__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[14]_i_1__1 
       (.I0(ctrl2_tdata[14]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[15]_i_2__1_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [13]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT5 #(
    .INIT(32'h000066A6)) 
    \q_gain[15]_i_1__1 
       (.I0(ctrl2_tdata[15]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[15]_i_2__1_n_0 ),
        .I3(ctrl2_tdata[14]),
        .I4(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [14]));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \q_gain[15]_i_2__1 
       (.I0(ctrl2_tdata[12]),
        .I1(\q_gain[13]_i_2__1_n_0 ),
        .I2(ctrl2_tdata[11]),
        .I3(ctrl2_tdata[13]),
        .O(\q_gain[15]_i_2__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT4 #(
    .INIT(16'h006A)) 
    \q_gain[1]_i_1__1 
       (.I0(ctrl2_tdata[1]),
        .I1(ctrl2_tdata[30]),
        .I2(ctrl2_tdata[0]),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [0]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT5 #(
    .INIT(32'h0000666A)) 
    \q_gain[2]_i_1__1 
       (.I0(ctrl2_tdata[2]),
        .I1(ctrl2_tdata[30]),
        .I2(ctrl2_tdata[1]),
        .I3(ctrl2_tdata[0]),
        .I4(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [1]));
  LUT6 #(
    .INIT(64'h000000006666666A)) 
    \q_gain[3]_i_1__1 
       (.I0(ctrl2_tdata[3]),
        .I1(ctrl2_tdata[30]),
        .I2(ctrl2_tdata[0]),
        .I3(ctrl2_tdata[1]),
        .I4(ctrl2_tdata[2]),
        .I5(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [2]));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[4]_i_1__1 
       (.I0(ctrl2_tdata[4]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[4]_i_2__1_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [3]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    \q_gain[4]_i_2__1 
       (.I0(ctrl2_tdata[2]),
        .I1(ctrl2_tdata[1]),
        .I2(ctrl2_tdata[0]),
        .I3(ctrl2_tdata[3]),
        .O(\q_gain[4]_i_2__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[5]_i_1__1 
       (.I0(ctrl2_tdata[5]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[5]_i_2__1_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [4]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \q_gain[5]_i_2__1 
       (.I0(ctrl2_tdata[3]),
        .I1(ctrl2_tdata[0]),
        .I2(ctrl2_tdata[1]),
        .I3(ctrl2_tdata[2]),
        .I4(ctrl2_tdata[4]),
        .O(\q_gain[5]_i_2__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[6]_i_1__1 
       (.I0(ctrl2_tdata[6]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[8]_i_2__1_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [5]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT5 #(
    .INIT(32'h000066A6)) 
    \q_gain[7]_i_1__1 
       (.I0(ctrl2_tdata[7]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[8]_i_2__1_n_0 ),
        .I3(ctrl2_tdata[6]),
        .I4(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [6]));
  LUT6 #(
    .INIT(64'h0000000066666A66)) 
    \q_gain[8]_i_1__1 
       (.I0(ctrl2_tdata[8]),
        .I1(ctrl2_tdata[30]),
        .I2(ctrl2_tdata[6]),
        .I3(\q_gain[8]_i_2__1_n_0 ),
        .I4(ctrl2_tdata[7]),
        .I5(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [7]));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \q_gain[8]_i_2__1 
       (.I0(ctrl2_tdata[4]),
        .I1(ctrl2_tdata[2]),
        .I2(ctrl2_tdata[1]),
        .I3(ctrl2_tdata[0]),
        .I4(ctrl2_tdata[3]),
        .I5(ctrl2_tdata[5]),
        .O(\q_gain[8]_i_2__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT4 #(
    .INIT(16'h00A6)) 
    \q_gain[9]_i_1__1 
       (.I0(ctrl2_tdata[9]),
        .I1(ctrl2_tdata[30]),
        .I2(\q_gain[9]_i_2__1_n_0 ),
        .I3(ctrl2_tdata[31]),
        .O(\dest_hsdata_ff_reg[15] [8]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \q_gain[9]_i_2__1 
       (.I0(ctrl2_tdata[7]),
        .I1(\q_gain[8]_i_2__1_n_0 ),
        .I2(ctrl2_tdata[6]),
        .I3(ctrl2_tdata[8]),
        .O(\q_gain[9]_i_2__1_n_0 ));
  LUT4 #(
    .INIT(16'h0002)) 
    s_axis_tready_i_1__1
       (.I0(s_axi_ctrl_aresetn_d),
        .I1(src_rcv),
        .I2(src_send_reg_n_0),
        .I3(m_axis_tvalid),
        .O(s_axis_tready_i_1__1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    s_axis_tready_reg
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(s_axis_tready_i_1__1_n_0),
        .Q(m_axis_tready),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h0E)) 
    src_send_i_1__1
       (.I0(m_axis_tvalid),
        .I1(src_send_reg_n_0),
        .I2(src_rcv),
        .O(src_send_i_1__1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    src_send_reg
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(src_send_i_1__1_n_0),
        .Q(src_send_reg_n_0),
        .R(p_0_in));
  (* DEST_EXT_HSK = "0" *) 
  (* DEST_SYNC_FF = "2" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* SRC_SYNC_FF = "2" *) 
  (* VERSION = "0" *) 
  (* WIDTH = "32" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__3 xpm_cdc_handshake_inst
       (.dest_ack(1'b0),
        .dest_clk(dfe_aclk),
        .dest_out(ctrl2_tdata),
        .dest_req(E),
        .src_clk(s_axi_ctrl_aclk),
        .src_in(m_axis_tdata),
        .src_rcv(src_rcv),
        .src_send(src_send_reg_n_0));
endmodule

(* ORIG_REF_NAME = "iq_scale_add" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add
   (aclk,
    i_gain,
    q_gain,
    xin_iq,
    yin_iq,
    zout_iq);
  input aclk;
  input [15:0]i_gain;
  input [15:0]q_gain;
  input [31:0]xin_iq;
  input [31:0]yin_iq;
  output [31:0]zout_iq;

  wire aclk;
  (* RTL_KEEP = "yes" *) wire [17:0]ain_i_d0;
  (* RTL_KEEP = "yes" *) wire [17:0]ain_q_d0;
  wire sum_i_d3_reg_n_100;
  wire sum_i_d3_reg_n_101;
  wire sum_i_d3_reg_n_102;
  wire sum_i_d3_reg_n_103;
  wire sum_i_d3_reg_n_104;
  wire sum_i_d3_reg_n_105;
  wire sum_i_d3_reg_n_77;
  wire sum_i_d3_reg_n_78;
  wire sum_i_d3_reg_n_79;
  wire sum_i_d3_reg_n_80;
  wire sum_i_d3_reg_n_81;
  wire sum_i_d3_reg_n_82;
  wire sum_i_d3_reg_n_83;
  wire sum_i_d3_reg_n_84;
  wire sum_i_d3_reg_n_85;
  wire sum_i_d3_reg_n_86;
  wire sum_i_d3_reg_n_87;
  wire sum_i_d3_reg_n_88;
  wire sum_i_d3_reg_n_89;
  wire sum_i_d3_reg_n_90;
  wire sum_i_d3_reg_n_91;
  wire sum_i_d3_reg_n_92;
  wire sum_i_d3_reg_n_93;
  wire sum_i_d3_reg_n_94;
  wire sum_i_d3_reg_n_95;
  wire sum_i_d3_reg_n_96;
  wire sum_i_d3_reg_n_97;
  wire sum_i_d3_reg_n_98;
  wire sum_i_d3_reg_n_99;
  wire sum_q_d3_reg_n_100;
  wire sum_q_d3_reg_n_101;
  wire sum_q_d3_reg_n_102;
  wire sum_q_d3_reg_n_103;
  wire sum_q_d3_reg_n_104;
  wire sum_q_d3_reg_n_105;
  wire sum_q_d3_reg_n_77;
  wire sum_q_d3_reg_n_78;
  wire sum_q_d3_reg_n_79;
  wire sum_q_d3_reg_n_80;
  wire sum_q_d3_reg_n_81;
  wire sum_q_d3_reg_n_82;
  wire sum_q_d3_reg_n_83;
  wire sum_q_d3_reg_n_84;
  wire sum_q_d3_reg_n_85;
  wire sum_q_d3_reg_n_86;
  wire sum_q_d3_reg_n_87;
  wire sum_q_d3_reg_n_88;
  wire sum_q_d3_reg_n_89;
  wire sum_q_d3_reg_n_90;
  wire sum_q_d3_reg_n_91;
  wire sum_q_d3_reg_n_92;
  wire sum_q_d3_reg_n_93;
  wire sum_q_d3_reg_n_94;
  wire sum_q_d3_reg_n_95;
  wire sum_q_d3_reg_n_96;
  wire sum_q_d3_reg_n_97;
  wire sum_q_d3_reg_n_98;
  wire sum_q_d3_reg_n_99;
  wire [31:0]xin_iq;
  wire [28:13]yin_i_d1;
  wire [31:0]yin_iq;
  wire [28:12]yin_q_d1;
  wire [31:0]zout_iq;
  wire NLW_sum_i_d3_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_sum_i_d3_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_sum_i_d3_reg_OVERFLOW_UNCONNECTED;
  wire NLW_sum_i_d3_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_sum_i_d3_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_sum_i_d3_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_sum_i_d3_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_sum_i_d3_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_sum_i_d3_reg_CARRYOUT_UNCONNECTED;
  wire [47:29]NLW_sum_i_d3_reg_P_UNCONNECTED;
  wire [47:0]NLW_sum_i_d3_reg_PCOUT_UNCONNECTED;
  wire [7:0]NLW_sum_i_d3_reg_XOROUT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_OVERFLOW_UNCONNECTED;
  wire NLW_sum_q_d3_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_sum_q_d3_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_sum_q_d3_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_sum_q_d3_reg_CARRYOUT_UNCONNECTED;
  wire [47:29]NLW_sum_q_d3_reg_P_UNCONNECTED;
  wire [47:0]NLW_sum_q_d3_reg_PCOUT_UNCONNECTED;
  wire [7:0]NLW_sum_q_d3_reg_XOROUT_UNCONNECTED;

  assign ain_i_d0[15:0] = i_gain[15:0];
  assign ain_q_d0[15:0] = q_gain[15:0];
  LUT1 #(
    .INIT(2'h2)) 
    ain_i_d0_inst
       (.I0(ain_i_d0[15]),
        .O(ain_i_d0[17]));
  LUT1 #(
    .INIT(2'h2)) 
    ain_i_d0_inst__0
       (.I0(ain_i_d0[15]),
        .O(ain_i_d0[16]));
  LUT1 #(
    .INIT(2'h2)) 
    ain_q_d0_inst
       (.I0(ain_q_d0[15]),
        .O(ain_q_d0[17]));
  LUT1 #(
    .INIT(2'h2)) 
    ain_q_d0_inst__0
       (.I0(ain_q_d0[15]),
        .O(ain_q_d0[16]));
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    sum_i_d3_reg
       (.A({ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_sum_i_d3_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({xin_iq[15],xin_iq[15],xin_iq[15:0]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_sum_i_d3_reg_BCOUT_UNCONNECTED[17:0]),
        .C({yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1,yin_q_d1[12],1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_sum_i_d3_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_sum_i_d3_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b1),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b1),
        .CEC(1'b1),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b1),
        .CLK(aclk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_sum_i_d3_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_sum_i_d3_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_sum_i_d3_reg_P_UNCONNECTED[47:29],sum_i_d3_reg_n_77,sum_i_d3_reg_n_78,sum_i_d3_reg_n_79,sum_i_d3_reg_n_80,sum_i_d3_reg_n_81,sum_i_d3_reg_n_82,sum_i_d3_reg_n_83,sum_i_d3_reg_n_84,sum_i_d3_reg_n_85,sum_i_d3_reg_n_86,sum_i_d3_reg_n_87,sum_i_d3_reg_n_88,sum_i_d3_reg_n_89,sum_i_d3_reg_n_90,sum_i_d3_reg_n_91,sum_i_d3_reg_n_92,sum_i_d3_reg_n_93,sum_i_d3_reg_n_94,sum_i_d3_reg_n_95,sum_i_d3_reg_n_96,sum_i_d3_reg_n_97,sum_i_d3_reg_n_98,sum_i_d3_reg_n_99,sum_i_d3_reg_n_100,sum_i_d3_reg_n_101,sum_i_d3_reg_n_102,sum_i_d3_reg_n_103,sum_i_d3_reg_n_104,sum_i_d3_reg_n_105}),
        .PATTERNBDETECT(NLW_sum_i_d3_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_sum_i_d3_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_sum_i_d3_reg_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_sum_i_d3_reg_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_sum_i_d3_reg_XOROUT_UNCONNECTED[7:0]));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_92),
        .Q(zout_iq[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_91),
        .Q(zout_iq[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_90),
        .Q(zout_iq[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_89),
        .Q(zout_iq[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_88),
        .Q(zout_iq[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_87),
        .Q(zout_iq[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_86),
        .Q(zout_iq[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_85),
        .Q(zout_iq[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_84),
        .Q(zout_iq[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_83),
        .Q(zout_iq[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_82),
        .Q(zout_iq[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_81),
        .Q(zout_iq[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_80),
        .Q(zout_iq[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_79),
        .Q(zout_iq[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_78),
        .Q(zout_iq[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_77),
        .Q(zout_iq[15]),
        .R(1'b0));
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    sum_q_d3_reg
       (.A({ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_sum_q_d3_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({xin_iq[31],xin_iq[31],xin_iq[31:16]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_sum_q_d3_reg_BCOUT_UNCONNECTED[17:0]),
        .C({yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_sum_q_d3_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_sum_q_d3_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b1),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b1),
        .CEC(1'b1),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b1),
        .CLK(aclk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_sum_q_d3_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_sum_q_d3_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_sum_q_d3_reg_P_UNCONNECTED[47:29],sum_q_d3_reg_n_77,sum_q_d3_reg_n_78,sum_q_d3_reg_n_79,sum_q_d3_reg_n_80,sum_q_d3_reg_n_81,sum_q_d3_reg_n_82,sum_q_d3_reg_n_83,sum_q_d3_reg_n_84,sum_q_d3_reg_n_85,sum_q_d3_reg_n_86,sum_q_d3_reg_n_87,sum_q_d3_reg_n_88,sum_q_d3_reg_n_89,sum_q_d3_reg_n_90,sum_q_d3_reg_n_91,sum_q_d3_reg_n_92,sum_q_d3_reg_n_93,sum_q_d3_reg_n_94,sum_q_d3_reg_n_95,sum_q_d3_reg_n_96,sum_q_d3_reg_n_97,sum_q_d3_reg_n_98,sum_q_d3_reg_n_99,sum_q_d3_reg_n_100,sum_q_d3_reg_n_101,sum_q_d3_reg_n_102,sum_q_d3_reg_n_103,sum_q_d3_reg_n_104,sum_q_d3_reg_n_105}),
        .PATTERNBDETECT(NLW_sum_q_d3_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_sum_q_d3_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_sum_q_d3_reg_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_sum_q_d3_reg_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_sum_q_d3_reg_XOROUT_UNCONNECTED[7:0]));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_92),
        .Q(zout_iq[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_91),
        .Q(zout_iq[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_90),
        .Q(zout_iq[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_89),
        .Q(zout_iq[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_88),
        .Q(zout_iq[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_87),
        .Q(zout_iq[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_86),
        .Q(zout_iq[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_85),
        .Q(zout_iq[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_84),
        .Q(zout_iq[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_83),
        .Q(zout_iq[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_82),
        .Q(zout_iq[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_81),
        .Q(zout_iq[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_80),
        .Q(zout_iq[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_79),
        .Q(zout_iq[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_78),
        .Q(zout_iq[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_77),
        .Q(zout_iq[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[0]),
        .Q(yin_i_d1[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[1]),
        .Q(yin_i_d1[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[2]),
        .Q(yin_i_d1[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[3]),
        .Q(yin_i_d1[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[4]),
        .Q(yin_i_d1[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[5]),
        .Q(yin_i_d1[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[6]),
        .Q(yin_i_d1[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[7]),
        .Q(yin_i_d1[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[8]),
        .Q(yin_i_d1[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[9]),
        .Q(yin_i_d1[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[10]),
        .Q(yin_i_d1[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[11]),
        .Q(yin_i_d1[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[12]),
        .Q(yin_i_d1[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[13]),
        .Q(yin_i_d1[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[14]),
        .Q(yin_i_d1[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[15]),
        .Q(yin_i_d1[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(1'b1),
        .Q(yin_q_d1[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[16]),
        .Q(yin_q_d1[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[17]),
        .Q(yin_q_d1[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[18]),
        .Q(yin_q_d1[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[19]),
        .Q(yin_q_d1[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[20]),
        .Q(yin_q_d1[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[21]),
        .Q(yin_q_d1[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[22]),
        .Q(yin_q_d1[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[23]),
        .Q(yin_q_d1[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[24]),
        .Q(yin_q_d1[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[25]),
        .Q(yin_q_d1[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[26]),
        .Q(yin_q_d1[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[27]),
        .Q(yin_q_d1[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[28]),
        .Q(yin_q_d1[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[29]),
        .Q(yin_q_d1[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[30]),
        .Q(yin_q_d1[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[31]),
        .Q(yin_q_d1[28]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "iq_scale_add" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__4
   (aclk,
    i_gain,
    q_gain,
    xin_iq,
    yin_iq,
    zout_iq);
  input aclk;
  input [15:0]i_gain;
  input [15:0]q_gain;
  input [31:0]xin_iq;
  input [31:0]yin_iq;
  output [31:0]zout_iq;

  wire aclk;
  (* RTL_KEEP = "yes" *) wire [17:0]ain_i_d0;
  (* RTL_KEEP = "yes" *) wire [17:0]ain_q_d0;
  wire sum_i_d3_reg_n_100;
  wire sum_i_d3_reg_n_101;
  wire sum_i_d3_reg_n_102;
  wire sum_i_d3_reg_n_103;
  wire sum_i_d3_reg_n_104;
  wire sum_i_d3_reg_n_105;
  wire sum_i_d3_reg_n_77;
  wire sum_i_d3_reg_n_78;
  wire sum_i_d3_reg_n_79;
  wire sum_i_d3_reg_n_80;
  wire sum_i_d3_reg_n_81;
  wire sum_i_d3_reg_n_82;
  wire sum_i_d3_reg_n_83;
  wire sum_i_d3_reg_n_84;
  wire sum_i_d3_reg_n_85;
  wire sum_i_d3_reg_n_86;
  wire sum_i_d3_reg_n_87;
  wire sum_i_d3_reg_n_88;
  wire sum_i_d3_reg_n_89;
  wire sum_i_d3_reg_n_90;
  wire sum_i_d3_reg_n_91;
  wire sum_i_d3_reg_n_92;
  wire sum_i_d3_reg_n_93;
  wire sum_i_d3_reg_n_94;
  wire sum_i_d3_reg_n_95;
  wire sum_i_d3_reg_n_96;
  wire sum_i_d3_reg_n_97;
  wire sum_i_d3_reg_n_98;
  wire sum_i_d3_reg_n_99;
  wire sum_q_d3_reg_n_100;
  wire sum_q_d3_reg_n_101;
  wire sum_q_d3_reg_n_102;
  wire sum_q_d3_reg_n_103;
  wire sum_q_d3_reg_n_104;
  wire sum_q_d3_reg_n_105;
  wire sum_q_d3_reg_n_77;
  wire sum_q_d3_reg_n_78;
  wire sum_q_d3_reg_n_79;
  wire sum_q_d3_reg_n_80;
  wire sum_q_d3_reg_n_81;
  wire sum_q_d3_reg_n_82;
  wire sum_q_d3_reg_n_83;
  wire sum_q_d3_reg_n_84;
  wire sum_q_d3_reg_n_85;
  wire sum_q_d3_reg_n_86;
  wire sum_q_d3_reg_n_87;
  wire sum_q_d3_reg_n_88;
  wire sum_q_d3_reg_n_89;
  wire sum_q_d3_reg_n_90;
  wire sum_q_d3_reg_n_91;
  wire sum_q_d3_reg_n_92;
  wire sum_q_d3_reg_n_93;
  wire sum_q_d3_reg_n_94;
  wire sum_q_d3_reg_n_95;
  wire sum_q_d3_reg_n_96;
  wire sum_q_d3_reg_n_97;
  wire sum_q_d3_reg_n_98;
  wire sum_q_d3_reg_n_99;
  wire [31:0]xin_iq;
  wire [28:13]yin_i_d1;
  wire [31:0]yin_iq;
  wire [28:12]yin_q_d1;
  wire [31:0]zout_iq;
  wire NLW_sum_i_d3_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_sum_i_d3_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_sum_i_d3_reg_OVERFLOW_UNCONNECTED;
  wire NLW_sum_i_d3_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_sum_i_d3_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_sum_i_d3_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_sum_i_d3_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_sum_i_d3_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_sum_i_d3_reg_CARRYOUT_UNCONNECTED;
  wire [47:29]NLW_sum_i_d3_reg_P_UNCONNECTED;
  wire [47:0]NLW_sum_i_d3_reg_PCOUT_UNCONNECTED;
  wire [7:0]NLW_sum_i_d3_reg_XOROUT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_OVERFLOW_UNCONNECTED;
  wire NLW_sum_q_d3_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_sum_q_d3_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_sum_q_d3_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_sum_q_d3_reg_CARRYOUT_UNCONNECTED;
  wire [47:29]NLW_sum_q_d3_reg_P_UNCONNECTED;
  wire [47:0]NLW_sum_q_d3_reg_PCOUT_UNCONNECTED;
  wire [7:0]NLW_sum_q_d3_reg_XOROUT_UNCONNECTED;

  assign ain_i_d0[15:0] = i_gain[15:0];
  assign ain_q_d0[15:0] = q_gain[15:0];
  LUT1 #(
    .INIT(2'h2)) 
    ain_i_d0_inst
       (.I0(ain_i_d0[15]),
        .O(ain_i_d0[17]));
  LUT1 #(
    .INIT(2'h2)) 
    ain_i_d0_inst__0
       (.I0(ain_i_d0[15]),
        .O(ain_i_d0[16]));
  LUT1 #(
    .INIT(2'h2)) 
    ain_q_d0_inst
       (.I0(ain_q_d0[15]),
        .O(ain_q_d0[17]));
  LUT1 #(
    .INIT(2'h2)) 
    ain_q_d0_inst__0
       (.I0(ain_q_d0[15]),
        .O(ain_q_d0[16]));
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    sum_i_d3_reg
       (.A({ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_sum_i_d3_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({xin_iq[15],xin_iq[15],xin_iq[15:0]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_sum_i_d3_reg_BCOUT_UNCONNECTED[17:0]),
        .C({yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1,yin_q_d1[12],1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_sum_i_d3_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_sum_i_d3_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b1),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b1),
        .CEC(1'b1),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b1),
        .CLK(aclk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_sum_i_d3_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_sum_i_d3_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_sum_i_d3_reg_P_UNCONNECTED[47:29],sum_i_d3_reg_n_77,sum_i_d3_reg_n_78,sum_i_d3_reg_n_79,sum_i_d3_reg_n_80,sum_i_d3_reg_n_81,sum_i_d3_reg_n_82,sum_i_d3_reg_n_83,sum_i_d3_reg_n_84,sum_i_d3_reg_n_85,sum_i_d3_reg_n_86,sum_i_d3_reg_n_87,sum_i_d3_reg_n_88,sum_i_d3_reg_n_89,sum_i_d3_reg_n_90,sum_i_d3_reg_n_91,sum_i_d3_reg_n_92,sum_i_d3_reg_n_93,sum_i_d3_reg_n_94,sum_i_d3_reg_n_95,sum_i_d3_reg_n_96,sum_i_d3_reg_n_97,sum_i_d3_reg_n_98,sum_i_d3_reg_n_99,sum_i_d3_reg_n_100,sum_i_d3_reg_n_101,sum_i_d3_reg_n_102,sum_i_d3_reg_n_103,sum_i_d3_reg_n_104,sum_i_d3_reg_n_105}),
        .PATTERNBDETECT(NLW_sum_i_d3_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_sum_i_d3_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_sum_i_d3_reg_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_sum_i_d3_reg_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_sum_i_d3_reg_XOROUT_UNCONNECTED[7:0]));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_92),
        .Q(zout_iq[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_91),
        .Q(zout_iq[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_90),
        .Q(zout_iq[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_89),
        .Q(zout_iq[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_88),
        .Q(zout_iq[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_87),
        .Q(zout_iq[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_86),
        .Q(zout_iq[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_85),
        .Q(zout_iq[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_84),
        .Q(zout_iq[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_83),
        .Q(zout_iq[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_82),
        .Q(zout_iq[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_81),
        .Q(zout_iq[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_80),
        .Q(zout_iq[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_79),
        .Q(zout_iq[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_78),
        .Q(zout_iq[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_77),
        .Q(zout_iq[15]),
        .R(1'b0));
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    sum_q_d3_reg
       (.A({ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_sum_q_d3_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({xin_iq[31],xin_iq[31],xin_iq[31:16]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_sum_q_d3_reg_BCOUT_UNCONNECTED[17:0]),
        .C({yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_sum_q_d3_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_sum_q_d3_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b1),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b1),
        .CEC(1'b1),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b1),
        .CLK(aclk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_sum_q_d3_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_sum_q_d3_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_sum_q_d3_reg_P_UNCONNECTED[47:29],sum_q_d3_reg_n_77,sum_q_d3_reg_n_78,sum_q_d3_reg_n_79,sum_q_d3_reg_n_80,sum_q_d3_reg_n_81,sum_q_d3_reg_n_82,sum_q_d3_reg_n_83,sum_q_d3_reg_n_84,sum_q_d3_reg_n_85,sum_q_d3_reg_n_86,sum_q_d3_reg_n_87,sum_q_d3_reg_n_88,sum_q_d3_reg_n_89,sum_q_d3_reg_n_90,sum_q_d3_reg_n_91,sum_q_d3_reg_n_92,sum_q_d3_reg_n_93,sum_q_d3_reg_n_94,sum_q_d3_reg_n_95,sum_q_d3_reg_n_96,sum_q_d3_reg_n_97,sum_q_d3_reg_n_98,sum_q_d3_reg_n_99,sum_q_d3_reg_n_100,sum_q_d3_reg_n_101,sum_q_d3_reg_n_102,sum_q_d3_reg_n_103,sum_q_d3_reg_n_104,sum_q_d3_reg_n_105}),
        .PATTERNBDETECT(NLW_sum_q_d3_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_sum_q_d3_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_sum_q_d3_reg_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_sum_q_d3_reg_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_sum_q_d3_reg_XOROUT_UNCONNECTED[7:0]));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_92),
        .Q(zout_iq[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_91),
        .Q(zout_iq[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_90),
        .Q(zout_iq[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_89),
        .Q(zout_iq[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_88),
        .Q(zout_iq[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_87),
        .Q(zout_iq[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_86),
        .Q(zout_iq[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_85),
        .Q(zout_iq[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_84),
        .Q(zout_iq[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_83),
        .Q(zout_iq[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_82),
        .Q(zout_iq[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_81),
        .Q(zout_iq[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_80),
        .Q(zout_iq[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_79),
        .Q(zout_iq[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_78),
        .Q(zout_iq[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_77),
        .Q(zout_iq[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[0]),
        .Q(yin_i_d1[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[1]),
        .Q(yin_i_d1[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[2]),
        .Q(yin_i_d1[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[3]),
        .Q(yin_i_d1[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[4]),
        .Q(yin_i_d1[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[5]),
        .Q(yin_i_d1[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[6]),
        .Q(yin_i_d1[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[7]),
        .Q(yin_i_d1[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[8]),
        .Q(yin_i_d1[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[9]),
        .Q(yin_i_d1[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[10]),
        .Q(yin_i_d1[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[11]),
        .Q(yin_i_d1[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[12]),
        .Q(yin_i_d1[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[13]),
        .Q(yin_i_d1[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[14]),
        .Q(yin_i_d1[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[15]),
        .Q(yin_i_d1[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(1'b1),
        .Q(yin_q_d1[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[16]),
        .Q(yin_q_d1[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[17]),
        .Q(yin_q_d1[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[18]),
        .Q(yin_q_d1[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[19]),
        .Q(yin_q_d1[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[20]),
        .Q(yin_q_d1[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[21]),
        .Q(yin_q_d1[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[22]),
        .Q(yin_q_d1[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[23]),
        .Q(yin_q_d1[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[24]),
        .Q(yin_q_d1[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[25]),
        .Q(yin_q_d1[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[26]),
        .Q(yin_q_d1[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[27]),
        .Q(yin_q_d1[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[28]),
        .Q(yin_q_d1[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[29]),
        .Q(yin_q_d1[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[30]),
        .Q(yin_q_d1[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[31]),
        .Q(yin_q_d1[28]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "iq_scale_add" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__5
   (aclk,
    i_gain,
    q_gain,
    xin_iq,
    yin_iq,
    zout_iq);
  input aclk;
  input [15:0]i_gain;
  input [15:0]q_gain;
  input [31:0]xin_iq;
  input [31:0]yin_iq;
  output [31:0]zout_iq;

  wire aclk;
  (* RTL_KEEP = "yes" *) wire [17:0]ain_i_d0;
  (* RTL_KEEP = "yes" *) wire [17:0]ain_q_d0;
  wire sum_i_d3_reg_n_100;
  wire sum_i_d3_reg_n_101;
  wire sum_i_d3_reg_n_102;
  wire sum_i_d3_reg_n_103;
  wire sum_i_d3_reg_n_104;
  wire sum_i_d3_reg_n_105;
  wire sum_i_d3_reg_n_77;
  wire sum_i_d3_reg_n_78;
  wire sum_i_d3_reg_n_79;
  wire sum_i_d3_reg_n_80;
  wire sum_i_d3_reg_n_81;
  wire sum_i_d3_reg_n_82;
  wire sum_i_d3_reg_n_83;
  wire sum_i_d3_reg_n_84;
  wire sum_i_d3_reg_n_85;
  wire sum_i_d3_reg_n_86;
  wire sum_i_d3_reg_n_87;
  wire sum_i_d3_reg_n_88;
  wire sum_i_d3_reg_n_89;
  wire sum_i_d3_reg_n_90;
  wire sum_i_d3_reg_n_91;
  wire sum_i_d3_reg_n_92;
  wire sum_i_d3_reg_n_93;
  wire sum_i_d3_reg_n_94;
  wire sum_i_d3_reg_n_95;
  wire sum_i_d3_reg_n_96;
  wire sum_i_d3_reg_n_97;
  wire sum_i_d3_reg_n_98;
  wire sum_i_d3_reg_n_99;
  wire sum_q_d3_reg_n_100;
  wire sum_q_d3_reg_n_101;
  wire sum_q_d3_reg_n_102;
  wire sum_q_d3_reg_n_103;
  wire sum_q_d3_reg_n_104;
  wire sum_q_d3_reg_n_105;
  wire sum_q_d3_reg_n_77;
  wire sum_q_d3_reg_n_78;
  wire sum_q_d3_reg_n_79;
  wire sum_q_d3_reg_n_80;
  wire sum_q_d3_reg_n_81;
  wire sum_q_d3_reg_n_82;
  wire sum_q_d3_reg_n_83;
  wire sum_q_d3_reg_n_84;
  wire sum_q_d3_reg_n_85;
  wire sum_q_d3_reg_n_86;
  wire sum_q_d3_reg_n_87;
  wire sum_q_d3_reg_n_88;
  wire sum_q_d3_reg_n_89;
  wire sum_q_d3_reg_n_90;
  wire sum_q_d3_reg_n_91;
  wire sum_q_d3_reg_n_92;
  wire sum_q_d3_reg_n_93;
  wire sum_q_d3_reg_n_94;
  wire sum_q_d3_reg_n_95;
  wire sum_q_d3_reg_n_96;
  wire sum_q_d3_reg_n_97;
  wire sum_q_d3_reg_n_98;
  wire sum_q_d3_reg_n_99;
  wire [31:0]xin_iq;
  wire [28:13]yin_i_d1;
  wire [31:0]yin_iq;
  wire [28:12]yin_q_d1;
  wire [31:0]zout_iq;
  wire NLW_sum_i_d3_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_sum_i_d3_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_sum_i_d3_reg_OVERFLOW_UNCONNECTED;
  wire NLW_sum_i_d3_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_sum_i_d3_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_sum_i_d3_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_sum_i_d3_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_sum_i_d3_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_sum_i_d3_reg_CARRYOUT_UNCONNECTED;
  wire [47:29]NLW_sum_i_d3_reg_P_UNCONNECTED;
  wire [47:0]NLW_sum_i_d3_reg_PCOUT_UNCONNECTED;
  wire [7:0]NLW_sum_i_d3_reg_XOROUT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_OVERFLOW_UNCONNECTED;
  wire NLW_sum_q_d3_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_sum_q_d3_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_sum_q_d3_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_sum_q_d3_reg_CARRYOUT_UNCONNECTED;
  wire [47:29]NLW_sum_q_d3_reg_P_UNCONNECTED;
  wire [47:0]NLW_sum_q_d3_reg_PCOUT_UNCONNECTED;
  wire [7:0]NLW_sum_q_d3_reg_XOROUT_UNCONNECTED;

  assign ain_i_d0[15:0] = i_gain[15:0];
  assign ain_q_d0[15:0] = q_gain[15:0];
  LUT1 #(
    .INIT(2'h2)) 
    ain_i_d0_inst
       (.I0(ain_i_d0[15]),
        .O(ain_i_d0[17]));
  LUT1 #(
    .INIT(2'h2)) 
    ain_i_d0_inst__0
       (.I0(ain_i_d0[15]),
        .O(ain_i_d0[16]));
  LUT1 #(
    .INIT(2'h2)) 
    ain_q_d0_inst
       (.I0(ain_q_d0[15]),
        .O(ain_q_d0[17]));
  LUT1 #(
    .INIT(2'h2)) 
    ain_q_d0_inst__0
       (.I0(ain_q_d0[15]),
        .O(ain_q_d0[16]));
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    sum_i_d3_reg
       (.A({ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_sum_i_d3_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({xin_iq[15],xin_iq[15],xin_iq[15:0]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_sum_i_d3_reg_BCOUT_UNCONNECTED[17:0]),
        .C({yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1,yin_q_d1[12],1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_sum_i_d3_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_sum_i_d3_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b1),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b1),
        .CEC(1'b1),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b1),
        .CLK(aclk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_sum_i_d3_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_sum_i_d3_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_sum_i_d3_reg_P_UNCONNECTED[47:29],sum_i_d3_reg_n_77,sum_i_d3_reg_n_78,sum_i_d3_reg_n_79,sum_i_d3_reg_n_80,sum_i_d3_reg_n_81,sum_i_d3_reg_n_82,sum_i_d3_reg_n_83,sum_i_d3_reg_n_84,sum_i_d3_reg_n_85,sum_i_d3_reg_n_86,sum_i_d3_reg_n_87,sum_i_d3_reg_n_88,sum_i_d3_reg_n_89,sum_i_d3_reg_n_90,sum_i_d3_reg_n_91,sum_i_d3_reg_n_92,sum_i_d3_reg_n_93,sum_i_d3_reg_n_94,sum_i_d3_reg_n_95,sum_i_d3_reg_n_96,sum_i_d3_reg_n_97,sum_i_d3_reg_n_98,sum_i_d3_reg_n_99,sum_i_d3_reg_n_100,sum_i_d3_reg_n_101,sum_i_d3_reg_n_102,sum_i_d3_reg_n_103,sum_i_d3_reg_n_104,sum_i_d3_reg_n_105}),
        .PATTERNBDETECT(NLW_sum_i_d3_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_sum_i_d3_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_sum_i_d3_reg_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_sum_i_d3_reg_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_sum_i_d3_reg_XOROUT_UNCONNECTED[7:0]));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_92),
        .Q(zout_iq[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_91),
        .Q(zout_iq[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_90),
        .Q(zout_iq[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_89),
        .Q(zout_iq[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_88),
        .Q(zout_iq[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_87),
        .Q(zout_iq[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_86),
        .Q(zout_iq[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_85),
        .Q(zout_iq[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_84),
        .Q(zout_iq[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_83),
        .Q(zout_iq[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_82),
        .Q(zout_iq[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_81),
        .Q(zout_iq[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_80),
        .Q(zout_iq[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_79),
        .Q(zout_iq[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_78),
        .Q(zout_iq[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_77),
        .Q(zout_iq[15]),
        .R(1'b0));
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    sum_q_d3_reg
       (.A({ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_sum_q_d3_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({xin_iq[31],xin_iq[31],xin_iq[31:16]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_sum_q_d3_reg_BCOUT_UNCONNECTED[17:0]),
        .C({yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_sum_q_d3_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_sum_q_d3_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b1),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b1),
        .CEC(1'b1),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b1),
        .CLK(aclk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_sum_q_d3_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_sum_q_d3_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_sum_q_d3_reg_P_UNCONNECTED[47:29],sum_q_d3_reg_n_77,sum_q_d3_reg_n_78,sum_q_d3_reg_n_79,sum_q_d3_reg_n_80,sum_q_d3_reg_n_81,sum_q_d3_reg_n_82,sum_q_d3_reg_n_83,sum_q_d3_reg_n_84,sum_q_d3_reg_n_85,sum_q_d3_reg_n_86,sum_q_d3_reg_n_87,sum_q_d3_reg_n_88,sum_q_d3_reg_n_89,sum_q_d3_reg_n_90,sum_q_d3_reg_n_91,sum_q_d3_reg_n_92,sum_q_d3_reg_n_93,sum_q_d3_reg_n_94,sum_q_d3_reg_n_95,sum_q_d3_reg_n_96,sum_q_d3_reg_n_97,sum_q_d3_reg_n_98,sum_q_d3_reg_n_99,sum_q_d3_reg_n_100,sum_q_d3_reg_n_101,sum_q_d3_reg_n_102,sum_q_d3_reg_n_103,sum_q_d3_reg_n_104,sum_q_d3_reg_n_105}),
        .PATTERNBDETECT(NLW_sum_q_d3_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_sum_q_d3_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_sum_q_d3_reg_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_sum_q_d3_reg_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_sum_q_d3_reg_XOROUT_UNCONNECTED[7:0]));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_92),
        .Q(zout_iq[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_91),
        .Q(zout_iq[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_90),
        .Q(zout_iq[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_89),
        .Q(zout_iq[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_88),
        .Q(zout_iq[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_87),
        .Q(zout_iq[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_86),
        .Q(zout_iq[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_85),
        .Q(zout_iq[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_84),
        .Q(zout_iq[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_83),
        .Q(zout_iq[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_82),
        .Q(zout_iq[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_81),
        .Q(zout_iq[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_80),
        .Q(zout_iq[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_79),
        .Q(zout_iq[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_78),
        .Q(zout_iq[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_77),
        .Q(zout_iq[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[0]),
        .Q(yin_i_d1[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[1]),
        .Q(yin_i_d1[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[2]),
        .Q(yin_i_d1[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[3]),
        .Q(yin_i_d1[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[4]),
        .Q(yin_i_d1[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[5]),
        .Q(yin_i_d1[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[6]),
        .Q(yin_i_d1[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[7]),
        .Q(yin_i_d1[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[8]),
        .Q(yin_i_d1[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[9]),
        .Q(yin_i_d1[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[10]),
        .Q(yin_i_d1[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[11]),
        .Q(yin_i_d1[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[12]),
        .Q(yin_i_d1[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[13]),
        .Q(yin_i_d1[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[14]),
        .Q(yin_i_d1[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[15]),
        .Q(yin_i_d1[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(1'b1),
        .Q(yin_q_d1[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[16]),
        .Q(yin_q_d1[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[17]),
        .Q(yin_q_d1[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[18]),
        .Q(yin_q_d1[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[19]),
        .Q(yin_q_d1[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[20]),
        .Q(yin_q_d1[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[21]),
        .Q(yin_q_d1[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[22]),
        .Q(yin_q_d1[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[23]),
        .Q(yin_q_d1[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[24]),
        .Q(yin_q_d1[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[25]),
        .Q(yin_q_d1[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[26]),
        .Q(yin_q_d1[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[27]),
        .Q(yin_q_d1[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[28]),
        .Q(yin_q_d1[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[29]),
        .Q(yin_q_d1[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[30]),
        .Q(yin_q_d1[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[31]),
        .Q(yin_q_d1[28]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "iq_scale_add" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__6
   (aclk,
    i_gain,
    q_gain,
    xin_iq,
    yin_iq,
    zout_iq);
  input aclk;
  input [15:0]i_gain;
  input [15:0]q_gain;
  input [31:0]xin_iq;
  input [31:0]yin_iq;
  output [31:0]zout_iq;

  wire aclk;
  (* RTL_KEEP = "yes" *) wire [17:0]ain_i_d0;
  (* RTL_KEEP = "yes" *) wire [17:0]ain_q_d0;
  wire sum_i_d3_reg_n_100;
  wire sum_i_d3_reg_n_101;
  wire sum_i_d3_reg_n_102;
  wire sum_i_d3_reg_n_103;
  wire sum_i_d3_reg_n_104;
  wire sum_i_d3_reg_n_105;
  wire sum_i_d3_reg_n_77;
  wire sum_i_d3_reg_n_78;
  wire sum_i_d3_reg_n_79;
  wire sum_i_d3_reg_n_80;
  wire sum_i_d3_reg_n_81;
  wire sum_i_d3_reg_n_82;
  wire sum_i_d3_reg_n_83;
  wire sum_i_d3_reg_n_84;
  wire sum_i_d3_reg_n_85;
  wire sum_i_d3_reg_n_86;
  wire sum_i_d3_reg_n_87;
  wire sum_i_d3_reg_n_88;
  wire sum_i_d3_reg_n_89;
  wire sum_i_d3_reg_n_90;
  wire sum_i_d3_reg_n_91;
  wire sum_i_d3_reg_n_92;
  wire sum_i_d3_reg_n_93;
  wire sum_i_d3_reg_n_94;
  wire sum_i_d3_reg_n_95;
  wire sum_i_d3_reg_n_96;
  wire sum_i_d3_reg_n_97;
  wire sum_i_d3_reg_n_98;
  wire sum_i_d3_reg_n_99;
  wire sum_q_d3_reg_n_100;
  wire sum_q_d3_reg_n_101;
  wire sum_q_d3_reg_n_102;
  wire sum_q_d3_reg_n_103;
  wire sum_q_d3_reg_n_104;
  wire sum_q_d3_reg_n_105;
  wire sum_q_d3_reg_n_77;
  wire sum_q_d3_reg_n_78;
  wire sum_q_d3_reg_n_79;
  wire sum_q_d3_reg_n_80;
  wire sum_q_d3_reg_n_81;
  wire sum_q_d3_reg_n_82;
  wire sum_q_d3_reg_n_83;
  wire sum_q_d3_reg_n_84;
  wire sum_q_d3_reg_n_85;
  wire sum_q_d3_reg_n_86;
  wire sum_q_d3_reg_n_87;
  wire sum_q_d3_reg_n_88;
  wire sum_q_d3_reg_n_89;
  wire sum_q_d3_reg_n_90;
  wire sum_q_d3_reg_n_91;
  wire sum_q_d3_reg_n_92;
  wire sum_q_d3_reg_n_93;
  wire sum_q_d3_reg_n_94;
  wire sum_q_d3_reg_n_95;
  wire sum_q_d3_reg_n_96;
  wire sum_q_d3_reg_n_97;
  wire sum_q_d3_reg_n_98;
  wire sum_q_d3_reg_n_99;
  wire [31:0]xin_iq;
  wire [28:13]yin_i_d1;
  wire [31:0]yin_iq;
  wire [28:12]yin_q_d1;
  wire [31:0]zout_iq;
  wire NLW_sum_i_d3_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_sum_i_d3_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_sum_i_d3_reg_OVERFLOW_UNCONNECTED;
  wire NLW_sum_i_d3_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_sum_i_d3_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_sum_i_d3_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_sum_i_d3_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_sum_i_d3_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_sum_i_d3_reg_CARRYOUT_UNCONNECTED;
  wire [47:29]NLW_sum_i_d3_reg_P_UNCONNECTED;
  wire [47:0]NLW_sum_i_d3_reg_PCOUT_UNCONNECTED;
  wire [7:0]NLW_sum_i_d3_reg_XOROUT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_OVERFLOW_UNCONNECTED;
  wire NLW_sum_q_d3_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_sum_q_d3_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_sum_q_d3_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_sum_q_d3_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_sum_q_d3_reg_CARRYOUT_UNCONNECTED;
  wire [47:29]NLW_sum_q_d3_reg_P_UNCONNECTED;
  wire [47:0]NLW_sum_q_d3_reg_PCOUT_UNCONNECTED;
  wire [7:0]NLW_sum_q_d3_reg_XOROUT_UNCONNECTED;

  assign ain_i_d0[15:0] = i_gain[15:0];
  assign ain_q_d0[15:0] = q_gain[15:0];
  LUT1 #(
    .INIT(2'h2)) 
    ain_i_d0_inst
       (.I0(ain_i_d0[15]),
        .O(ain_i_d0[17]));
  LUT1 #(
    .INIT(2'h2)) 
    ain_i_d0_inst__0
       (.I0(ain_i_d0[15]),
        .O(ain_i_d0[16]));
  LUT1 #(
    .INIT(2'h2)) 
    ain_q_d0_inst
       (.I0(ain_q_d0[15]),
        .O(ain_q_d0[17]));
  LUT1 #(
    .INIT(2'h2)) 
    ain_q_d0_inst__0
       (.I0(ain_q_d0[15]),
        .O(ain_q_d0[16]));
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    sum_i_d3_reg
       (.A({ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0[17],ain_i_d0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_sum_i_d3_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({xin_iq[15],xin_iq[15],xin_iq[15:0]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_sum_i_d3_reg_BCOUT_UNCONNECTED[17:0]),
        .C({yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1[28],yin_i_d1,yin_q_d1[12],1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_sum_i_d3_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_sum_i_d3_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b1),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b1),
        .CEC(1'b1),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b1),
        .CLK(aclk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_sum_i_d3_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_sum_i_d3_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_sum_i_d3_reg_P_UNCONNECTED[47:29],sum_i_d3_reg_n_77,sum_i_d3_reg_n_78,sum_i_d3_reg_n_79,sum_i_d3_reg_n_80,sum_i_d3_reg_n_81,sum_i_d3_reg_n_82,sum_i_d3_reg_n_83,sum_i_d3_reg_n_84,sum_i_d3_reg_n_85,sum_i_d3_reg_n_86,sum_i_d3_reg_n_87,sum_i_d3_reg_n_88,sum_i_d3_reg_n_89,sum_i_d3_reg_n_90,sum_i_d3_reg_n_91,sum_i_d3_reg_n_92,sum_i_d3_reg_n_93,sum_i_d3_reg_n_94,sum_i_d3_reg_n_95,sum_i_d3_reg_n_96,sum_i_d3_reg_n_97,sum_i_d3_reg_n_98,sum_i_d3_reg_n_99,sum_i_d3_reg_n_100,sum_i_d3_reg_n_101,sum_i_d3_reg_n_102,sum_i_d3_reg_n_103,sum_i_d3_reg_n_104,sum_i_d3_reg_n_105}),
        .PATTERNBDETECT(NLW_sum_i_d3_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_sum_i_d3_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_sum_i_d3_reg_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_sum_i_d3_reg_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_sum_i_d3_reg_XOROUT_UNCONNECTED[7:0]));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_92),
        .Q(zout_iq[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_91),
        .Q(zout_iq[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_90),
        .Q(zout_iq[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_89),
        .Q(zout_iq[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_88),
        .Q(zout_iq[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_87),
        .Q(zout_iq[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_86),
        .Q(zout_iq[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_85),
        .Q(zout_iq[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_84),
        .Q(zout_iq[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_83),
        .Q(zout_iq[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_82),
        .Q(zout_iq[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_81),
        .Q(zout_iq[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_80),
        .Q(zout_iq[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_79),
        .Q(zout_iq[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_78),
        .Q(zout_iq[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_i_d4_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_i_d3_reg_n_77),
        .Q(zout_iq[15]),
        .R(1'b0));
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    sum_q_d3_reg
       (.A({ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0[17],ain_q_d0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_sum_q_d3_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({xin_iq[31],xin_iq[31],xin_iq[31:16]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_sum_q_d3_reg_BCOUT_UNCONNECTED[17:0]),
        .C({yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1[28],yin_q_d1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_sum_q_d3_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_sum_q_d3_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b1),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b1),
        .CEC(1'b1),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b1),
        .CLK(aclk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_sum_q_d3_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_sum_q_d3_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_sum_q_d3_reg_P_UNCONNECTED[47:29],sum_q_d3_reg_n_77,sum_q_d3_reg_n_78,sum_q_d3_reg_n_79,sum_q_d3_reg_n_80,sum_q_d3_reg_n_81,sum_q_d3_reg_n_82,sum_q_d3_reg_n_83,sum_q_d3_reg_n_84,sum_q_d3_reg_n_85,sum_q_d3_reg_n_86,sum_q_d3_reg_n_87,sum_q_d3_reg_n_88,sum_q_d3_reg_n_89,sum_q_d3_reg_n_90,sum_q_d3_reg_n_91,sum_q_d3_reg_n_92,sum_q_d3_reg_n_93,sum_q_d3_reg_n_94,sum_q_d3_reg_n_95,sum_q_d3_reg_n_96,sum_q_d3_reg_n_97,sum_q_d3_reg_n_98,sum_q_d3_reg_n_99,sum_q_d3_reg_n_100,sum_q_d3_reg_n_101,sum_q_d3_reg_n_102,sum_q_d3_reg_n_103,sum_q_d3_reg_n_104,sum_q_d3_reg_n_105}),
        .PATTERNBDETECT(NLW_sum_q_d3_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_sum_q_d3_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_sum_q_d3_reg_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_sum_q_d3_reg_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_sum_q_d3_reg_XOROUT_UNCONNECTED[7:0]));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_92),
        .Q(zout_iq[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_91),
        .Q(zout_iq[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_90),
        .Q(zout_iq[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_89),
        .Q(zout_iq[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_88),
        .Q(zout_iq[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_87),
        .Q(zout_iq[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_86),
        .Q(zout_iq[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_85),
        .Q(zout_iq[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_84),
        .Q(zout_iq[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_83),
        .Q(zout_iq[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_82),
        .Q(zout_iq[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_81),
        .Q(zout_iq[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_80),
        .Q(zout_iq[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_79),
        .Q(zout_iq[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_78),
        .Q(zout_iq[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_q_d4_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum_q_d3_reg_n_77),
        .Q(zout_iq[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[0]),
        .Q(yin_i_d1[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[1]),
        .Q(yin_i_d1[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[2]),
        .Q(yin_i_d1[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[3]),
        .Q(yin_i_d1[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[4]),
        .Q(yin_i_d1[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[5]),
        .Q(yin_i_d1[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[6]),
        .Q(yin_i_d1[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[7]),
        .Q(yin_i_d1[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[8]),
        .Q(yin_i_d1[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[9]),
        .Q(yin_i_d1[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[10]),
        .Q(yin_i_d1[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[11]),
        .Q(yin_i_d1[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[12]),
        .Q(yin_i_d1[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[13]),
        .Q(yin_i_d1[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[14]),
        .Q(yin_i_d1[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_i_d1_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[15]),
        .Q(yin_i_d1[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(1'b1),
        .Q(yin_q_d1[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[16]),
        .Q(yin_q_d1[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[17]),
        .Q(yin_q_d1[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[18]),
        .Q(yin_q_d1[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[19]),
        .Q(yin_q_d1[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[20]),
        .Q(yin_q_d1[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[21]),
        .Q(yin_q_d1[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[22]),
        .Q(yin_q_d1[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[23]),
        .Q(yin_q_d1[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[24]),
        .Q(yin_q_d1[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[25]),
        .Q(yin_q_d1[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[26]),
        .Q(yin_q_d1[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[27]),
        .Q(yin_q_d1[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[28]),
        .Q(yin_q_d1[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[29]),
        .Q(yin_q_d1[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[30]),
        .Q(yin_q_d1[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \yin_q_d1_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(yin_iq[31]),
        .Q(yin_q_d1[28]),
        .R(1'b0));
endmodule

(* C_ANTENNAS = "1" *) (* C_HAS_GAIN = "1" *) (* C_OUTPUT_REG = "2" *) 
(* C_PHASES = "1" *) (* ORIG_REF_NAME = "iq_scale_add_wrap" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap
   (aclk,
    i_gain,
    q_gain,
    s_axis_din_tdata,
    s_axis_din_tuser,
    s_axis_din_tlast,
    s_axis_din_tvalid,
    m_axis_dout_tdata,
    m_axis_dout_tuser,
    m_axis_dout_tlast,
    m_axis_dout_tvalid);
  input aclk;
  input [15:0]i_gain;
  input [15:0]q_gain;
  input [31:0]s_axis_din_tdata;
  input [7:0]s_axis_din_tuser;
  input s_axis_din_tlast;
  input s_axis_din_tvalid;
  output [31:0]m_axis_dout_tdata;
  output [7:0]m_axis_dout_tuser;
  output m_axis_dout_tlast;
  output m_axis_dout_tvalid;

  wire aclk;
  wire [15:0]i_gain;
  wire [31:0]m_axis_dout_tdata;
  wire m_axis_dout_tlast;
  wire [7:0]m_axis_dout_tuser;
  wire m_axis_dout_tvalid;
  wire [15:0]q_gain;
  wire [31:0]s_axis_din_tdata;
  wire s_axis_din_tlast;
  wire [7:0]s_axis_din_tuser;
  wire s_axis_din_tvalid;
  wire [31:0]scale_tdata;

  dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add \g_gain.g_iq_scale[0].i_iq_scale 
       (.aclk(aclk),
        .i_gain(i_gain),
        .q_gain(q_gain),
        .xin_iq(s_axis_din_tdata),
        .yin_iq({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .zout_iq(scale_tdata));
  dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv \g_gain.i_tdata_pipe 
       (.D(scale_tdata),
        .aclk(aclk),
        .m_axis_dout_tdata(m_axis_dout_tdata));
  dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1 \g_gain.i_tlast_pipe 
       (.aclk(aclk),
        .m_axis_dout_tlast(m_axis_dout_tlast),
        .s_axis_din_tlast(s_axis_din_tlast));
  dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0 \g_gain.i_tuser_pipe 
       (.aclk(aclk),
        .m_axis_dout_tuser(m_axis_dout_tuser),
        .s_axis_din_tuser(s_axis_din_tuser));
  dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_0 \g_gain.i_tvalid_pipe 
       (.aclk(aclk),
        .m_axis_dout_tvalid(m_axis_dout_tvalid),
        .s_axis_din_tvalid(s_axis_din_tvalid));
endmodule

(* C_ANTENNAS = "1" *) (* C_HAS_GAIN = "1" *) (* C_OUTPUT_REG = "2" *) 
(* C_PHASES = "1" *) (* ORIG_REF_NAME = "iq_scale_add_wrap" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__4
   (aclk,
    i_gain,
    q_gain,
    s_axis_din_tdata,
    s_axis_din_tuser,
    s_axis_din_tlast,
    s_axis_din_tvalid,
    m_axis_dout_tdata,
    m_axis_dout_tuser,
    m_axis_dout_tlast,
    m_axis_dout_tvalid);
  input aclk;
  input [15:0]i_gain;
  input [15:0]q_gain;
  input [31:0]s_axis_din_tdata;
  input [7:0]s_axis_din_tuser;
  input s_axis_din_tlast;
  input s_axis_din_tvalid;
  output [31:0]m_axis_dout_tdata;
  output [7:0]m_axis_dout_tuser;
  output m_axis_dout_tlast;
  output m_axis_dout_tvalid;

  wire aclk;
  wire [15:0]i_gain;
  wire [31:0]m_axis_dout_tdata;
  wire m_axis_dout_tlast;
  wire [7:0]m_axis_dout_tuser;
  wire m_axis_dout_tvalid;
  wire [15:0]q_gain;
  wire [31:0]s_axis_din_tdata;
  wire s_axis_din_tlast;
  wire [7:0]s_axis_din_tuser;
  wire s_axis_din_tvalid;
  wire [31:0]scale_tdata;

  dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__4 \g_gain.g_iq_scale[0].i_iq_scale 
       (.aclk(aclk),
        .i_gain(i_gain),
        .q_gain(q_gain),
        .xin_iq(s_axis_din_tdata),
        .yin_iq({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .zout_iq(scale_tdata));
  dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_9 \g_gain.i_tdata_pipe 
       (.aclk(aclk),
        .din(scale_tdata),
        .m_axis_dout_tdata(m_axis_dout_tdata));
  dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_10 \g_gain.i_tlast_pipe 
       (.aclk(aclk),
        .m_axis_dout_tlast(m_axis_dout_tlast),
        .s_axis_din_tlast(s_axis_din_tlast));
  dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_11 \g_gain.i_tuser_pipe 
       (.aclk(aclk),
        .m_axis_dout_tuser(m_axis_dout_tuser),
        .s_axis_din_tuser(s_axis_din_tuser));
  dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_12 \g_gain.i_tvalid_pipe 
       (.aclk(aclk),
        .m_axis_dout_tvalid(m_axis_dout_tvalid),
        .s_axis_din_tvalid(s_axis_din_tvalid));
endmodule

(* C_ANTENNAS = "1" *) (* C_HAS_GAIN = "1" *) (* C_OUTPUT_REG = "2" *) 
(* C_PHASES = "1" *) (* ORIG_REF_NAME = "iq_scale_add_wrap" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__5
   (aclk,
    i_gain,
    q_gain,
    s_axis_din_tdata,
    s_axis_din_tuser,
    s_axis_din_tlast,
    s_axis_din_tvalid,
    m_axis_dout_tdata,
    m_axis_dout_tuser,
    m_axis_dout_tlast,
    m_axis_dout_tvalid);
  input aclk;
  input [15:0]i_gain;
  input [15:0]q_gain;
  input [31:0]s_axis_din_tdata;
  input [7:0]s_axis_din_tuser;
  input s_axis_din_tlast;
  input s_axis_din_tvalid;
  output [31:0]m_axis_dout_tdata;
  output [7:0]m_axis_dout_tuser;
  output m_axis_dout_tlast;
  output m_axis_dout_tvalid;

  wire aclk;
  wire [15:0]i_gain;
  wire [31:0]m_axis_dout_tdata;
  wire m_axis_dout_tlast;
  wire [7:0]m_axis_dout_tuser;
  wire m_axis_dout_tvalid;
  wire [15:0]q_gain;
  wire [31:0]s_axis_din_tdata;
  wire s_axis_din_tlast;
  wire [7:0]s_axis_din_tuser;
  wire s_axis_din_tvalid;
  wire [31:0]scale_tdata;

  dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__5 \g_gain.g_iq_scale[0].i_iq_scale 
       (.aclk(aclk),
        .i_gain(i_gain),
        .q_gain(q_gain),
        .xin_iq(s_axis_din_tdata),
        .yin_iq({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .zout_iq(scale_tdata));
  dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_5 \g_gain.i_tdata_pipe 
       (.aclk(aclk),
        .din(scale_tdata),
        .m_axis_dout_tdata(m_axis_dout_tdata));
  dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_6 \g_gain.i_tlast_pipe 
       (.aclk(aclk),
        .m_axis_dout_tlast(m_axis_dout_tlast),
        .s_axis_din_tlast(s_axis_din_tlast));
  dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_7 \g_gain.i_tuser_pipe 
       (.aclk(aclk),
        .m_axis_dout_tuser(m_axis_dout_tuser),
        .s_axis_din_tuser(s_axis_din_tuser));
  dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_8 \g_gain.i_tvalid_pipe 
       (.aclk(aclk),
        .m_axis_dout_tvalid(m_axis_dout_tvalid),
        .s_axis_din_tvalid(s_axis_din_tvalid));
endmodule

(* C_ANTENNAS = "1" *) (* C_HAS_GAIN = "1" *) (* C_OUTPUT_REG = "2" *) 
(* C_PHASES = "1" *) (* ORIG_REF_NAME = "iq_scale_add_wrap" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add_wrap__6
   (aclk,
    i_gain,
    q_gain,
    s_axis_din_tdata,
    s_axis_din_tuser,
    s_axis_din_tlast,
    s_axis_din_tvalid,
    m_axis_dout_tdata,
    m_axis_dout_tuser,
    m_axis_dout_tlast,
    m_axis_dout_tvalid);
  input aclk;
  input [15:0]i_gain;
  input [15:0]q_gain;
  input [31:0]s_axis_din_tdata;
  input [7:0]s_axis_din_tuser;
  input s_axis_din_tlast;
  input s_axis_din_tvalid;
  output [31:0]m_axis_dout_tdata;
  output [7:0]m_axis_dout_tuser;
  output m_axis_dout_tlast;
  output m_axis_dout_tvalid;

  wire aclk;
  wire [15:0]i_gain;
  wire [31:0]m_axis_dout_tdata;
  wire m_axis_dout_tlast;
  wire [7:0]m_axis_dout_tuser;
  wire m_axis_dout_tvalid;
  wire [15:0]q_gain;
  wire [31:0]s_axis_din_tdata;
  wire s_axis_din_tlast;
  wire [7:0]s_axis_din_tuser;
  wire s_axis_din_tvalid;
  wire [31:0]scale_tdata;

  dpd_jesd_dfe_gain_ctrl_0_0_iq_scale_add__6 \g_gain.g_iq_scale[0].i_iq_scale 
       (.aclk(aclk),
        .i_gain(i_gain),
        .q_gain(q_gain),
        .xin_iq(s_axis_din_tdata),
        .yin_iq({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .zout_iq(scale_tdata));
  dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_1 \g_gain.i_tdata_pipe 
       (.aclk(aclk),
        .din(scale_tdata),
        .m_axis_dout_tdata(m_axis_dout_tdata));
  dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_2 \g_gain.i_tlast_pipe 
       (.aclk(aclk),
        .m_axis_dout_tlast(m_axis_dout_tlast),
        .s_axis_din_tlast(s_axis_din_tlast));
  dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_3 \g_gain.i_tuser_pipe 
       (.aclk(aclk),
        .m_axis_dout_tuser(m_axis_dout_tuser),
        .s_axis_din_tuser(s_axis_din_tuser));
  dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_4 \g_gain.i_tvalid_pipe 
       (.aclk(aclk),
        .m_axis_dout_tvalid(m_axis_dout_tvalid),
        .s_axis_din_tvalid(s_axis_din_tvalid));
endmodule

(* ORIG_REF_NAME = "util_del_slv" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv
   (m_axis_dout_tdata,
    D,
    aclk);
  output [31:0]m_axis_dout_tdata;
  input [31:0]D;
  input aclk;

  wire [31:0]D;
  wire [31:0]\G1.p_reg[0] ;
  wire aclk;
  wire [31:0]m_axis_dout_tdata;

  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[0]),
        .Q(\G1.p_reg[0] [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][10] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[10]),
        .Q(\G1.p_reg[0] [10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][11] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[11]),
        .Q(\G1.p_reg[0] [11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][12] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[12]),
        .Q(\G1.p_reg[0] [12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][13] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[13]),
        .Q(\G1.p_reg[0] [13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][14] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[14]),
        .Q(\G1.p_reg[0] [14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][15] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[15]),
        .Q(\G1.p_reg[0] [15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][16] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[16]),
        .Q(\G1.p_reg[0] [16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][17] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[17]),
        .Q(\G1.p_reg[0] [17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][18] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[18]),
        .Q(\G1.p_reg[0] [18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][19] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[19]),
        .Q(\G1.p_reg[0] [19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][1] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[1]),
        .Q(\G1.p_reg[0] [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][20] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[20]),
        .Q(\G1.p_reg[0] [20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][21] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[21]),
        .Q(\G1.p_reg[0] [21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][22] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[22]),
        .Q(\G1.p_reg[0] [22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][23] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[23]),
        .Q(\G1.p_reg[0] [23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][24] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[24]),
        .Q(\G1.p_reg[0] [24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][25] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[25]),
        .Q(\G1.p_reg[0] [25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][26] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[26]),
        .Q(\G1.p_reg[0] [26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][27] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[27]),
        .Q(\G1.p_reg[0] [27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][28] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[28]),
        .Q(\G1.p_reg[0] [28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][29] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[29]),
        .Q(\G1.p_reg[0] [29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][2] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[2]),
        .Q(\G1.p_reg[0] [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][30] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[30]),
        .Q(\G1.p_reg[0] [30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][31] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[31]),
        .Q(\G1.p_reg[0] [31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][3] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[3]),
        .Q(\G1.p_reg[0] [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][4] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[4]),
        .Q(\G1.p_reg[0] [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][5] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[5]),
        .Q(\G1.p_reg[0] [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][6] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[6]),
        .Q(\G1.p_reg[0] [6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[7]),
        .Q(\G1.p_reg[0] [7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][8] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[8]),
        .Q(\G1.p_reg[0] [8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][9] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[9]),
        .Q(\G1.p_reg[0] [9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [0]),
        .Q(m_axis_dout_tdata[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][10] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [10]),
        .Q(m_axis_dout_tdata[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][11] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [11]),
        .Q(m_axis_dout_tdata[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][12] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [12]),
        .Q(m_axis_dout_tdata[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][13] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [13]),
        .Q(m_axis_dout_tdata[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][14] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [14]),
        .Q(m_axis_dout_tdata[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][15] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [15]),
        .Q(m_axis_dout_tdata[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][16] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [16]),
        .Q(m_axis_dout_tdata[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][17] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [17]),
        .Q(m_axis_dout_tdata[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][18] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [18]),
        .Q(m_axis_dout_tdata[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][19] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [19]),
        .Q(m_axis_dout_tdata[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [1]),
        .Q(m_axis_dout_tdata[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][20] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [20]),
        .Q(m_axis_dout_tdata[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][21] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [21]),
        .Q(m_axis_dout_tdata[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][22] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [22]),
        .Q(m_axis_dout_tdata[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][23] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [23]),
        .Q(m_axis_dout_tdata[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][24] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [24]),
        .Q(m_axis_dout_tdata[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][25] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [25]),
        .Q(m_axis_dout_tdata[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][26] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [26]),
        .Q(m_axis_dout_tdata[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][27] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [27]),
        .Q(m_axis_dout_tdata[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][28] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [28]),
        .Q(m_axis_dout_tdata[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][29] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [29]),
        .Q(m_axis_dout_tdata[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [2]),
        .Q(m_axis_dout_tdata[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][30] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [30]),
        .Q(m_axis_dout_tdata[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][31] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [31]),
        .Q(m_axis_dout_tdata[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [3]),
        .Q(m_axis_dout_tdata[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][4] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [4]),
        .Q(m_axis_dout_tdata[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][5] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [5]),
        .Q(m_axis_dout_tdata[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [6]),
        .Q(m_axis_dout_tdata[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [7]),
        .Q(m_axis_dout_tdata[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][8] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [8]),
        .Q(m_axis_dout_tdata[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][9] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [9]),
        .Q(m_axis_dout_tdata[9]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "util_del_slv" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_1
   (m_axis_dout_tdata,
    din,
    aclk);
  output [31:0]m_axis_dout_tdata;
  input [31:0]din;
  input aclk;

  wire [31:0]\G1.p_reg[0] ;
  wire aclk;
  wire [31:0]din;
  wire [31:0]m_axis_dout_tdata;

  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[0]),
        .Q(\G1.p_reg[0] [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][10] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[10]),
        .Q(\G1.p_reg[0] [10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][11] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[11]),
        .Q(\G1.p_reg[0] [11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][12] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[12]),
        .Q(\G1.p_reg[0] [12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][13] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[13]),
        .Q(\G1.p_reg[0] [13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][14] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[14]),
        .Q(\G1.p_reg[0] [14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][15] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[15]),
        .Q(\G1.p_reg[0] [15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][16] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[16]),
        .Q(\G1.p_reg[0] [16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][17] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[17]),
        .Q(\G1.p_reg[0] [17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][18] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[18]),
        .Q(\G1.p_reg[0] [18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][19] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[19]),
        .Q(\G1.p_reg[0] [19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][1] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[1]),
        .Q(\G1.p_reg[0] [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][20] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[20]),
        .Q(\G1.p_reg[0] [20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][21] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[21]),
        .Q(\G1.p_reg[0] [21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][22] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[22]),
        .Q(\G1.p_reg[0] [22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][23] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[23]),
        .Q(\G1.p_reg[0] [23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][24] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[24]),
        .Q(\G1.p_reg[0] [24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][25] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[25]),
        .Q(\G1.p_reg[0] [25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][26] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[26]),
        .Q(\G1.p_reg[0] [26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][27] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[27]),
        .Q(\G1.p_reg[0] [27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][28] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[28]),
        .Q(\G1.p_reg[0] [28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][29] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[29]),
        .Q(\G1.p_reg[0] [29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][2] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[2]),
        .Q(\G1.p_reg[0] [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][30] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[30]),
        .Q(\G1.p_reg[0] [30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][31] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[31]),
        .Q(\G1.p_reg[0] [31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][3] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[3]),
        .Q(\G1.p_reg[0] [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][4] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[4]),
        .Q(\G1.p_reg[0] [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][5] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[5]),
        .Q(\G1.p_reg[0] [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][6] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[6]),
        .Q(\G1.p_reg[0] [6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[7]),
        .Q(\G1.p_reg[0] [7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][8] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[8]),
        .Q(\G1.p_reg[0] [8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][9] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[9]),
        .Q(\G1.p_reg[0] [9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [0]),
        .Q(m_axis_dout_tdata[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][10] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [10]),
        .Q(m_axis_dout_tdata[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][11] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [11]),
        .Q(m_axis_dout_tdata[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][12] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [12]),
        .Q(m_axis_dout_tdata[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][13] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [13]),
        .Q(m_axis_dout_tdata[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][14] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [14]),
        .Q(m_axis_dout_tdata[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][15] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [15]),
        .Q(m_axis_dout_tdata[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][16] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [16]),
        .Q(m_axis_dout_tdata[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][17] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [17]),
        .Q(m_axis_dout_tdata[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][18] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [18]),
        .Q(m_axis_dout_tdata[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][19] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [19]),
        .Q(m_axis_dout_tdata[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [1]),
        .Q(m_axis_dout_tdata[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][20] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [20]),
        .Q(m_axis_dout_tdata[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][21] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [21]),
        .Q(m_axis_dout_tdata[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][22] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [22]),
        .Q(m_axis_dout_tdata[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][23] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [23]),
        .Q(m_axis_dout_tdata[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][24] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [24]),
        .Q(m_axis_dout_tdata[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][25] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [25]),
        .Q(m_axis_dout_tdata[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][26] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [26]),
        .Q(m_axis_dout_tdata[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][27] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [27]),
        .Q(m_axis_dout_tdata[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][28] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [28]),
        .Q(m_axis_dout_tdata[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][29] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [29]),
        .Q(m_axis_dout_tdata[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [2]),
        .Q(m_axis_dout_tdata[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][30] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [30]),
        .Q(m_axis_dout_tdata[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][31] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [31]),
        .Q(m_axis_dout_tdata[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [3]),
        .Q(m_axis_dout_tdata[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][4] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [4]),
        .Q(m_axis_dout_tdata[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][5] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [5]),
        .Q(m_axis_dout_tdata[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [6]),
        .Q(m_axis_dout_tdata[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [7]),
        .Q(m_axis_dout_tdata[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][8] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [8]),
        .Q(m_axis_dout_tdata[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][9] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [9]),
        .Q(m_axis_dout_tdata[9]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "util_del_slv" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_5
   (m_axis_dout_tdata,
    din,
    aclk);
  output [31:0]m_axis_dout_tdata;
  input [31:0]din;
  input aclk;

  wire [31:0]\G1.p_reg[0] ;
  wire aclk;
  wire [31:0]din;
  wire [31:0]m_axis_dout_tdata;

  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[0]),
        .Q(\G1.p_reg[0] [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][10] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[10]),
        .Q(\G1.p_reg[0] [10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][11] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[11]),
        .Q(\G1.p_reg[0] [11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][12] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[12]),
        .Q(\G1.p_reg[0] [12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][13] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[13]),
        .Q(\G1.p_reg[0] [13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][14] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[14]),
        .Q(\G1.p_reg[0] [14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][15] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[15]),
        .Q(\G1.p_reg[0] [15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][16] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[16]),
        .Q(\G1.p_reg[0] [16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][17] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[17]),
        .Q(\G1.p_reg[0] [17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][18] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[18]),
        .Q(\G1.p_reg[0] [18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][19] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[19]),
        .Q(\G1.p_reg[0] [19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][1] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[1]),
        .Q(\G1.p_reg[0] [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][20] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[20]),
        .Q(\G1.p_reg[0] [20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][21] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[21]),
        .Q(\G1.p_reg[0] [21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][22] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[22]),
        .Q(\G1.p_reg[0] [22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][23] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[23]),
        .Q(\G1.p_reg[0] [23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][24] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[24]),
        .Q(\G1.p_reg[0] [24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][25] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[25]),
        .Q(\G1.p_reg[0] [25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][26] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[26]),
        .Q(\G1.p_reg[0] [26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][27] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[27]),
        .Q(\G1.p_reg[0] [27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][28] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[28]),
        .Q(\G1.p_reg[0] [28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][29] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[29]),
        .Q(\G1.p_reg[0] [29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][2] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[2]),
        .Q(\G1.p_reg[0] [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][30] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[30]),
        .Q(\G1.p_reg[0] [30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][31] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[31]),
        .Q(\G1.p_reg[0] [31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][3] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[3]),
        .Q(\G1.p_reg[0] [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][4] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[4]),
        .Q(\G1.p_reg[0] [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][5] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[5]),
        .Q(\G1.p_reg[0] [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][6] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[6]),
        .Q(\G1.p_reg[0] [6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[7]),
        .Q(\G1.p_reg[0] [7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][8] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[8]),
        .Q(\G1.p_reg[0] [8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][9] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[9]),
        .Q(\G1.p_reg[0] [9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [0]),
        .Q(m_axis_dout_tdata[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][10] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [10]),
        .Q(m_axis_dout_tdata[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][11] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [11]),
        .Q(m_axis_dout_tdata[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][12] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [12]),
        .Q(m_axis_dout_tdata[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][13] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [13]),
        .Q(m_axis_dout_tdata[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][14] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [14]),
        .Q(m_axis_dout_tdata[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][15] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [15]),
        .Q(m_axis_dout_tdata[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][16] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [16]),
        .Q(m_axis_dout_tdata[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][17] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [17]),
        .Q(m_axis_dout_tdata[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][18] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [18]),
        .Q(m_axis_dout_tdata[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][19] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [19]),
        .Q(m_axis_dout_tdata[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [1]),
        .Q(m_axis_dout_tdata[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][20] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [20]),
        .Q(m_axis_dout_tdata[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][21] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [21]),
        .Q(m_axis_dout_tdata[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][22] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [22]),
        .Q(m_axis_dout_tdata[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][23] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [23]),
        .Q(m_axis_dout_tdata[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][24] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [24]),
        .Q(m_axis_dout_tdata[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][25] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [25]),
        .Q(m_axis_dout_tdata[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][26] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [26]),
        .Q(m_axis_dout_tdata[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][27] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [27]),
        .Q(m_axis_dout_tdata[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][28] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [28]),
        .Q(m_axis_dout_tdata[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][29] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [29]),
        .Q(m_axis_dout_tdata[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [2]),
        .Q(m_axis_dout_tdata[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][30] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [30]),
        .Q(m_axis_dout_tdata[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][31] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [31]),
        .Q(m_axis_dout_tdata[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [3]),
        .Q(m_axis_dout_tdata[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][4] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [4]),
        .Q(m_axis_dout_tdata[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][5] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [5]),
        .Q(m_axis_dout_tdata[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [6]),
        .Q(m_axis_dout_tdata[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [7]),
        .Q(m_axis_dout_tdata[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][8] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [8]),
        .Q(m_axis_dout_tdata[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][9] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [9]),
        .Q(m_axis_dout_tdata[9]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "util_del_slv" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv_9
   (m_axis_dout_tdata,
    din,
    aclk);
  output [31:0]m_axis_dout_tdata;
  input [31:0]din;
  input aclk;

  wire [31:0]\G1.p_reg[0] ;
  wire aclk;
  wire [31:0]din;
  wire [31:0]m_axis_dout_tdata;

  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[0]),
        .Q(\G1.p_reg[0] [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][10] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[10]),
        .Q(\G1.p_reg[0] [10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][11] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[11]),
        .Q(\G1.p_reg[0] [11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][12] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[12]),
        .Q(\G1.p_reg[0] [12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][13] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[13]),
        .Q(\G1.p_reg[0] [13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][14] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[14]),
        .Q(\G1.p_reg[0] [14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][15] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[15]),
        .Q(\G1.p_reg[0] [15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][16] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[16]),
        .Q(\G1.p_reg[0] [16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][17] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[17]),
        .Q(\G1.p_reg[0] [17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][18] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[18]),
        .Q(\G1.p_reg[0] [18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][19] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[19]),
        .Q(\G1.p_reg[0] [19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][1] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[1]),
        .Q(\G1.p_reg[0] [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][20] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[20]),
        .Q(\G1.p_reg[0] [20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][21] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[21]),
        .Q(\G1.p_reg[0] [21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][22] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[22]),
        .Q(\G1.p_reg[0] [22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][23] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[23]),
        .Q(\G1.p_reg[0] [23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][24] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[24]),
        .Q(\G1.p_reg[0] [24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][25] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[25]),
        .Q(\G1.p_reg[0] [25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][26] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[26]),
        .Q(\G1.p_reg[0] [26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][27] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[27]),
        .Q(\G1.p_reg[0] [27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][28] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[28]),
        .Q(\G1.p_reg[0] [28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][29] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[29]),
        .Q(\G1.p_reg[0] [29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][2] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[2]),
        .Q(\G1.p_reg[0] [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][30] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[30]),
        .Q(\G1.p_reg[0] [30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][31] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[31]),
        .Q(\G1.p_reg[0] [31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][3] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[3]),
        .Q(\G1.p_reg[0] [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][4] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[4]),
        .Q(\G1.p_reg[0] [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][5] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[5]),
        .Q(\G1.p_reg[0] [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][6] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[6]),
        .Q(\G1.p_reg[0] [6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[7]),
        .Q(\G1.p_reg[0] [7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][8] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[8]),
        .Q(\G1.p_reg[0] [8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][9] 
       (.C(aclk),
        .CE(1'b1),
        .D(din[9]),
        .Q(\G1.p_reg[0] [9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [0]),
        .Q(m_axis_dout_tdata[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][10] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [10]),
        .Q(m_axis_dout_tdata[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][11] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [11]),
        .Q(m_axis_dout_tdata[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][12] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [12]),
        .Q(m_axis_dout_tdata[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][13] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [13]),
        .Q(m_axis_dout_tdata[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][14] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [14]),
        .Q(m_axis_dout_tdata[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][15] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [15]),
        .Q(m_axis_dout_tdata[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][16] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [16]),
        .Q(m_axis_dout_tdata[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][17] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [17]),
        .Q(m_axis_dout_tdata[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][18] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [18]),
        .Q(m_axis_dout_tdata[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][19] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [19]),
        .Q(m_axis_dout_tdata[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [1]),
        .Q(m_axis_dout_tdata[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][20] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [20]),
        .Q(m_axis_dout_tdata[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][21] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [21]),
        .Q(m_axis_dout_tdata[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][22] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [22]),
        .Q(m_axis_dout_tdata[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][23] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [23]),
        .Q(m_axis_dout_tdata[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][24] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [24]),
        .Q(m_axis_dout_tdata[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][25] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [25]),
        .Q(m_axis_dout_tdata[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][26] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [26]),
        .Q(m_axis_dout_tdata[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][27] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [27]),
        .Q(m_axis_dout_tdata[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][28] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [28]),
        .Q(m_axis_dout_tdata[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][29] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [29]),
        .Q(m_axis_dout_tdata[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [2]),
        .Q(m_axis_dout_tdata[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][30] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [30]),
        .Q(m_axis_dout_tdata[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][31] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [31]),
        .Q(m_axis_dout_tdata[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [3]),
        .Q(m_axis_dout_tdata[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][4] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [4]),
        .Q(m_axis_dout_tdata[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][5] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [5]),
        .Q(m_axis_dout_tdata[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [6]),
        .Q(m_axis_dout_tdata[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [7]),
        .Q(m_axis_dout_tdata[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][8] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [8]),
        .Q(m_axis_dout_tdata[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[1][9] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[0] [9]),
        .Q(m_axis_dout_tdata[9]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "util_del_slv" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0
   (m_axis_dout_tuser,
    aclk,
    s_axis_din_tuser);
  output [7:0]m_axis_dout_tuser;
  input aclk;
  input [7:0]s_axis_din_tuser;

  wire \G1.p_reg[4][0]_srl4_n_0 ;
  wire \G1.p_reg[4][1]_srl4_n_0 ;
  wire \G1.p_reg[4][2]_srl4_n_0 ;
  wire \G1.p_reg[4][3]_srl4_n_0 ;
  wire \G1.p_reg[4][4]_srl4_n_0 ;
  wire \G1.p_reg[4][5]_srl4_n_0 ;
  wire \G1.p_reg[4][6]_srl4_n_0 ;
  wire \G1.p_reg[4][7]_srl4_n_0 ;
  wire \G1.p_reg_n_0_[0][0] ;
  wire \G1.p_reg_n_0_[0][1] ;
  wire \G1.p_reg_n_0_[0][2] ;
  wire \G1.p_reg_n_0_[0][3] ;
  wire \G1.p_reg_n_0_[0][4] ;
  wire \G1.p_reg_n_0_[0][5] ;
  wire \G1.p_reg_n_0_[0][6] ;
  wire \G1.p_reg_n_0_[0][7] ;
  wire aclk;
  wire [7:0]m_axis_dout_tuser;
  wire [7:0]s_axis_din_tuser;

  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[0]),
        .Q(\G1.p_reg_n_0_[0][0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][1] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[1]),
        .Q(\G1.p_reg_n_0_[0][1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][2] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[2]),
        .Q(\G1.p_reg_n_0_[0][2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][3] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[3]),
        .Q(\G1.p_reg_n_0_[0][3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][4] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[4]),
        .Q(\G1.p_reg_n_0_[0][4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][5] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[5]),
        .Q(\G1.p_reg_n_0_[0][5] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][6] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[6]),
        .Q(\G1.p_reg_n_0_[0][6] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[7]),
        .Q(\G1.p_reg_n_0_[0][7] ),
        .R(1'b0));
  (* srl_bus_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][0]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][0]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][0] ),
        .Q(\G1.p_reg[4][0]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][1]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][1]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][1] ),
        .Q(\G1.p_reg[4][1]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][2]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][2]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][2] ),
        .Q(\G1.p_reg[4][2]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][3]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][3]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][3] ),
        .Q(\G1.p_reg[4][3]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][4]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][4]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][4] ),
        .Q(\G1.p_reg[4][4]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][5]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][5]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][5] ),
        .Q(\G1.p_reg[4][5]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][6]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][6]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][6] ),
        .Q(\G1.p_reg[4][6]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][7]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][7]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][7] ),
        .Q(\G1.p_reg[4][7]_srl4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][0]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][1]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][2]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][3]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][4] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][4]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][5] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][5]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][6]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][7]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[7]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "util_del_slv" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_11
   (m_axis_dout_tuser,
    aclk,
    s_axis_din_tuser);
  output [7:0]m_axis_dout_tuser;
  input aclk;
  input [7:0]s_axis_din_tuser;

  wire \G1.p_reg[4][0]_srl4_n_0 ;
  wire \G1.p_reg[4][1]_srl4_n_0 ;
  wire \G1.p_reg[4][2]_srl4_n_0 ;
  wire \G1.p_reg[4][3]_srl4_n_0 ;
  wire \G1.p_reg[4][4]_srl4_n_0 ;
  wire \G1.p_reg[4][5]_srl4_n_0 ;
  wire \G1.p_reg[4][6]_srl4_n_0 ;
  wire \G1.p_reg[4][7]_srl4_n_0 ;
  wire \G1.p_reg_n_0_[0][0] ;
  wire \G1.p_reg_n_0_[0][1] ;
  wire \G1.p_reg_n_0_[0][2] ;
  wire \G1.p_reg_n_0_[0][3] ;
  wire \G1.p_reg_n_0_[0][4] ;
  wire \G1.p_reg_n_0_[0][5] ;
  wire \G1.p_reg_n_0_[0][6] ;
  wire \G1.p_reg_n_0_[0][7] ;
  wire aclk;
  wire [7:0]m_axis_dout_tuser;
  wire [7:0]s_axis_din_tuser;

  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[0]),
        .Q(\G1.p_reg_n_0_[0][0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][1] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[1]),
        .Q(\G1.p_reg_n_0_[0][1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][2] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[2]),
        .Q(\G1.p_reg_n_0_[0][2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][3] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[3]),
        .Q(\G1.p_reg_n_0_[0][3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][4] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[4]),
        .Q(\G1.p_reg_n_0_[0][4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][5] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[5]),
        .Q(\G1.p_reg_n_0_[0][5] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][6] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[6]),
        .Q(\G1.p_reg_n_0_[0][6] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[7]),
        .Q(\G1.p_reg_n_0_[0][7] ),
        .R(1'b0));
  (* srl_bus_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][0]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][0]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][0] ),
        .Q(\G1.p_reg[4][0]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][1]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][1]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][1] ),
        .Q(\G1.p_reg[4][1]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][2]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][2]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][2] ),
        .Q(\G1.p_reg[4][2]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][3]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][3]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][3] ),
        .Q(\G1.p_reg[4][3]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][4]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][4]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][4] ),
        .Q(\G1.p_reg[4][4]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][5]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][5]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][5] ),
        .Q(\G1.p_reg[4][5]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][6]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][6]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][6] ),
        .Q(\G1.p_reg[4][6]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][7]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][7]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][7] ),
        .Q(\G1.p_reg[4][7]_srl4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][0]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][1]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][2]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][3]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][4] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][4]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][5] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][5]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][6]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][7]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[7]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "util_del_slv" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_3
   (m_axis_dout_tuser,
    aclk,
    s_axis_din_tuser);
  output [7:0]m_axis_dout_tuser;
  input aclk;
  input [7:0]s_axis_din_tuser;

  wire \G1.p_reg[4][0]_srl4_n_0 ;
  wire \G1.p_reg[4][1]_srl4_n_0 ;
  wire \G1.p_reg[4][2]_srl4_n_0 ;
  wire \G1.p_reg[4][3]_srl4_n_0 ;
  wire \G1.p_reg[4][4]_srl4_n_0 ;
  wire \G1.p_reg[4][5]_srl4_n_0 ;
  wire \G1.p_reg[4][6]_srl4_n_0 ;
  wire \G1.p_reg[4][7]_srl4_n_0 ;
  wire \G1.p_reg_n_0_[0][0] ;
  wire \G1.p_reg_n_0_[0][1] ;
  wire \G1.p_reg_n_0_[0][2] ;
  wire \G1.p_reg_n_0_[0][3] ;
  wire \G1.p_reg_n_0_[0][4] ;
  wire \G1.p_reg_n_0_[0][5] ;
  wire \G1.p_reg_n_0_[0][6] ;
  wire \G1.p_reg_n_0_[0][7] ;
  wire aclk;
  wire [7:0]m_axis_dout_tuser;
  wire [7:0]s_axis_din_tuser;

  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[0]),
        .Q(\G1.p_reg_n_0_[0][0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][1] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[1]),
        .Q(\G1.p_reg_n_0_[0][1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][2] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[2]),
        .Q(\G1.p_reg_n_0_[0][2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][3] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[3]),
        .Q(\G1.p_reg_n_0_[0][3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][4] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[4]),
        .Q(\G1.p_reg_n_0_[0][4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][5] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[5]),
        .Q(\G1.p_reg_n_0_[0][5] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][6] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[6]),
        .Q(\G1.p_reg_n_0_[0][6] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[7]),
        .Q(\G1.p_reg_n_0_[0][7] ),
        .R(1'b0));
  (* srl_bus_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][0]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][0]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][0] ),
        .Q(\G1.p_reg[4][0]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][1]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][1]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][1] ),
        .Q(\G1.p_reg[4][1]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][2]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][2]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][2] ),
        .Q(\G1.p_reg[4][2]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][3]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][3]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][3] ),
        .Q(\G1.p_reg[4][3]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][4]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][4]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][4] ),
        .Q(\G1.p_reg[4][4]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][5]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][5]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][5] ),
        .Q(\G1.p_reg[4][5]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][6]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][6]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][6] ),
        .Q(\G1.p_reg[4][6]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][7]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][7]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][7] ),
        .Q(\G1.p_reg[4][7]_srl4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][0]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][1]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][2]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][3]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][4] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][4]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][5] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][5]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][6]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][7]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[7]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "util_del_slv" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized0_7
   (m_axis_dout_tuser,
    aclk,
    s_axis_din_tuser);
  output [7:0]m_axis_dout_tuser;
  input aclk;
  input [7:0]s_axis_din_tuser;

  wire \G1.p_reg[4][0]_srl4_n_0 ;
  wire \G1.p_reg[4][1]_srl4_n_0 ;
  wire \G1.p_reg[4][2]_srl4_n_0 ;
  wire \G1.p_reg[4][3]_srl4_n_0 ;
  wire \G1.p_reg[4][4]_srl4_n_0 ;
  wire \G1.p_reg[4][5]_srl4_n_0 ;
  wire \G1.p_reg[4][6]_srl4_n_0 ;
  wire \G1.p_reg[4][7]_srl4_n_0 ;
  wire \G1.p_reg_n_0_[0][0] ;
  wire \G1.p_reg_n_0_[0][1] ;
  wire \G1.p_reg_n_0_[0][2] ;
  wire \G1.p_reg_n_0_[0][3] ;
  wire \G1.p_reg_n_0_[0][4] ;
  wire \G1.p_reg_n_0_[0][5] ;
  wire \G1.p_reg_n_0_[0][6] ;
  wire \G1.p_reg_n_0_[0][7] ;
  wire aclk;
  wire [7:0]m_axis_dout_tuser;
  wire [7:0]s_axis_din_tuser;

  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[0]),
        .Q(\G1.p_reg_n_0_[0][0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][1] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[1]),
        .Q(\G1.p_reg_n_0_[0][1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][2] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[2]),
        .Q(\G1.p_reg_n_0_[0][2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][3] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[3]),
        .Q(\G1.p_reg_n_0_[0][3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][4] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[4]),
        .Q(\G1.p_reg_n_0_[0][4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][5] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[5]),
        .Q(\G1.p_reg_n_0_[0][5] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][6] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[6]),
        .Q(\G1.p_reg_n_0_[0][6] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tuser[7]),
        .Q(\G1.p_reg_n_0_[0][7] ),
        .R(1'b0));
  (* srl_bus_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][0]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][0]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][0] ),
        .Q(\G1.p_reg[4][0]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][1]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][1]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][1] ),
        .Q(\G1.p_reg[4][1]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][2]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][2]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][2] ),
        .Q(\G1.p_reg[4][2]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][3]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][3]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][3] ),
        .Q(\G1.p_reg[4][3]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][4]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][4]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][4] ),
        .Q(\G1.p_reg[4][4]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][5]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][5]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][5] ),
        .Q(\G1.p_reg[4][5]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][6]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][6]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][6] ),
        .Q(\G1.p_reg[4][6]_srl4_n_0 ));
  (* srl_bus_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tuser_pipe/G1.p_reg[4][7]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][7]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][7] ),
        .Q(\G1.p_reg[4][7]_srl4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][0]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][1]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][2]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][3]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][4] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][4]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][5] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][5]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][6]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][7]_srl4_n_0 ),
        .Q(m_axis_dout_tuser[7]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "util_del_slv" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1
   (m_axis_dout_tlast,
    aclk,
    s_axis_din_tlast);
  output m_axis_dout_tlast;
  input aclk;
  input s_axis_din_tlast;

  wire \G1.p_reg[4][0]_srl4_n_0 ;
  wire \G1.p_reg_n_0_[0][0] ;
  wire aclk;
  wire m_axis_dout_tlast;
  wire s_axis_din_tlast;

  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tlast),
        .Q(\G1.p_reg_n_0_[0][0] ),
        .R(1'b0));
  (* srl_bus_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tlast_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tlast_pipe/G1.p_reg[4][0]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][0]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][0] ),
        .Q(\G1.p_reg[4][0]_srl4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][0]_srl4_n_0 ),
        .Q(m_axis_dout_tlast),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "util_del_slv" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_0
   (m_axis_dout_tvalid,
    aclk,
    s_axis_din_tvalid);
  output m_axis_dout_tvalid;
  input aclk;
  input s_axis_din_tvalid;

  wire \G1.p_reg[4][0]_srl4_n_0 ;
  wire \G1.p_reg_n_0_[0][0] ;
  wire aclk;
  wire m_axis_dout_tvalid;
  wire s_axis_din_tvalid;

  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tvalid),
        .Q(\G1.p_reg_n_0_[0][0] ),
        .R(1'b0));
  (* srl_bus_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tvalid_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[3].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tvalid_pipe/G1.p_reg[4][0]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][0]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][0] ),
        .Q(\G1.p_reg[4][0]_srl4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][0]_srl4_n_0 ),
        .Q(m_axis_dout_tvalid),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "util_del_slv" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_10
   (m_axis_dout_tlast,
    aclk,
    s_axis_din_tlast);
  output m_axis_dout_tlast;
  input aclk;
  input s_axis_din_tlast;

  wire \G1.p_reg[4][0]_srl4_n_0 ;
  wire \G1.p_reg_n_0_[0][0] ;
  wire aclk;
  wire m_axis_dout_tlast;
  wire s_axis_din_tlast;

  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tlast),
        .Q(\G1.p_reg_n_0_[0][0] ),
        .R(1'b0));
  (* srl_bus_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tlast_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tlast_pipe/G1.p_reg[4][0]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][0]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][0] ),
        .Q(\G1.p_reg[4][0]_srl4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][0]_srl4_n_0 ),
        .Q(m_axis_dout_tlast),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "util_del_slv" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_12
   (m_axis_dout_tvalid,
    aclk,
    s_axis_din_tvalid);
  output m_axis_dout_tvalid;
  input aclk;
  input s_axis_din_tvalid;

  wire \G1.p_reg[4][0]_srl4_n_0 ;
  wire \G1.p_reg_n_0_[0][0] ;
  wire aclk;
  wire m_axis_dout_tvalid;
  wire s_axis_din_tvalid;

  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tvalid),
        .Q(\G1.p_reg_n_0_[0][0] ),
        .R(1'b0));
  (* srl_bus_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tvalid_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[0].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tvalid_pipe/G1.p_reg[4][0]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][0]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][0] ),
        .Q(\G1.p_reg[4][0]_srl4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][0]_srl4_n_0 ),
        .Q(m_axis_dout_tvalid),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "util_del_slv" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_2
   (m_axis_dout_tlast,
    aclk,
    s_axis_din_tlast);
  output m_axis_dout_tlast;
  input aclk;
  input s_axis_din_tlast;

  wire \G1.p_reg[4][0]_srl4_n_0 ;
  wire \G1.p_reg_n_0_[0][0] ;
  wire aclk;
  wire m_axis_dout_tlast;
  wire s_axis_din_tlast;

  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tlast),
        .Q(\G1.p_reg_n_0_[0][0] ),
        .R(1'b0));
  (* srl_bus_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tlast_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tlast_pipe/G1.p_reg[4][0]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][0]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][0] ),
        .Q(\G1.p_reg[4][0]_srl4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][0]_srl4_n_0 ),
        .Q(m_axis_dout_tlast),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "util_del_slv" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_4
   (m_axis_dout_tvalid,
    aclk,
    s_axis_din_tvalid);
  output m_axis_dout_tvalid;
  input aclk;
  input s_axis_din_tvalid;

  wire \G1.p_reg[4][0]_srl4_n_0 ;
  wire \G1.p_reg_n_0_[0][0] ;
  wire aclk;
  wire m_axis_dout_tvalid;
  wire s_axis_din_tvalid;

  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tvalid),
        .Q(\G1.p_reg_n_0_[0][0] ),
        .R(1'b0));
  (* srl_bus_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tvalid_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[2].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tvalid_pipe/G1.p_reg[4][0]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][0]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][0] ),
        .Q(\G1.p_reg[4][0]_srl4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][0]_srl4_n_0 ),
        .Q(m_axis_dout_tvalid),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "util_del_slv" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_6
   (m_axis_dout_tlast,
    aclk,
    s_axis_din_tlast);
  output m_axis_dout_tlast;
  input aclk;
  input s_axis_din_tlast;

  wire \G1.p_reg[4][0]_srl4_n_0 ;
  wire \G1.p_reg_n_0_[0][0] ;
  wire aclk;
  wire m_axis_dout_tlast;
  wire s_axis_din_tlast;

  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tlast),
        .Q(\G1.p_reg_n_0_[0][0] ),
        .R(1'b0));
  (* srl_bus_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tlast_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tlast_pipe/G1.p_reg[4][0]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][0]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][0] ),
        .Q(\G1.p_reg[4][0]_srl4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][0]_srl4_n_0 ),
        .Q(m_axis_dout_tlast),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "util_del_slv" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_util_del_slv__parameterized1_8
   (m_axis_dout_tvalid,
    aclk,
    s_axis_din_tvalid);
  output m_axis_dout_tvalid;
  input aclk;
  input s_axis_din_tvalid;

  wire \G1.p_reg[4][0]_srl4_n_0 ;
  wire \G1.p_reg_n_0_[0][0] ;
  wire aclk;
  wire m_axis_dout_tvalid;
  wire s_axis_din_tvalid;

  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[0][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(s_axis_din_tvalid),
        .Q(\G1.p_reg_n_0_[0][0] ),
        .R(1'b0));
  (* srl_bus_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tvalid_pipe/G1.p_reg[4] " *) 
  (* srl_name = "\inst/g_ant[1].i_dfe_gain_ctrl_dp/i_gain_stage /\g_gain.i_tvalid_pipe/G1.p_reg[4][0]_srl4 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \G1.p_reg[4][0]_srl4 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(\G1.p_reg_n_0_[0][0] ),
        .Q(\G1.p_reg[4][0]_srl4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \G1.p_reg[5][0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\G1.p_reg[4][0]_srl4_n_0 ),
        .Q(m_axis_dout_tvalid),
        .R(1'b0));
endmodule

(* DEST_EXT_HSK = "0" *) (* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) 
(* ORIG_REF_NAME = "xpm_cdc_handshake" *) (* SIM_ASSERT_CHK = "0" *) (* SRC_SYNC_FF = "2" *) 
(* VERSION = "0" *) (* WIDTH = "32" *) (* XPM_MODULE = "TRUE" *) 
(* xpm_cdc = "HANDSHAKE" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake
   (src_clk,
    src_in,
    src_send,
    src_rcv,
    dest_clk,
    dest_out,
    dest_req,
    dest_ack);
  input src_clk;
  input [31:0]src_in;
  input src_send;
  output src_rcv;
  input dest_clk;
  output [31:0]dest_out;
  output dest_req;
  input dest_ack;

  wire dest_clk;
  (* DIRECT_ENABLE *) wire dest_hsdata_en;
  (* RTL_KEEP = "true" *) (* xpm_cdc = "HANDSHAKE" *) wire [31:0]dest_hsdata_ff;
  wire dest_req;
  wire dest_req_ff;
  wire dest_req_nxt;
  wire p_0_in;
  wire src_clk;
  wire [31:0]src_hsdata_ff;
  wire [31:0]src_in;
  wire src_rcv;
  wire src_send;
  wire src_sendd_ff;

  assign dest_out[31:0] = dest_hsdata_ff;
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[0] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[0]),
        .Q(dest_hsdata_ff[0]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[10] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[10]),
        .Q(dest_hsdata_ff[10]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[11] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[11]),
        .Q(dest_hsdata_ff[11]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[12] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[12]),
        .Q(dest_hsdata_ff[12]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[13] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[13]),
        .Q(dest_hsdata_ff[13]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[14] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[14]),
        .Q(dest_hsdata_ff[14]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[15] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[15]),
        .Q(dest_hsdata_ff[15]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[16] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[16]),
        .Q(dest_hsdata_ff[16]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[17] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[17]),
        .Q(dest_hsdata_ff[17]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[18] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[18]),
        .Q(dest_hsdata_ff[18]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[19] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[19]),
        .Q(dest_hsdata_ff[19]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[1] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[1]),
        .Q(dest_hsdata_ff[1]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[20] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[20]),
        .Q(dest_hsdata_ff[20]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[21] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[21]),
        .Q(dest_hsdata_ff[21]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[22] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[22]),
        .Q(dest_hsdata_ff[22]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[23] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[23]),
        .Q(dest_hsdata_ff[23]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[24] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[24]),
        .Q(dest_hsdata_ff[24]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[25] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[25]),
        .Q(dest_hsdata_ff[25]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[26] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[26]),
        .Q(dest_hsdata_ff[26]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[27] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[27]),
        .Q(dest_hsdata_ff[27]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[28] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[28]),
        .Q(dest_hsdata_ff[28]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[29] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[29]),
        .Q(dest_hsdata_ff[29]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[2] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[2]),
        .Q(dest_hsdata_ff[2]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[30] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[30]),
        .Q(dest_hsdata_ff[30]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[31] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[31]),
        .Q(dest_hsdata_ff[31]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[3] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[3]),
        .Q(dest_hsdata_ff[3]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[4] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[4]),
        .Q(dest_hsdata_ff[4]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[5] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[5]),
        .Q(dest_hsdata_ff[5]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[6] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[6]),
        .Q(dest_hsdata_ff[6]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[7] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[7]),
        .Q(dest_hsdata_ff[7]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[8] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[8]),
        .Q(dest_hsdata_ff[8]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[9] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[9]),
        .Q(dest_hsdata_ff[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h2)) 
    dest_req_ext_ff_i_1
       (.I0(dest_req_nxt),
        .I1(dest_req_ff),
        .O(dest_hsdata_en));
  FDRE dest_req_ext_ff_reg
       (.C(dest_clk),
        .CE(1'b1),
        .D(dest_hsdata_en),
        .Q(dest_req),
        .R(1'b0));
  FDRE dest_req_ff_reg
       (.C(dest_clk),
        .CE(1'b1),
        .D(dest_req_nxt),
        .Q(dest_req_ff),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \src_hsdata_ff[31]_i_1 
       (.I0(src_sendd_ff),
        .O(p_0_in));
  FDRE \src_hsdata_ff_reg[0] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[0]),
        .Q(src_hsdata_ff[0]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[10] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[10]),
        .Q(src_hsdata_ff[10]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[11] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[11]),
        .Q(src_hsdata_ff[11]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[12] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[12]),
        .Q(src_hsdata_ff[12]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[13] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[13]),
        .Q(src_hsdata_ff[13]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[14] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[14]),
        .Q(src_hsdata_ff[14]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[15] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[15]),
        .Q(src_hsdata_ff[15]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[16] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[16]),
        .Q(src_hsdata_ff[16]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[17] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[17]),
        .Q(src_hsdata_ff[17]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[18] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[18]),
        .Q(src_hsdata_ff[18]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[19] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[19]),
        .Q(src_hsdata_ff[19]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[1] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[1]),
        .Q(src_hsdata_ff[1]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[20] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[20]),
        .Q(src_hsdata_ff[20]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[21] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[21]),
        .Q(src_hsdata_ff[21]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[22] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[22]),
        .Q(src_hsdata_ff[22]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[23] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[23]),
        .Q(src_hsdata_ff[23]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[24] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[24]),
        .Q(src_hsdata_ff[24]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[25] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[25]),
        .Q(src_hsdata_ff[25]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[26] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[26]),
        .Q(src_hsdata_ff[26]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[27] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[27]),
        .Q(src_hsdata_ff[27]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[28] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[28]),
        .Q(src_hsdata_ff[28]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[29] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[29]),
        .Q(src_hsdata_ff[29]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[2] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[2]),
        .Q(src_hsdata_ff[2]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[30] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[30]),
        .Q(src_hsdata_ff[30]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[31] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[31]),
        .Q(src_hsdata_ff[31]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[3] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[3]),
        .Q(src_hsdata_ff[3]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[4] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[4]),
        .Q(src_hsdata_ff[4]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[5] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[5]),
        .Q(src_hsdata_ff[5]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[6] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[6]),
        .Q(src_hsdata_ff[6]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[7] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[7]),
        .Q(src_hsdata_ff[7]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[8] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[8]),
        .Q(src_hsdata_ff[8]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[9] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[9]),
        .Q(src_hsdata_ff[9]),
        .R(1'b0));
  FDRE src_sendd_ff_reg
       (.C(src_clk),
        .CE(1'b1),
        .D(src_send),
        .Q(src_sendd_ff),
        .R(1'b0));
  (* DEST_SYNC_FF = "2" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* SRC_INPUT_REG = "0" *) 
  (* VERSION = "0" *) 
  (* XPM_CDC = "SINGLE" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single xpm_cdc_single_dest2src_inst
       (.dest_clk(src_clk),
        .dest_out(src_rcv),
        .src_clk(dest_clk),
        .src_in(dest_req_ff));
  (* DEST_SYNC_FF = "2" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* SRC_INPUT_REG = "0" *) 
  (* VERSION = "0" *) 
  (* XPM_CDC = "SINGLE" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__14 xpm_cdc_single_src2dest_inst
       (.dest_clk(dest_clk),
        .dest_out(dest_req_nxt),
        .src_clk(src_clk),
        .src_in(src_sendd_ff));
endmodule

(* DEST_EXT_HSK = "0" *) (* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) 
(* ORIG_REF_NAME = "xpm_cdc_handshake" *) (* SIM_ASSERT_CHK = "0" *) (* SRC_SYNC_FF = "2" *) 
(* VERSION = "0" *) (* WIDTH = "32" *) (* XPM_MODULE = "TRUE" *) 
(* xpm_cdc = "HANDSHAKE" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__1
   (src_clk,
    src_in,
    src_send,
    src_rcv,
    dest_clk,
    dest_out,
    dest_req,
    dest_ack);
  input src_clk;
  input [31:0]src_in;
  input src_send;
  output src_rcv;
  input dest_clk;
  output [31:0]dest_out;
  output dest_req;
  input dest_ack;

  wire dest_clk;
  (* DIRECT_ENABLE *) wire dest_hsdata_en;
  (* RTL_KEEP = "true" *) (* xpm_cdc = "HANDSHAKE" *) wire [31:0]dest_hsdata_ff;
  wire dest_req;
  wire dest_req_ff;
  wire dest_req_nxt;
  wire p_0_in;
  wire src_clk;
  wire [31:0]src_hsdata_ff;
  wire [31:0]src_in;
  wire src_rcv;
  wire src_send;
  wire src_sendd_ff;

  assign dest_out[31:0] = dest_hsdata_ff;
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[0] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[0]),
        .Q(dest_hsdata_ff[0]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[10] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[10]),
        .Q(dest_hsdata_ff[10]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[11] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[11]),
        .Q(dest_hsdata_ff[11]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[12] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[12]),
        .Q(dest_hsdata_ff[12]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[13] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[13]),
        .Q(dest_hsdata_ff[13]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[14] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[14]),
        .Q(dest_hsdata_ff[14]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[15] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[15]),
        .Q(dest_hsdata_ff[15]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[16] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[16]),
        .Q(dest_hsdata_ff[16]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[17] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[17]),
        .Q(dest_hsdata_ff[17]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[18] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[18]),
        .Q(dest_hsdata_ff[18]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[19] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[19]),
        .Q(dest_hsdata_ff[19]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[1] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[1]),
        .Q(dest_hsdata_ff[1]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[20] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[20]),
        .Q(dest_hsdata_ff[20]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[21] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[21]),
        .Q(dest_hsdata_ff[21]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[22] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[22]),
        .Q(dest_hsdata_ff[22]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[23] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[23]),
        .Q(dest_hsdata_ff[23]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[24] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[24]),
        .Q(dest_hsdata_ff[24]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[25] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[25]),
        .Q(dest_hsdata_ff[25]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[26] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[26]),
        .Q(dest_hsdata_ff[26]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[27] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[27]),
        .Q(dest_hsdata_ff[27]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[28] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[28]),
        .Q(dest_hsdata_ff[28]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[29] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[29]),
        .Q(dest_hsdata_ff[29]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[2] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[2]),
        .Q(dest_hsdata_ff[2]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[30] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[30]),
        .Q(dest_hsdata_ff[30]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[31] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[31]),
        .Q(dest_hsdata_ff[31]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[3] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[3]),
        .Q(dest_hsdata_ff[3]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[4] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[4]),
        .Q(dest_hsdata_ff[4]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[5] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[5]),
        .Q(dest_hsdata_ff[5]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[6] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[6]),
        .Q(dest_hsdata_ff[6]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[7] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[7]),
        .Q(dest_hsdata_ff[7]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[8] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[8]),
        .Q(dest_hsdata_ff[8]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[9] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[9]),
        .Q(dest_hsdata_ff[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h2)) 
    dest_req_ext_ff_i_1
       (.I0(dest_req_nxt),
        .I1(dest_req_ff),
        .O(dest_hsdata_en));
  FDRE dest_req_ext_ff_reg
       (.C(dest_clk),
        .CE(1'b1),
        .D(dest_hsdata_en),
        .Q(dest_req),
        .R(1'b0));
  FDRE dest_req_ff_reg
       (.C(dest_clk),
        .CE(1'b1),
        .D(dest_req_nxt),
        .Q(dest_req_ff),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \src_hsdata_ff[31]_i_1 
       (.I0(src_sendd_ff),
        .O(p_0_in));
  FDRE \src_hsdata_ff_reg[0] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[0]),
        .Q(src_hsdata_ff[0]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[10] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[10]),
        .Q(src_hsdata_ff[10]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[11] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[11]),
        .Q(src_hsdata_ff[11]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[12] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[12]),
        .Q(src_hsdata_ff[12]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[13] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[13]),
        .Q(src_hsdata_ff[13]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[14] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[14]),
        .Q(src_hsdata_ff[14]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[15] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[15]),
        .Q(src_hsdata_ff[15]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[16] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[16]),
        .Q(src_hsdata_ff[16]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[17] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[17]),
        .Q(src_hsdata_ff[17]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[18] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[18]),
        .Q(src_hsdata_ff[18]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[19] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[19]),
        .Q(src_hsdata_ff[19]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[1] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[1]),
        .Q(src_hsdata_ff[1]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[20] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[20]),
        .Q(src_hsdata_ff[20]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[21] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[21]),
        .Q(src_hsdata_ff[21]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[22] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[22]),
        .Q(src_hsdata_ff[22]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[23] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[23]),
        .Q(src_hsdata_ff[23]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[24] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[24]),
        .Q(src_hsdata_ff[24]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[25] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[25]),
        .Q(src_hsdata_ff[25]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[26] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[26]),
        .Q(src_hsdata_ff[26]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[27] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[27]),
        .Q(src_hsdata_ff[27]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[28] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[28]),
        .Q(src_hsdata_ff[28]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[29] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[29]),
        .Q(src_hsdata_ff[29]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[2] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[2]),
        .Q(src_hsdata_ff[2]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[30] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[30]),
        .Q(src_hsdata_ff[30]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[31] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[31]),
        .Q(src_hsdata_ff[31]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[3] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[3]),
        .Q(src_hsdata_ff[3]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[4] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[4]),
        .Q(src_hsdata_ff[4]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[5] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[5]),
        .Q(src_hsdata_ff[5]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[6] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[6]),
        .Q(src_hsdata_ff[6]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[7] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[7]),
        .Q(src_hsdata_ff[7]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[8] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[8]),
        .Q(src_hsdata_ff[8]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[9] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[9]),
        .Q(src_hsdata_ff[9]),
        .R(1'b0));
  FDRE src_sendd_ff_reg
       (.C(src_clk),
        .CE(1'b1),
        .D(src_send),
        .Q(src_sendd_ff),
        .R(1'b0));
  (* DEST_SYNC_FF = "2" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* SRC_INPUT_REG = "0" *) 
  (* VERSION = "0" *) 
  (* XPM_CDC = "SINGLE" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__9 xpm_cdc_single_dest2src_inst
       (.dest_clk(src_clk),
        .dest_out(src_rcv),
        .src_clk(dest_clk),
        .src_in(dest_req_ff));
  (* DEST_SYNC_FF = "2" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* SRC_INPUT_REG = "0" *) 
  (* VERSION = "0" *) 
  (* XPM_CDC = "SINGLE" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__8 xpm_cdc_single_src2dest_inst
       (.dest_clk(dest_clk),
        .dest_out(dest_req_nxt),
        .src_clk(src_clk),
        .src_in(src_sendd_ff));
endmodule

(* DEST_EXT_HSK = "0" *) (* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) 
(* ORIG_REF_NAME = "xpm_cdc_handshake" *) (* SIM_ASSERT_CHK = "0" *) (* SRC_SYNC_FF = "2" *) 
(* VERSION = "0" *) (* WIDTH = "32" *) (* XPM_MODULE = "TRUE" *) 
(* xpm_cdc = "HANDSHAKE" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__2
   (src_clk,
    src_in,
    src_send,
    src_rcv,
    dest_clk,
    dest_out,
    dest_req,
    dest_ack);
  input src_clk;
  input [31:0]src_in;
  input src_send;
  output src_rcv;
  input dest_clk;
  output [31:0]dest_out;
  output dest_req;
  input dest_ack;

  wire dest_clk;
  (* DIRECT_ENABLE *) wire dest_hsdata_en;
  (* RTL_KEEP = "true" *) (* xpm_cdc = "HANDSHAKE" *) wire [31:0]dest_hsdata_ff;
  wire dest_req;
  wire dest_req_ff;
  wire dest_req_nxt;
  wire p_0_in;
  wire src_clk;
  wire [31:0]src_hsdata_ff;
  wire [31:0]src_in;
  wire src_rcv;
  wire src_send;
  wire src_sendd_ff;

  assign dest_out[31:0] = dest_hsdata_ff;
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[0] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[0]),
        .Q(dest_hsdata_ff[0]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[10] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[10]),
        .Q(dest_hsdata_ff[10]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[11] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[11]),
        .Q(dest_hsdata_ff[11]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[12] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[12]),
        .Q(dest_hsdata_ff[12]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[13] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[13]),
        .Q(dest_hsdata_ff[13]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[14] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[14]),
        .Q(dest_hsdata_ff[14]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[15] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[15]),
        .Q(dest_hsdata_ff[15]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[16] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[16]),
        .Q(dest_hsdata_ff[16]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[17] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[17]),
        .Q(dest_hsdata_ff[17]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[18] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[18]),
        .Q(dest_hsdata_ff[18]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[19] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[19]),
        .Q(dest_hsdata_ff[19]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[1] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[1]),
        .Q(dest_hsdata_ff[1]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[20] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[20]),
        .Q(dest_hsdata_ff[20]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[21] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[21]),
        .Q(dest_hsdata_ff[21]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[22] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[22]),
        .Q(dest_hsdata_ff[22]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[23] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[23]),
        .Q(dest_hsdata_ff[23]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[24] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[24]),
        .Q(dest_hsdata_ff[24]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[25] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[25]),
        .Q(dest_hsdata_ff[25]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[26] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[26]),
        .Q(dest_hsdata_ff[26]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[27] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[27]),
        .Q(dest_hsdata_ff[27]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[28] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[28]),
        .Q(dest_hsdata_ff[28]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[29] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[29]),
        .Q(dest_hsdata_ff[29]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[2] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[2]),
        .Q(dest_hsdata_ff[2]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[30] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[30]),
        .Q(dest_hsdata_ff[30]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[31] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[31]),
        .Q(dest_hsdata_ff[31]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[3] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[3]),
        .Q(dest_hsdata_ff[3]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[4] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[4]),
        .Q(dest_hsdata_ff[4]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[5] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[5]),
        .Q(dest_hsdata_ff[5]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[6] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[6]),
        .Q(dest_hsdata_ff[6]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[7] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[7]),
        .Q(dest_hsdata_ff[7]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[8] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[8]),
        .Q(dest_hsdata_ff[8]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[9] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[9]),
        .Q(dest_hsdata_ff[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h2)) 
    dest_req_ext_ff_i_1
       (.I0(dest_req_nxt),
        .I1(dest_req_ff),
        .O(dest_hsdata_en));
  FDRE dest_req_ext_ff_reg
       (.C(dest_clk),
        .CE(1'b1),
        .D(dest_hsdata_en),
        .Q(dest_req),
        .R(1'b0));
  FDRE dest_req_ff_reg
       (.C(dest_clk),
        .CE(1'b1),
        .D(dest_req_nxt),
        .Q(dest_req_ff),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \src_hsdata_ff[31]_i_1 
       (.I0(src_sendd_ff),
        .O(p_0_in));
  FDRE \src_hsdata_ff_reg[0] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[0]),
        .Q(src_hsdata_ff[0]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[10] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[10]),
        .Q(src_hsdata_ff[10]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[11] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[11]),
        .Q(src_hsdata_ff[11]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[12] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[12]),
        .Q(src_hsdata_ff[12]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[13] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[13]),
        .Q(src_hsdata_ff[13]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[14] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[14]),
        .Q(src_hsdata_ff[14]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[15] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[15]),
        .Q(src_hsdata_ff[15]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[16] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[16]),
        .Q(src_hsdata_ff[16]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[17] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[17]),
        .Q(src_hsdata_ff[17]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[18] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[18]),
        .Q(src_hsdata_ff[18]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[19] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[19]),
        .Q(src_hsdata_ff[19]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[1] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[1]),
        .Q(src_hsdata_ff[1]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[20] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[20]),
        .Q(src_hsdata_ff[20]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[21] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[21]),
        .Q(src_hsdata_ff[21]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[22] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[22]),
        .Q(src_hsdata_ff[22]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[23] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[23]),
        .Q(src_hsdata_ff[23]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[24] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[24]),
        .Q(src_hsdata_ff[24]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[25] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[25]),
        .Q(src_hsdata_ff[25]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[26] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[26]),
        .Q(src_hsdata_ff[26]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[27] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[27]),
        .Q(src_hsdata_ff[27]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[28] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[28]),
        .Q(src_hsdata_ff[28]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[29] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[29]),
        .Q(src_hsdata_ff[29]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[2] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[2]),
        .Q(src_hsdata_ff[2]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[30] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[30]),
        .Q(src_hsdata_ff[30]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[31] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[31]),
        .Q(src_hsdata_ff[31]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[3] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[3]),
        .Q(src_hsdata_ff[3]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[4] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[4]),
        .Q(src_hsdata_ff[4]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[5] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[5]),
        .Q(src_hsdata_ff[5]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[6] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[6]),
        .Q(src_hsdata_ff[6]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[7] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[7]),
        .Q(src_hsdata_ff[7]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[8] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[8]),
        .Q(src_hsdata_ff[8]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[9] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[9]),
        .Q(src_hsdata_ff[9]),
        .R(1'b0));
  FDRE src_sendd_ff_reg
       (.C(src_clk),
        .CE(1'b1),
        .D(src_send),
        .Q(src_sendd_ff),
        .R(1'b0));
  (* DEST_SYNC_FF = "2" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* SRC_INPUT_REG = "0" *) 
  (* VERSION = "0" *) 
  (* XPM_CDC = "SINGLE" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__11 xpm_cdc_single_dest2src_inst
       (.dest_clk(src_clk),
        .dest_out(src_rcv),
        .src_clk(dest_clk),
        .src_in(dest_req_ff));
  (* DEST_SYNC_FF = "2" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* SRC_INPUT_REG = "0" *) 
  (* VERSION = "0" *) 
  (* XPM_CDC = "SINGLE" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__10 xpm_cdc_single_src2dest_inst
       (.dest_clk(dest_clk),
        .dest_out(dest_req_nxt),
        .src_clk(src_clk),
        .src_in(src_sendd_ff));
endmodule

(* DEST_EXT_HSK = "0" *) (* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) 
(* ORIG_REF_NAME = "xpm_cdc_handshake" *) (* SIM_ASSERT_CHK = "0" *) (* SRC_SYNC_FF = "2" *) 
(* VERSION = "0" *) (* WIDTH = "32" *) (* XPM_MODULE = "TRUE" *) 
(* xpm_cdc = "HANDSHAKE" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_handshake__xdcDup__3
   (src_clk,
    src_in,
    src_send,
    src_rcv,
    dest_clk,
    dest_out,
    dest_req,
    dest_ack);
  input src_clk;
  input [31:0]src_in;
  input src_send;
  output src_rcv;
  input dest_clk;
  output [31:0]dest_out;
  output dest_req;
  input dest_ack;

  wire dest_clk;
  (* DIRECT_ENABLE *) wire dest_hsdata_en;
  (* RTL_KEEP = "true" *) (* xpm_cdc = "HANDSHAKE" *) wire [31:0]dest_hsdata_ff;
  wire dest_req;
  wire dest_req_ff;
  wire dest_req_nxt;
  wire p_0_in;
  wire src_clk;
  wire [31:0]src_hsdata_ff;
  wire [31:0]src_in;
  wire src_rcv;
  wire src_send;
  wire src_sendd_ff;

  assign dest_out[31:0] = dest_hsdata_ff;
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[0] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[0]),
        .Q(dest_hsdata_ff[0]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[10] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[10]),
        .Q(dest_hsdata_ff[10]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[11] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[11]),
        .Q(dest_hsdata_ff[11]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[12] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[12]),
        .Q(dest_hsdata_ff[12]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[13] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[13]),
        .Q(dest_hsdata_ff[13]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[14] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[14]),
        .Q(dest_hsdata_ff[14]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[15] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[15]),
        .Q(dest_hsdata_ff[15]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[16] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[16]),
        .Q(dest_hsdata_ff[16]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[17] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[17]),
        .Q(dest_hsdata_ff[17]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[18] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[18]),
        .Q(dest_hsdata_ff[18]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[19] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[19]),
        .Q(dest_hsdata_ff[19]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[1] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[1]),
        .Q(dest_hsdata_ff[1]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[20] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[20]),
        .Q(dest_hsdata_ff[20]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[21] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[21]),
        .Q(dest_hsdata_ff[21]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[22] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[22]),
        .Q(dest_hsdata_ff[22]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[23] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[23]),
        .Q(dest_hsdata_ff[23]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[24] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[24]),
        .Q(dest_hsdata_ff[24]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[25] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[25]),
        .Q(dest_hsdata_ff[25]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[26] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[26]),
        .Q(dest_hsdata_ff[26]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[27] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[27]),
        .Q(dest_hsdata_ff[27]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[28] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[28]),
        .Q(dest_hsdata_ff[28]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[29] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[29]),
        .Q(dest_hsdata_ff[29]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[2] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[2]),
        .Q(dest_hsdata_ff[2]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[30] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[30]),
        .Q(dest_hsdata_ff[30]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[31] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[31]),
        .Q(dest_hsdata_ff[31]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[3] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[3]),
        .Q(dest_hsdata_ff[3]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[4] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[4]),
        .Q(dest_hsdata_ff[4]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[5] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[5]),
        .Q(dest_hsdata_ff[5]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[6] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[6]),
        .Q(dest_hsdata_ff[6]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[7] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[7]),
        .Q(dest_hsdata_ff[7]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[8] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[8]),
        .Q(dest_hsdata_ff[8]),
        .R(1'b0));
  (* KEEP = "true" *) 
  (* XPM_CDC = "HANDSHAKE" *) 
  FDRE \dest_hsdata_ff_reg[9] 
       (.C(dest_clk),
        .CE(dest_hsdata_en),
        .D(src_hsdata_ff[9]),
        .Q(dest_hsdata_ff[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h2)) 
    dest_req_ext_ff_i_1
       (.I0(dest_req_nxt),
        .I1(dest_req_ff),
        .O(dest_hsdata_en));
  FDRE dest_req_ext_ff_reg
       (.C(dest_clk),
        .CE(1'b1),
        .D(dest_hsdata_en),
        .Q(dest_req),
        .R(1'b0));
  FDRE dest_req_ff_reg
       (.C(dest_clk),
        .CE(1'b1),
        .D(dest_req_nxt),
        .Q(dest_req_ff),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \src_hsdata_ff[31]_i_1 
       (.I0(src_sendd_ff),
        .O(p_0_in));
  FDRE \src_hsdata_ff_reg[0] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[0]),
        .Q(src_hsdata_ff[0]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[10] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[10]),
        .Q(src_hsdata_ff[10]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[11] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[11]),
        .Q(src_hsdata_ff[11]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[12] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[12]),
        .Q(src_hsdata_ff[12]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[13] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[13]),
        .Q(src_hsdata_ff[13]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[14] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[14]),
        .Q(src_hsdata_ff[14]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[15] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[15]),
        .Q(src_hsdata_ff[15]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[16] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[16]),
        .Q(src_hsdata_ff[16]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[17] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[17]),
        .Q(src_hsdata_ff[17]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[18] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[18]),
        .Q(src_hsdata_ff[18]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[19] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[19]),
        .Q(src_hsdata_ff[19]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[1] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[1]),
        .Q(src_hsdata_ff[1]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[20] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[20]),
        .Q(src_hsdata_ff[20]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[21] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[21]),
        .Q(src_hsdata_ff[21]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[22] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[22]),
        .Q(src_hsdata_ff[22]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[23] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[23]),
        .Q(src_hsdata_ff[23]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[24] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[24]),
        .Q(src_hsdata_ff[24]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[25] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[25]),
        .Q(src_hsdata_ff[25]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[26] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[26]),
        .Q(src_hsdata_ff[26]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[27] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[27]),
        .Q(src_hsdata_ff[27]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[28] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[28]),
        .Q(src_hsdata_ff[28]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[29] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[29]),
        .Q(src_hsdata_ff[29]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[2] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[2]),
        .Q(src_hsdata_ff[2]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[30] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[30]),
        .Q(src_hsdata_ff[30]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[31] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[31]),
        .Q(src_hsdata_ff[31]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[3] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[3]),
        .Q(src_hsdata_ff[3]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[4] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[4]),
        .Q(src_hsdata_ff[4]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[5] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[5]),
        .Q(src_hsdata_ff[5]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[6] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[6]),
        .Q(src_hsdata_ff[6]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[7] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[7]),
        .Q(src_hsdata_ff[7]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[8] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[8]),
        .Q(src_hsdata_ff[8]),
        .R(1'b0));
  FDRE \src_hsdata_ff_reg[9] 
       (.C(src_clk),
        .CE(p_0_in),
        .D(src_in[9]),
        .Q(src_hsdata_ff[9]),
        .R(1'b0));
  FDRE src_sendd_ff_reg
       (.C(src_clk),
        .CE(1'b1),
        .D(src_send),
        .Q(src_sendd_ff),
        .R(1'b0));
  (* DEST_SYNC_FF = "2" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* SRC_INPUT_REG = "0" *) 
  (* VERSION = "0" *) 
  (* XPM_CDC = "SINGLE" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__13 xpm_cdc_single_dest2src_inst
       (.dest_clk(src_clk),
        .dest_out(src_rcv),
        .src_clk(dest_clk),
        .src_in(dest_req_ff));
  (* DEST_SYNC_FF = "2" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* SRC_INPUT_REG = "0" *) 
  (* VERSION = "0" *) 
  (* XPM_CDC = "SINGLE" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__12 xpm_cdc_single_src2dest_inst
       (.dest_clk(dest_clk),
        .dest_out(dest_req_nxt),
        .src_clk(src_clk),
        .src_in(src_sendd_ff));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* xpm_cdc = "SINGLE" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input src_in;
  input dest_clk;
  output dest_out;

  wire dest_clk;
  wire src_in;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SINGLE" *) wire [1:0]syncstages_ff;

  assign dest_out = syncstages_ff[1];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_in),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* xpm_cdc = "SINGLE" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__10
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input src_in;
  input dest_clk;
  output dest_out;

  wire dest_clk;
  wire src_in;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SINGLE" *) wire [1:0]syncstages_ff;

  assign dest_out = syncstages_ff[1];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_in),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* xpm_cdc = "SINGLE" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__11
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input src_in;
  input dest_clk;
  output dest_out;

  wire dest_clk;
  wire src_in;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SINGLE" *) wire [1:0]syncstages_ff;

  assign dest_out = syncstages_ff[1];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_in),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* xpm_cdc = "SINGLE" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__12
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input src_in;
  input dest_clk;
  output dest_out;

  wire dest_clk;
  wire src_in;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SINGLE" *) wire [1:0]syncstages_ff;

  assign dest_out = syncstages_ff[1];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_in),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* xpm_cdc = "SINGLE" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__13
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input src_in;
  input dest_clk;
  output dest_out;

  wire dest_clk;
  wire src_in;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SINGLE" *) wire [1:0]syncstages_ff;

  assign dest_out = syncstages_ff[1];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_in),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* xpm_cdc = "SINGLE" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__14
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input src_in;
  input dest_clk;
  output dest_out;

  wire dest_clk;
  wire src_in;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SINGLE" *) wire [1:0]syncstages_ff;

  assign dest_out = syncstages_ff[1];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_in),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* xpm_cdc = "SINGLE" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__8
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input src_in;
  input dest_clk;
  output dest_out;

  wire dest_clk;
  wire src_in;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SINGLE" *) wire [1:0]syncstages_ff;

  assign dest_out = syncstages_ff[1];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_in),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* xpm_cdc = "SINGLE" *) 
module dpd_jesd_dfe_gain_ctrl_0_0_xpm_cdc_single__9
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input src_in;
  input dest_clk;
  output dest_out;

  wire dest_clk;
  wire src_in;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SINGLE" *) wire [1:0]syncstages_ff;

  assign dest_out = syncstages_ff[1];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_in),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

endmodule
`endif
