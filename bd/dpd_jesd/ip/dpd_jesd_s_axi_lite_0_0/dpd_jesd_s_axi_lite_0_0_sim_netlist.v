// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Fri Mar 27 10:36:46 2026
// Host        : DESKTOP-I7GOOLL running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               E:/9026fpga/top_nvme/top/ordu_top.srcs/sources_1/bd/dpd_jesd/ip/dpd_jesd_s_axi_lite_0_0/dpd_jesd_s_axi_lite_0_0_sim_netlist.v
// Design      : dpd_jesd_s_axi_lite_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xczu9cg-ffvc900-2-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "dpd_jesd_s_axi_lite_0_0,s_axi_lite,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "s_axi_lite,Vivado 2019.2" *) 
(* NotValidForBitStream *)
module dpd_jesd_s_axi_lite_0_0
   (s_axi_ctrl_aclk,
    pre_clk,
    tx_refclk,
    rx_refclk,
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
    cfr_resetn,
    cpg_resetn,
    dpd_resetn,
    jesd_tx_resetn,
    jesd_rx_resetn,
    led_test,
    recv_en,
    srx_cfg_vld,
    srx_cfg_user,
    test_valid,
    chan_num,
    rd_vld,
    rd_data,
    wr_rd_vld,
    wr_rd_data);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 s_axi_ctrl_aclk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axi_ctrl_aclk, ASSOCIATED_BUSIF s_axi_ctrl, ASSOCIATED_RESET s_axi_ctrl_aresetn, FREQ_HZ 200000000, PHASE 0.0, CLK_DOMAIN dpd_jesd_clk_wiz_0_0_clk_srst_out, INSERT_VIP 0" *) input s_axi_ctrl_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 pre_clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pre_clk, FREQ_HZ 491520000, PHASE 0.0, CLK_DOMAIN dpd_jesd_clk_wiz_1_0_clk_122M, INSERT_VIP 0" *) input pre_clk;
  input tx_refclk;
  input rx_refclk;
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
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 cfr_resetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME cfr_resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) output cfr_resetn;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 cpg_resetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME cpg_resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) output cpg_resetn;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 dpd_resetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME dpd_resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) output dpd_resetn;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 jesd_tx_resetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME jesd_tx_resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) output jesd_tx_resetn;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 jesd_rx_resetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME jesd_rx_resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) output jesd_rx_resetn;
  output [1:0]led_test;
  output recv_en;
  output [15:0]srx_cfg_vld;
  output [7:0]srx_cfg_user;
  output [3:0]test_valid;
  output [7:0]chan_num;
  input rd_vld;
  input [31:0]rd_data;
  output wr_rd_vld;
  output [42:0]wr_rd_data;

  wire \<const0> ;
  wire cfr_resetn;
  wire [7:0]chan_num;
  wire cpg_resetn;
  wire dpd_resetn;
  wire jesd_rx_resetn;
  wire jesd_tx_resetn;
  wire [1:0]led_test;
  wire pre_clk;
  wire [31:0]rd_data;
  wire rd_vld;
  wire recv_en;
  wire s_axi_ctrl_aclk;
  wire [31:0]s_axi_ctrl_araddr;
  wire s_axi_ctrl_aresetn;
  wire s_axi_ctrl_arready;
  wire s_axi_ctrl_arvalid;
  wire [31:0]s_axi_ctrl_awaddr;
  wire s_axi_ctrl_awready;
  wire s_axi_ctrl_awvalid;
  wire s_axi_ctrl_bready;
  wire s_axi_ctrl_bvalid;
  wire [31:0]s_axi_ctrl_rdata;
  wire s_axi_ctrl_rready;
  wire s_axi_ctrl_rvalid;
  wire [31:0]s_axi_ctrl_wdata;
  wire s_axi_ctrl_wready;
  wire s_axi_ctrl_wvalid;
  wire [7:0]srx_cfg_user;
  wire [15:0]srx_cfg_vld;
  wire [3:0]test_valid;
  wire [42:0]wr_rd_data;
  wire wr_rd_vld;

  assign s_axi_ctrl_bresp[1] = \<const0> ;
  assign s_axi_ctrl_bresp[0] = \<const0> ;
  assign s_axi_ctrl_rresp[1] = \<const0> ;
  assign s_axi_ctrl_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  dpd_jesd_s_axi_lite_0_0_s_axi_lite inst
       (.Q(s_axi_ctrl_arready),
        .chan_num(chan_num),
        .led_test(led_test),
        .pre_clk(pre_clk),
        .rd_data(rd_data),
        .rd_vld(rd_vld),
        .recv_en(recv_en),
        .s_axi_ctrl_aclk(s_axi_ctrl_aclk),
        .s_axi_ctrl_araddr(s_axi_ctrl_araddr[11:2]),
        .s_axi_ctrl_aresetn(s_axi_ctrl_aresetn),
        .s_axi_ctrl_arvalid(s_axi_ctrl_arvalid),
        .s_axi_ctrl_awaddr(s_axi_ctrl_awaddr[11:2]),
        .s_axi_ctrl_awready(s_axi_ctrl_awready),
        .s_axi_ctrl_awvalid(s_axi_ctrl_awvalid),
        .s_axi_ctrl_bready(s_axi_ctrl_bready),
        .s_axi_ctrl_bvalid(s_axi_ctrl_bvalid),
        .s_axi_ctrl_rdata(s_axi_ctrl_rdata),
        .s_axi_ctrl_rready(s_axi_ctrl_rready),
        .s_axi_ctrl_rvalid_reg_0(s_axi_ctrl_rvalid),
        .s_axi_ctrl_wdata(s_axi_ctrl_wdata),
        .s_axi_ctrl_wready_reg_0(s_axi_ctrl_wready),
        .s_axi_ctrl_wvalid(s_axi_ctrl_wvalid),
        .src_in({jesd_rx_resetn,jesd_tx_resetn,dpd_resetn,cpg_resetn,cfr_resetn}),
        .srx_cfg_user(srx_cfg_user),
        .srx_cfg_vld(srx_cfg_vld),
        .test_valid(test_valid),
        .wr_rd_data(wr_rd_data),
        .wr_rd_vld(wr_rd_vld));
endmodule

(* ORIG_REF_NAME = "s_axi_lite" *) 
module dpd_jesd_s_axi_lite_0_0_s_axi_lite
   (s_axi_ctrl_rvalid_reg_0,
    Q,
    src_in,
    recv_en,
    srx_cfg_vld,
    srx_cfg_user,
    test_valid,
    chan_num,
    s_axi_ctrl_awready,
    led_test,
    s_axi_ctrl_rdata,
    wr_rd_data,
    s_axi_ctrl_wready_reg_0,
    s_axi_ctrl_bvalid,
    wr_rd_vld,
    s_axi_ctrl_rready,
    s_axi_ctrl_arvalid,
    s_axi_ctrl_araddr,
    s_axi_ctrl_aclk,
    pre_clk,
    s_axi_ctrl_aresetn,
    s_axi_ctrl_wdata,
    s_axi_ctrl_wvalid,
    rd_vld,
    s_axi_ctrl_awvalid,
    s_axi_ctrl_awaddr,
    rd_data,
    s_axi_ctrl_bready);
  output s_axi_ctrl_rvalid_reg_0;
  output [0:0]Q;
  output [4:0]src_in;
  output recv_en;
  output [15:0]srx_cfg_vld;
  output [7:0]srx_cfg_user;
  output [3:0]test_valid;
  output [7:0]chan_num;
  output s_axi_ctrl_awready;
  output [1:0]led_test;
  output [31:0]s_axi_ctrl_rdata;
  output [42:0]wr_rd_data;
  output s_axi_ctrl_wready_reg_0;
  output s_axi_ctrl_bvalid;
  output wr_rd_vld;
  input s_axi_ctrl_rready;
  input s_axi_ctrl_arvalid;
  input [9:0]s_axi_ctrl_araddr;
  input s_axi_ctrl_aclk;
  input pre_clk;
  input s_axi_ctrl_aresetn;
  input [31:0]s_axi_ctrl_wdata;
  input s_axi_ctrl_wvalid;
  input rd_vld;
  input s_axi_ctrl_awvalid;
  input [9:0]s_axi_ctrl_awaddr;
  input [31:0]rd_data;
  input s_axi_ctrl_bready;

  wire [0:0]Q;
  wire [7:0]chan_num;
  wire cpg_rstn;
  wire \cur_state[0]_i_1_n_0 ;
  wire \cur_state[2]_i_2_n_0 ;
  wire \cur_state_reg_n_0_[1] ;
  wire dpd_rstn;
  wire jesd_tx_rstn;
  wire [31:2]led_reg;
  wire \led_reg[1]_i_2_n_0 ;
  wire led_reg_1;
  wire [1:0]led_test;
  wire [5:2]mm_addr;
  wire \mm_addr[11]_i_1_n_0 ;
  wire \mm_addr_reg_n_0_[10] ;
  wire \mm_addr_reg_n_0_[11] ;
  wire \mm_addr_reg_n_0_[6] ;
  wire \mm_addr_reg_n_0_[7] ;
  wire \mm_addr_reg_n_0_[8] ;
  wire \mm_addr_reg_n_0_[9] ;
  wire [31:0]mm_rd_data;
  wire \mm_rd_data[0]_i_1_n_0 ;
  wire \mm_rd_data[10]_i_1_n_0 ;
  wire \mm_rd_data[11]_i_1_n_0 ;
  wire \mm_rd_data[12]_i_1_n_0 ;
  wire \mm_rd_data[13]_i_1_n_0 ;
  wire \mm_rd_data[14]_i_1_n_0 ;
  wire \mm_rd_data[15]_i_1_n_0 ;
  wire \mm_rd_data[16]_i_1_n_0 ;
  wire \mm_rd_data[17]_i_1_n_0 ;
  wire \mm_rd_data[18]_i_1_n_0 ;
  wire \mm_rd_data[19]_i_1_n_0 ;
  wire \mm_rd_data[1]_i_1_n_0 ;
  wire \mm_rd_data[20]_i_1_n_0 ;
  wire \mm_rd_data[21]_i_1_n_0 ;
  wire \mm_rd_data[22]_i_1_n_0 ;
  wire \mm_rd_data[23]_i_1_n_0 ;
  wire \mm_rd_data[24]_i_1_n_0 ;
  wire \mm_rd_data[25]_i_1_n_0 ;
  wire \mm_rd_data[26]_i_1_n_0 ;
  wire \mm_rd_data[27]_i_1_n_0 ;
  wire \mm_rd_data[28]_i_1_n_0 ;
  wire \mm_rd_data[29]_i_1_n_0 ;
  wire \mm_rd_data[2]_i_1_n_0 ;
  wire \mm_rd_data[30]_i_1_n_0 ;
  wire \mm_rd_data[31]_i_1_n_0 ;
  wire \mm_rd_data[3]_i_1_n_0 ;
  wire \mm_rd_data[4]_i_1_n_0 ;
  wire \mm_rd_data[5]_i_1_n_0 ;
  wire \mm_rd_data[6]_i_1_n_0 ;
  wire \mm_rd_data[7]_i_1_n_0 ;
  wire \mm_rd_data[8]_i_1_n_0 ;
  wire \mm_rd_data[9]_i_1_n_0 ;
  wire [31:0]mm_wr_data;
  wire mm_wr_en;
  wire mm_wr_rd_en;
  wire mm_wr_rd_en0;
  wire [2:0]next_state;
  wire orx_recv_en;
  wire \orx_recv_en[0]_i_1_n_0 ;
  wire \orx_recv_en[0]_i_2_n_0 ;
  wire orx_srx_user;
  wire \orx_srx_user_reg_n_0_[0] ;
  wire \orx_srx_user_reg_n_0_[1] ;
  wire \orx_srx_user_reg_n_0_[2] ;
  wire \orx_srx_user_reg_n_0_[3] ;
  wire \orx_srx_user_reg_n_0_[4] ;
  wire \orx_srx_user_reg_n_0_[5] ;
  wire \orx_srx_user_reg_n_0_[6] ;
  wire \orx_srx_user_reg_n_0_[7] ;
  wire orx_srx_vld;
  wire \orx_srx_vld_reg_n_0_[0] ;
  wire \orx_srx_vld_reg_n_0_[10] ;
  wire \orx_srx_vld_reg_n_0_[11] ;
  wire \orx_srx_vld_reg_n_0_[12] ;
  wire \orx_srx_vld_reg_n_0_[13] ;
  wire \orx_srx_vld_reg_n_0_[14] ;
  wire \orx_srx_vld_reg_n_0_[15] ;
  wire \orx_srx_vld_reg_n_0_[1] ;
  wire \orx_srx_vld_reg_n_0_[2] ;
  wire \orx_srx_vld_reg_n_0_[3] ;
  wire \orx_srx_vld_reg_n_0_[4] ;
  wire \orx_srx_vld_reg_n_0_[5] ;
  wire \orx_srx_vld_reg_n_0_[6] ;
  wire \orx_srx_vld_reg_n_0_[7] ;
  wire \orx_srx_vld_reg_n_0_[8] ;
  wire \orx_srx_vld_reg_n_0_[9] ;
  wire p_0_in2_in;
  wire [11:2]p_1_in;
  wire p_1_in_0;
  wire pre_clk;
  wire [31:0]rd_data;
  wire rd_vld;
  wire recv_en;
  wire [6:0]rst_post_reg;
  wire [3:3]rst_reg;
  wire rst_reg_2;
  wire \rst_reg_reg_n_0_[0] ;
  wire s_axi_ctrl_aclk;
  wire [9:0]s_axi_ctrl_araddr;
  wire s_axi_ctrl_aresetn;
  wire s_axi_ctrl_arvalid;
  wire [9:0]s_axi_ctrl_awaddr;
  wire s_axi_ctrl_awready;
  wire s_axi_ctrl_awvalid;
  wire s_axi_ctrl_bready;
  wire s_axi_ctrl_bvalid;
  wire s_axi_ctrl_bvalid_i_1_n_0;
  wire [31:0]s_axi_ctrl_rdata;
  wire s_axi_ctrl_rdata0;
  wire s_axi_ctrl_rready;
  wire s_axi_ctrl_rvalid_i_1_n_0;
  wire s_axi_ctrl_rvalid_reg_0;
  wire [31:0]s_axi_ctrl_wdata;
  wire s_axi_ctrl_wready0;
  wire s_axi_ctrl_wready_i_2_n_0;
  wire s_axi_ctrl_wready_reg_0;
  wire s_axi_ctrl_wvalid;
  wire [4:0]src_in;
  wire [7:0]srx_cfg_user;
  wire [15:0]srx_cfg_vld;
  wire test_chan_en;
  wire \test_chan_en_reg_n_0_[0] ;
  wire \test_chan_en_reg_n_0_[1] ;
  wire \test_chan_en_reg_n_0_[2] ;
  wire \test_chan_en_reg_n_0_[3] ;
  wire \test_chan_en_reg_n_0_[4] ;
  wire \test_chan_en_reg_n_0_[5] ;
  wire \test_chan_en_reg_n_0_[6] ;
  wire \test_chan_en_reg_n_0_[7] ;
  wire test_mode_en;
  wire \test_mode_en_reg_n_0_[0] ;
  wire \test_mode_en_reg_n_0_[1] ;
  wire \test_mode_en_reg_n_0_[2] ;
  wire \test_mode_en_reg_n_0_[3] ;
  wire [3:0]test_valid;
  wire [31:0]tmp_data_sel;
  wire \tmp_data_sel[0]_i_2_n_0 ;
  wire \tmp_data_sel[0]_i_3_n_0 ;
  wire \tmp_data_sel[10]_i_1_n_0 ;
  wire \tmp_data_sel[11]_i_1_n_0 ;
  wire \tmp_data_sel[12]_i_1_n_0 ;
  wire \tmp_data_sel[13]_i_1_n_0 ;
  wire \tmp_data_sel[14]_i_1_n_0 ;
  wire \tmp_data_sel[15]_i_1_n_0 ;
  wire \tmp_data_sel[16]_i_1_n_0 ;
  wire \tmp_data_sel[17]_i_1_n_0 ;
  wire \tmp_data_sel[18]_i_1_n_0 ;
  wire \tmp_data_sel[19]_i_1_n_0 ;
  wire \tmp_data_sel[1]_i_2_n_0 ;
  wire \tmp_data_sel[1]_i_3_n_0 ;
  wire \tmp_data_sel[20]_i_1_n_0 ;
  wire \tmp_data_sel[21]_i_1_n_0 ;
  wire \tmp_data_sel[22]_i_1_n_0 ;
  wire \tmp_data_sel[23]_i_1_n_0 ;
  wire \tmp_data_sel[24]_i_1_n_0 ;
  wire \tmp_data_sel[25]_i_1_n_0 ;
  wire \tmp_data_sel[26]_i_1_n_0 ;
  wire \tmp_data_sel[27]_i_1_n_0 ;
  wire \tmp_data_sel[28]_i_1_n_0 ;
  wire \tmp_data_sel[29]_i_1_n_0 ;
  wire \tmp_data_sel[2]_i_2_n_0 ;
  wire \tmp_data_sel[2]_i_3_n_0 ;
  wire \tmp_data_sel[30]_i_1_n_0 ;
  wire \tmp_data_sel[31]_i_1_n_0 ;
  wire \tmp_data_sel[31]_i_2_n_0 ;
  wire \tmp_data_sel[31]_i_3_n_0 ;
  wire \tmp_data_sel[3]_i_2_n_0 ;
  wire \tmp_data_sel[3]_i_3_n_0 ;
  wire \tmp_data_sel[4]_i_1_n_0 ;
  wire \tmp_data_sel[4]_i_2_n_0 ;
  wire \tmp_data_sel[5]_i_1_n_0 ;
  wire \tmp_data_sel[5]_i_2_n_0 ;
  wire \tmp_data_sel[6]_i_1_n_0 ;
  wire \tmp_data_sel[6]_i_2_n_0 ;
  wire \tmp_data_sel[7]_i_1_n_0 ;
  wire \tmp_data_sel[7]_i_2_n_0 ;
  wire \tmp_data_sel[8]_i_1_n_0 ;
  wire \tmp_data_sel[9]_i_1_n_0 ;
  wire \tmp_data_sel_reg[0]_i_1_n_0 ;
  wire \tmp_data_sel_reg[1]_i_1_n_0 ;
  wire \tmp_data_sel_reg[2]_i_1_n_0 ;
  wire \tmp_data_sel_reg[3]_i_1_n_0 ;
  wire wr_rd_bit;
  wire wr_rd_bit_i_1_n_0;
  wire [42:0]wr_rd_data;
  wire wr_rd_vld;
  wire wr_rd_vld_i_1_n_0;

  (* DEF_VAL = "1'b1" *) 
  (* DEST_SYNC_FF = "8" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* INV_DEF_VAL = "1'b0" *) 
  (* RST_ACTIVE_HIGH = "0" *) 
  (* VERSION = "0" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst async_rx_jesd
       (.dest_arst(src_in[4]),
        .dest_clk(pre_clk),
        .src_arst(jesd_tx_rstn));
  (* DEF_VAL = "1'b1" *) 
  (* DEST_SYNC_FF = "8" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* INV_DEF_VAL = "1'b0" *) 
  (* RST_ACTIVE_HIGH = "0" *) 
  (* VERSION = "0" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__4 async_tx_jesd
       (.dest_arst(src_in[3]),
        .dest_clk(pre_clk),
        .src_arst(jesd_tx_rstn));
  LUT1 #(
    .INIT(2'h1)) 
    async_tx_jesd_i_1
       (.I0(rst_reg),
        .O(jesd_tx_rstn));
  LUT1 #(
    .INIT(2'h1)) 
    \cur_state[0]_i_1 
       (.I0(s_axi_ctrl_aresetn),
        .O(\cur_state[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h4744444447474747)) 
    \cur_state[0]_i_2 
       (.I0(s_axi_ctrl_arvalid),
        .I1(Q),
        .I2(\cur_state_reg_n_0_[1] ),
        .I3(s_axi_ctrl_rvalid_reg_0),
        .I4(s_axi_ctrl_rready),
        .I5(p_1_in_0),
        .O(next_state[0]));
  LUT6 #(
    .INIT(64'h88888888B8B8B888)) 
    \cur_state[1]_i_1 
       (.I0(s_axi_ctrl_arvalid),
        .I1(Q),
        .I2(\cur_state_reg_n_0_[1] ),
        .I3(\mm_addr_reg_n_0_[10] ),
        .I4(\mm_addr_reg_n_0_[11] ),
        .I5(rd_vld),
        .O(next_state[1]));
  LUT6 #(
    .INIT(64'h00000000EEEE222E)) 
    \cur_state[2]_i_1 
       (.I0(\cur_state[2]_i_2_n_0 ),
        .I1(\cur_state_reg_n_0_[1] ),
        .I2(\mm_addr_reg_n_0_[10] ),
        .I3(\mm_addr_reg_n_0_[11] ),
        .I4(rd_vld),
        .I5(Q),
        .O(next_state[2]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h2A)) 
    \cur_state[2]_i_2 
       (.I0(p_1_in_0),
        .I1(s_axi_ctrl_rready),
        .I2(s_axi_ctrl_rvalid_reg_0),
        .O(\cur_state[2]_i_2_n_0 ));
  FDSE \cur_state_reg[0] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(next_state[0]),
        .Q(Q),
        .S(\cur_state[0]_i_1_n_0 ));
  FDRE \cur_state_reg[1] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(next_state[1]),
        .Q(\cur_state_reg_n_0_[1] ),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \cur_state_reg[2] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(next_state[2]),
        .Q(p_1_in_0),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \last_state_reg[1] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\cur_state_reg_n_0_[1] ),
        .Q(p_0_in2_in),
        .R(\cur_state[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000020)) 
    \led_reg[1]_i_1 
       (.I0(\led_reg[1]_i_2_n_0 ),
        .I1(mm_addr[5]),
        .I2(mm_addr[2]),
        .I3(mm_addr[4]),
        .I4(mm_addr[3]),
        .O(led_reg_1));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \led_reg[1]_i_2 
       (.I0(mm_wr_en),
        .I1(\mm_addr_reg_n_0_[11] ),
        .I2(\mm_addr_reg_n_0_[10] ),
        .O(\led_reg[1]_i_2_n_0 ));
  FDRE \led_reg_reg[0] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[0]),
        .Q(led_test[0]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[10] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[10]),
        .Q(led_reg[10]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[11] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[11]),
        .Q(led_reg[11]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[12] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[12]),
        .Q(led_reg[12]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[13] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[13]),
        .Q(led_reg[13]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[14] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[14]),
        .Q(led_reg[14]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[15] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[15]),
        .Q(led_reg[15]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[16] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[16]),
        .Q(led_reg[16]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[17] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[17]),
        .Q(led_reg[17]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[18] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[18]),
        .Q(led_reg[18]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[19] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[19]),
        .Q(led_reg[19]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDSE \led_reg_reg[1] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[1]),
        .Q(led_test[1]),
        .S(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[20] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[20]),
        .Q(led_reg[20]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[21] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[21]),
        .Q(led_reg[21]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[22] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[22]),
        .Q(led_reg[22]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[23] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[23]),
        .Q(led_reg[23]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[24] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[24]),
        .Q(led_reg[24]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[25] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[25]),
        .Q(led_reg[25]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[26] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[26]),
        .Q(led_reg[26]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[27] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[27]),
        .Q(led_reg[27]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[28] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[28]),
        .Q(led_reg[28]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[29] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[29]),
        .Q(led_reg[29]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[2] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[2]),
        .Q(led_reg[2]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[30] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[30]),
        .Q(led_reg[30]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[31] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[31]),
        .Q(led_reg[31]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[3] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[3]),
        .Q(led_reg[3]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[4] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[4]),
        .Q(led_reg[4]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[5] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[5]),
        .Q(led_reg[5]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[6] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[6]),
        .Q(led_reg[6]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[7] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[7]),
        .Q(led_reg[7]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[8] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[8]),
        .Q(led_reg[8]),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \led_reg_reg[9] 
       (.C(s_axi_ctrl_aclk),
        .CE(led_reg_1),
        .D(mm_wr_data[9]),
        .Q(led_reg[9]),
        .R(\cur_state[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_addr[10]_i_1 
       (.I0(s_axi_ctrl_awaddr[8]),
        .I1(s_axi_ctrl_araddr[8]),
        .I2(s_axi_ctrl_awvalid),
        .O(p_1_in[10]));
  LUT3 #(
    .INIT(8'hEA)) 
    \mm_addr[11]_i_1 
       (.I0(s_axi_ctrl_awvalid),
        .I1(Q),
        .I2(s_axi_ctrl_arvalid),
        .O(\mm_addr[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_addr[11]_i_2 
       (.I0(s_axi_ctrl_awaddr[9]),
        .I1(s_axi_ctrl_araddr[9]),
        .I2(s_axi_ctrl_awvalid),
        .O(p_1_in[11]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_addr[2]_i_1 
       (.I0(s_axi_ctrl_awaddr[0]),
        .I1(s_axi_ctrl_araddr[0]),
        .I2(s_axi_ctrl_awvalid),
        .O(p_1_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_addr[3]_i_1 
       (.I0(s_axi_ctrl_awaddr[1]),
        .I1(s_axi_ctrl_araddr[1]),
        .I2(s_axi_ctrl_awvalid),
        .O(p_1_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_addr[4]_i_1 
       (.I0(s_axi_ctrl_awaddr[2]),
        .I1(s_axi_ctrl_araddr[2]),
        .I2(s_axi_ctrl_awvalid),
        .O(p_1_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_addr[5]_i_1 
       (.I0(s_axi_ctrl_awaddr[3]),
        .I1(s_axi_ctrl_araddr[3]),
        .I2(s_axi_ctrl_awvalid),
        .O(p_1_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_addr[6]_i_1 
       (.I0(s_axi_ctrl_awaddr[4]),
        .I1(s_axi_ctrl_araddr[4]),
        .I2(s_axi_ctrl_awvalid),
        .O(p_1_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_addr[7]_i_1 
       (.I0(s_axi_ctrl_awaddr[5]),
        .I1(s_axi_ctrl_araddr[5]),
        .I2(s_axi_ctrl_awvalid),
        .O(p_1_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_addr[8]_i_1 
       (.I0(s_axi_ctrl_awaddr[6]),
        .I1(s_axi_ctrl_araddr[6]),
        .I2(s_axi_ctrl_awvalid),
        .O(p_1_in[8]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_addr[9]_i_1 
       (.I0(s_axi_ctrl_awaddr[7]),
        .I1(s_axi_ctrl_araddr[7]),
        .I2(s_axi_ctrl_awvalid),
        .O(p_1_in[9]));
  FDRE \mm_addr_reg[10] 
       (.C(s_axi_ctrl_aclk),
        .CE(\mm_addr[11]_i_1_n_0 ),
        .D(p_1_in[10]),
        .Q(\mm_addr_reg_n_0_[10] ),
        .R(1'b0));
  FDRE \mm_addr_reg[11] 
       (.C(s_axi_ctrl_aclk),
        .CE(\mm_addr[11]_i_1_n_0 ),
        .D(p_1_in[11]),
        .Q(\mm_addr_reg_n_0_[11] ),
        .R(1'b0));
  FDRE \mm_addr_reg[2] 
       (.C(s_axi_ctrl_aclk),
        .CE(\mm_addr[11]_i_1_n_0 ),
        .D(p_1_in[2]),
        .Q(mm_addr[2]),
        .R(1'b0));
  FDRE \mm_addr_reg[3] 
       (.C(s_axi_ctrl_aclk),
        .CE(\mm_addr[11]_i_1_n_0 ),
        .D(p_1_in[3]),
        .Q(mm_addr[3]),
        .R(1'b0));
  FDRE \mm_addr_reg[4] 
       (.C(s_axi_ctrl_aclk),
        .CE(\mm_addr[11]_i_1_n_0 ),
        .D(p_1_in[4]),
        .Q(mm_addr[4]),
        .R(1'b0));
  FDRE \mm_addr_reg[5] 
       (.C(s_axi_ctrl_aclk),
        .CE(\mm_addr[11]_i_1_n_0 ),
        .D(p_1_in[5]),
        .Q(mm_addr[5]),
        .R(1'b0));
  FDRE \mm_addr_reg[6] 
       (.C(s_axi_ctrl_aclk),
        .CE(\mm_addr[11]_i_1_n_0 ),
        .D(p_1_in[6]),
        .Q(\mm_addr_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \mm_addr_reg[7] 
       (.C(s_axi_ctrl_aclk),
        .CE(\mm_addr[11]_i_1_n_0 ),
        .D(p_1_in[7]),
        .Q(\mm_addr_reg_n_0_[7] ),
        .R(1'b0));
  FDRE \mm_addr_reg[8] 
       (.C(s_axi_ctrl_aclk),
        .CE(\mm_addr[11]_i_1_n_0 ),
        .D(p_1_in[8]),
        .Q(\mm_addr_reg_n_0_[8] ),
        .R(1'b0));
  FDRE \mm_addr_reg[9] 
       (.C(s_axi_ctrl_aclk),
        .CE(\mm_addr[11]_i_1_n_0 ),
        .D(p_1_in[9]),
        .Q(\mm_addr_reg_n_0_[9] ),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[0]_i_1 
       (.I0(rd_data[0]),
        .I1(tmp_data_sel[0]),
        .I2(rd_vld),
        .O(\mm_rd_data[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[10]_i_1 
       (.I0(rd_data[10]),
        .I1(tmp_data_sel[10]),
        .I2(rd_vld),
        .O(\mm_rd_data[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[11]_i_1 
       (.I0(rd_data[11]),
        .I1(tmp_data_sel[11]),
        .I2(rd_vld),
        .O(\mm_rd_data[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[12]_i_1 
       (.I0(rd_data[12]),
        .I1(tmp_data_sel[12]),
        .I2(rd_vld),
        .O(\mm_rd_data[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[13]_i_1 
       (.I0(rd_data[13]),
        .I1(tmp_data_sel[13]),
        .I2(rd_vld),
        .O(\mm_rd_data[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[14]_i_1 
       (.I0(rd_data[14]),
        .I1(tmp_data_sel[14]),
        .I2(rd_vld),
        .O(\mm_rd_data[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[15]_i_1 
       (.I0(rd_data[15]),
        .I1(tmp_data_sel[15]),
        .I2(rd_vld),
        .O(\mm_rd_data[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[16]_i_1 
       (.I0(rd_data[16]),
        .I1(tmp_data_sel[16]),
        .I2(rd_vld),
        .O(\mm_rd_data[16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[17]_i_1 
       (.I0(rd_data[17]),
        .I1(tmp_data_sel[17]),
        .I2(rd_vld),
        .O(\mm_rd_data[17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[18]_i_1 
       (.I0(rd_data[18]),
        .I1(tmp_data_sel[18]),
        .I2(rd_vld),
        .O(\mm_rd_data[18]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[19]_i_1 
       (.I0(rd_data[19]),
        .I1(tmp_data_sel[19]),
        .I2(rd_vld),
        .O(\mm_rd_data[19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[1]_i_1 
       (.I0(rd_data[1]),
        .I1(tmp_data_sel[1]),
        .I2(rd_vld),
        .O(\mm_rd_data[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[20]_i_1 
       (.I0(rd_data[20]),
        .I1(tmp_data_sel[20]),
        .I2(rd_vld),
        .O(\mm_rd_data[20]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[21]_i_1 
       (.I0(rd_data[21]),
        .I1(tmp_data_sel[21]),
        .I2(rd_vld),
        .O(\mm_rd_data[21]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[22]_i_1 
       (.I0(rd_data[22]),
        .I1(tmp_data_sel[22]),
        .I2(rd_vld),
        .O(\mm_rd_data[22]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[23]_i_1 
       (.I0(rd_data[23]),
        .I1(tmp_data_sel[23]),
        .I2(rd_vld),
        .O(\mm_rd_data[23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[24]_i_1 
       (.I0(rd_data[24]),
        .I1(tmp_data_sel[24]),
        .I2(rd_vld),
        .O(\mm_rd_data[24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[25]_i_1 
       (.I0(rd_data[25]),
        .I1(tmp_data_sel[25]),
        .I2(rd_vld),
        .O(\mm_rd_data[25]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[26]_i_1 
       (.I0(rd_data[26]),
        .I1(tmp_data_sel[26]),
        .I2(rd_vld),
        .O(\mm_rd_data[26]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[27]_i_1 
       (.I0(rd_data[27]),
        .I1(tmp_data_sel[27]),
        .I2(rd_vld),
        .O(\mm_rd_data[27]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[28]_i_1 
       (.I0(rd_data[28]),
        .I1(tmp_data_sel[28]),
        .I2(rd_vld),
        .O(\mm_rd_data[28]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[29]_i_1 
       (.I0(rd_data[29]),
        .I1(tmp_data_sel[29]),
        .I2(rd_vld),
        .O(\mm_rd_data[29]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[2]_i_1 
       (.I0(rd_data[2]),
        .I1(tmp_data_sel[2]),
        .I2(rd_vld),
        .O(\mm_rd_data[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[30]_i_1 
       (.I0(rd_data[30]),
        .I1(tmp_data_sel[30]),
        .I2(rd_vld),
        .O(\mm_rd_data[30]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[31]_i_1 
       (.I0(rd_data[31]),
        .I1(tmp_data_sel[31]),
        .I2(rd_vld),
        .O(\mm_rd_data[31]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[3]_i_1 
       (.I0(rd_data[3]),
        .I1(tmp_data_sel[3]),
        .I2(rd_vld),
        .O(\mm_rd_data[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[4]_i_1 
       (.I0(rd_data[4]),
        .I1(tmp_data_sel[4]),
        .I2(rd_vld),
        .O(\mm_rd_data[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[5]_i_1 
       (.I0(rd_data[5]),
        .I1(tmp_data_sel[5]),
        .I2(rd_vld),
        .O(\mm_rd_data[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[6]_i_1 
       (.I0(rd_data[6]),
        .I1(tmp_data_sel[6]),
        .I2(rd_vld),
        .O(\mm_rd_data[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[7]_i_1 
       (.I0(rd_data[7]),
        .I1(tmp_data_sel[7]),
        .I2(rd_vld),
        .O(\mm_rd_data[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[8]_i_1 
       (.I0(rd_data[8]),
        .I1(tmp_data_sel[8]),
        .I2(rd_vld),
        .O(\mm_rd_data[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \mm_rd_data[9]_i_1 
       (.I0(rd_data[9]),
        .I1(tmp_data_sel[9]),
        .I2(rd_vld),
        .O(\mm_rd_data[9]_i_1_n_0 ));
  FDRE \mm_rd_data_reg[0] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[0]_i_1_n_0 ),
        .Q(mm_rd_data[0]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[10] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[10]_i_1_n_0 ),
        .Q(mm_rd_data[10]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[11] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[11]_i_1_n_0 ),
        .Q(mm_rd_data[11]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[12] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[12]_i_1_n_0 ),
        .Q(mm_rd_data[12]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[13] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[13]_i_1_n_0 ),
        .Q(mm_rd_data[13]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[14] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[14]_i_1_n_0 ),
        .Q(mm_rd_data[14]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[15] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[15]_i_1_n_0 ),
        .Q(mm_rd_data[15]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[16] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[16]_i_1_n_0 ),
        .Q(mm_rd_data[16]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[17] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[17]_i_1_n_0 ),
        .Q(mm_rd_data[17]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[18] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[18]_i_1_n_0 ),
        .Q(mm_rd_data[18]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[19] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[19]_i_1_n_0 ),
        .Q(mm_rd_data[19]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[1] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[1]_i_1_n_0 ),
        .Q(mm_rd_data[1]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[20] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[20]_i_1_n_0 ),
        .Q(mm_rd_data[20]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[21] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[21]_i_1_n_0 ),
        .Q(mm_rd_data[21]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[22] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[22]_i_1_n_0 ),
        .Q(mm_rd_data[22]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[23] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[23]_i_1_n_0 ),
        .Q(mm_rd_data[23]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[24] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[24]_i_1_n_0 ),
        .Q(mm_rd_data[24]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[25] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[25]_i_1_n_0 ),
        .Q(mm_rd_data[25]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[26] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[26]_i_1_n_0 ),
        .Q(mm_rd_data[26]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[27] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[27]_i_1_n_0 ),
        .Q(mm_rd_data[27]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[28] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[28]_i_1_n_0 ),
        .Q(mm_rd_data[28]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[29] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[29]_i_1_n_0 ),
        .Q(mm_rd_data[29]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[2] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[2]_i_1_n_0 ),
        .Q(mm_rd_data[2]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[30] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[30]_i_1_n_0 ),
        .Q(mm_rd_data[30]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[31] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[31]_i_1_n_0 ),
        .Q(mm_rd_data[31]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[3] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[3]_i_1_n_0 ),
        .Q(mm_rd_data[3]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[4] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[4]_i_1_n_0 ),
        .Q(mm_rd_data[4]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[5] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[5]_i_1_n_0 ),
        .Q(mm_rd_data[5]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[6] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[6]_i_1_n_0 ),
        .Q(mm_rd_data[6]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[7] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[7]_i_1_n_0 ),
        .Q(mm_rd_data[7]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[8] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[8]_i_1_n_0 ),
        .Q(mm_rd_data[8]),
        .R(1'b0));
  FDRE \mm_rd_data_reg[9] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_rd_data[9]_i_1_n_0 ),
        .Q(mm_rd_data[9]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[0] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[0]),
        .Q(mm_wr_data[0]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[10] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[10]),
        .Q(mm_wr_data[10]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[11] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[11]),
        .Q(mm_wr_data[11]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[12] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[12]),
        .Q(mm_wr_data[12]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[13] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[13]),
        .Q(mm_wr_data[13]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[14] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[14]),
        .Q(mm_wr_data[14]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[15] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[15]),
        .Q(mm_wr_data[15]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[16] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[16]),
        .Q(mm_wr_data[16]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[17] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[17]),
        .Q(mm_wr_data[17]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[18] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[18]),
        .Q(mm_wr_data[18]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[19] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[19]),
        .Q(mm_wr_data[19]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[1] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[1]),
        .Q(mm_wr_data[1]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[20] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[20]),
        .Q(mm_wr_data[20]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[21] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[21]),
        .Q(mm_wr_data[21]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[22] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[22]),
        .Q(mm_wr_data[22]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[23] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[23]),
        .Q(mm_wr_data[23]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[24] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[24]),
        .Q(mm_wr_data[24]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[25] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[25]),
        .Q(mm_wr_data[25]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[26] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[26]),
        .Q(mm_wr_data[26]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[27] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[27]),
        .Q(mm_wr_data[27]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[28] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[28]),
        .Q(mm_wr_data[28]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[29] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[29]),
        .Q(mm_wr_data[29]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[2] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[2]),
        .Q(mm_wr_data[2]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[30] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[30]),
        .Q(mm_wr_data[30]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[31] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[31]),
        .Q(mm_wr_data[31]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[3] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[3]),
        .Q(mm_wr_data[3]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[4] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[4]),
        .Q(mm_wr_data[4]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[5] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[5]),
        .Q(mm_wr_data[5]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[6] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[6]),
        .Q(mm_wr_data[6]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[7] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[7]),
        .Q(mm_wr_data[7]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[8] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[8]),
        .Q(mm_wr_data[8]),
        .R(1'b0));
  FDRE \mm_wr_data_reg[9] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_wready0),
        .D(s_axi_ctrl_wdata[9]),
        .Q(mm_wr_data[9]),
        .R(1'b0));
  FDRE mm_wr_en_reg
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(s_axi_ctrl_wready0),
        .Q(mm_wr_en),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hF888)) 
    mm_wr_rd_en_i_1
       (.I0(s_axi_ctrl_wready_reg_0),
        .I1(s_axi_ctrl_wvalid),
        .I2(Q),
        .I3(s_axi_ctrl_arvalid),
        .O(mm_wr_rd_en0));
  FDRE mm_wr_rd_en_reg
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_rd_en0),
        .Q(mm_wr_rd_en),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \orx_recv_en[0]_i_1 
       (.I0(mm_wr_data[0]),
        .I1(s_axi_ctrl_aresetn),
        .I2(\orx_recv_en[0]_i_2_n_0 ),
        .I3(\led_reg[1]_i_2_n_0 ),
        .I4(orx_recv_en),
        .O(\orx_recv_en[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0010)) 
    \orx_recv_en[0]_i_2 
       (.I0(mm_addr[4]),
        .I1(mm_addr[2]),
        .I2(mm_addr[3]),
        .I3(mm_addr[5]),
        .O(\orx_recv_en[0]_i_2_n_0 ));
  FDRE \orx_recv_en_reg[0] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\orx_recv_en[0]_i_1_n_0 ),
        .Q(orx_recv_en),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0000020000000000)) 
    \orx_srx_user[7]_i_1 
       (.I0(s_axi_ctrl_aresetn),
        .I1(mm_addr[3]),
        .I2(mm_addr[2]),
        .I3(mm_addr[4]),
        .I4(mm_addr[5]),
        .I5(\led_reg[1]_i_2_n_0 ),
        .O(orx_srx_user));
  FDRE \orx_srx_user_reg[0] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_user),
        .D(mm_wr_data[0]),
        .Q(\orx_srx_user_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \orx_srx_user_reg[1] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_user),
        .D(mm_wr_data[1]),
        .Q(\orx_srx_user_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \orx_srx_user_reg[2] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_user),
        .D(mm_wr_data[2]),
        .Q(\orx_srx_user_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \orx_srx_user_reg[3] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_user),
        .D(mm_wr_data[3]),
        .Q(\orx_srx_user_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \orx_srx_user_reg[4] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_user),
        .D(mm_wr_data[4]),
        .Q(\orx_srx_user_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \orx_srx_user_reg[5] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_user),
        .D(mm_wr_data[5]),
        .Q(\orx_srx_user_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \orx_srx_user_reg[6] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_user),
        .D(mm_wr_data[6]),
        .Q(\orx_srx_user_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \orx_srx_user_reg[7] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_user),
        .D(mm_wr_data[7]),
        .Q(\orx_srx_user_reg_n_0_[7] ),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h02000000)) 
    \orx_srx_vld[15]_i_1 
       (.I0(\led_reg[1]_i_2_n_0 ),
        .I1(mm_addr[5]),
        .I2(mm_addr[4]),
        .I3(mm_addr[2]),
        .I4(mm_addr[3]),
        .O(orx_srx_vld));
  FDRE \orx_srx_vld_reg[0] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_vld),
        .D(mm_wr_data[0]),
        .Q(\orx_srx_vld_reg_n_0_[0] ),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \orx_srx_vld_reg[10] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_vld),
        .D(mm_wr_data[10]),
        .Q(\orx_srx_vld_reg_n_0_[10] ),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \orx_srx_vld_reg[11] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_vld),
        .D(mm_wr_data[11]),
        .Q(\orx_srx_vld_reg_n_0_[11] ),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \orx_srx_vld_reg[12] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_vld),
        .D(mm_wr_data[12]),
        .Q(\orx_srx_vld_reg_n_0_[12] ),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \orx_srx_vld_reg[13] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_vld),
        .D(mm_wr_data[13]),
        .Q(\orx_srx_vld_reg_n_0_[13] ),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \orx_srx_vld_reg[14] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_vld),
        .D(mm_wr_data[14]),
        .Q(\orx_srx_vld_reg_n_0_[14] ),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \orx_srx_vld_reg[15] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_vld),
        .D(mm_wr_data[15]),
        .Q(\orx_srx_vld_reg_n_0_[15] ),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \orx_srx_vld_reg[1] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_vld),
        .D(mm_wr_data[1]),
        .Q(\orx_srx_vld_reg_n_0_[1] ),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \orx_srx_vld_reg[2] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_vld),
        .D(mm_wr_data[2]),
        .Q(\orx_srx_vld_reg_n_0_[2] ),
        .R(\cur_state[0]_i_1_n_0 ));
  FDSE \orx_srx_vld_reg[3] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_vld),
        .D(mm_wr_data[3]),
        .Q(\orx_srx_vld_reg_n_0_[3] ),
        .S(\cur_state[0]_i_1_n_0 ));
  FDRE \orx_srx_vld_reg[4] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_vld),
        .D(mm_wr_data[4]),
        .Q(\orx_srx_vld_reg_n_0_[4] ),
        .R(\cur_state[0]_i_1_n_0 ));
  FDSE \orx_srx_vld_reg[5] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_vld),
        .D(mm_wr_data[5]),
        .Q(\orx_srx_vld_reg_n_0_[5] ),
        .S(\cur_state[0]_i_1_n_0 ));
  FDSE \orx_srx_vld_reg[6] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_vld),
        .D(mm_wr_data[6]),
        .Q(\orx_srx_vld_reg_n_0_[6] ),
        .S(\cur_state[0]_i_1_n_0 ));
  FDSE \orx_srx_vld_reg[7] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_vld),
        .D(mm_wr_data[7]),
        .Q(\orx_srx_vld_reg_n_0_[7] ),
        .S(\cur_state[0]_i_1_n_0 ));
  FDSE \orx_srx_vld_reg[8] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_vld),
        .D(mm_wr_data[8]),
        .Q(\orx_srx_vld_reg_n_0_[8] ),
        .S(\cur_state[0]_i_1_n_0 ));
  FDSE \orx_srx_vld_reg[9] 
       (.C(s_axi_ctrl_aclk),
        .CE(orx_srx_vld),
        .D(mm_wr_data[9]),
        .Q(\orx_srx_vld_reg_n_0_[9] ),
        .S(\cur_state[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000002)) 
    \rst_reg[3]_i_1 
       (.I0(\led_reg[1]_i_2_n_0 ),
        .I1(mm_addr[5]),
        .I2(mm_addr[3]),
        .I3(mm_addr[2]),
        .I4(mm_addr[4]),
        .O(rst_reg_2));
  FDRE \rst_reg_reg[0] 
       (.C(s_axi_ctrl_aclk),
        .CE(rst_reg_2),
        .D(mm_wr_data[0]),
        .Q(\rst_reg_reg_n_0_[0] ),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \rst_reg_reg[1] 
       (.C(s_axi_ctrl_aclk),
        .CE(rst_reg_2),
        .D(mm_wr_data[1]),
        .Q(cpg_rstn),
        .R(\cur_state[0]_i_1_n_0 ));
  FDRE \rst_reg_reg[2] 
       (.C(s_axi_ctrl_aclk),
        .CE(rst_reg_2),
        .D(mm_wr_data[2]),
        .Q(dpd_rstn),
        .R(\cur_state[0]_i_1_n_0 ));
  FDSE \rst_reg_reg[3] 
       (.C(s_axi_ctrl_aclk),
        .CE(rst_reg_2),
        .D(mm_wr_data[3]),
        .Q(rst_reg),
        .S(\cur_state[0]_i_1_n_0 ));
  FDRE s_axi_ctrl_awready_reg
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(s_axi_ctrl_aresetn),
        .Q(s_axi_ctrl_awready),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h0F88)) 
    s_axi_ctrl_bvalid_i_1
       (.I0(s_axi_ctrl_wvalid),
        .I1(s_axi_ctrl_wready_reg_0),
        .I2(s_axi_ctrl_bready),
        .I3(s_axi_ctrl_bvalid),
        .O(s_axi_ctrl_bvalid_i_1_n_0));
  FDRE s_axi_ctrl_bvalid_reg
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(s_axi_ctrl_bvalid_i_1_n_0),
        .Q(s_axi_ctrl_bvalid),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    \s_axi_ctrl_rdata[31]_i_1 
       (.I0(p_1_in_0),
        .I1(p_0_in2_in),
        .O(s_axi_ctrl_rdata0));
  FDRE \s_axi_ctrl_rdata_reg[0] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[0]),
        .Q(s_axi_ctrl_rdata[0]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[10] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[10]),
        .Q(s_axi_ctrl_rdata[10]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[11] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[11]),
        .Q(s_axi_ctrl_rdata[11]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[12] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[12]),
        .Q(s_axi_ctrl_rdata[12]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[13] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[13]),
        .Q(s_axi_ctrl_rdata[13]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[14] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[14]),
        .Q(s_axi_ctrl_rdata[14]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[15] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[15]),
        .Q(s_axi_ctrl_rdata[15]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[16] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[16]),
        .Q(s_axi_ctrl_rdata[16]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[17] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[17]),
        .Q(s_axi_ctrl_rdata[17]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[18] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[18]),
        .Q(s_axi_ctrl_rdata[18]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[19] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[19]),
        .Q(s_axi_ctrl_rdata[19]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[1] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[1]),
        .Q(s_axi_ctrl_rdata[1]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[20] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[20]),
        .Q(s_axi_ctrl_rdata[20]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[21] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[21]),
        .Q(s_axi_ctrl_rdata[21]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[22] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[22]),
        .Q(s_axi_ctrl_rdata[22]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[23] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[23]),
        .Q(s_axi_ctrl_rdata[23]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[24] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[24]),
        .Q(s_axi_ctrl_rdata[24]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[25] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[25]),
        .Q(s_axi_ctrl_rdata[25]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[26] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[26]),
        .Q(s_axi_ctrl_rdata[26]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[27] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[27]),
        .Q(s_axi_ctrl_rdata[27]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[28] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[28]),
        .Q(s_axi_ctrl_rdata[28]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[29] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[29]),
        .Q(s_axi_ctrl_rdata[29]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[2] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[2]),
        .Q(s_axi_ctrl_rdata[2]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[30] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[30]),
        .Q(s_axi_ctrl_rdata[30]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[31] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[31]),
        .Q(s_axi_ctrl_rdata[31]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[3] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[3]),
        .Q(s_axi_ctrl_rdata[3]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[4] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[4]),
        .Q(s_axi_ctrl_rdata[4]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[5] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[5]),
        .Q(s_axi_ctrl_rdata[5]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[6] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[6]),
        .Q(s_axi_ctrl_rdata[6]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[7] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[7]),
        .Q(s_axi_ctrl_rdata[7]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[8] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[8]),
        .Q(s_axi_ctrl_rdata[8]),
        .R(1'b0));
  FDRE \s_axi_ctrl_rdata_reg[9] 
       (.C(s_axi_ctrl_aclk),
        .CE(s_axi_ctrl_rdata0),
        .D(mm_rd_data[9]),
        .Q(s_axi_ctrl_rdata[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h3A)) 
    s_axi_ctrl_rvalid_i_1
       (.I0(p_1_in_0),
        .I1(s_axi_ctrl_rready),
        .I2(s_axi_ctrl_rvalid_reg_0),
        .O(s_axi_ctrl_rvalid_i_1_n_0));
  FDRE s_axi_ctrl_rvalid_reg
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(s_axi_ctrl_rvalid_i_1_n_0),
        .Q(s_axi_ctrl_rvalid_reg_0),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    s_axi_ctrl_wready_i_1
       (.I0(s_axi_ctrl_wvalid),
        .I1(s_axi_ctrl_wready_reg_0),
        .O(s_axi_ctrl_wready0));
  LUT2 #(
    .INIT(4'hE)) 
    s_axi_ctrl_wready_i_2
       (.I0(s_axi_ctrl_awvalid),
        .I1(s_axi_ctrl_wready_reg_0),
        .O(s_axi_ctrl_wready_i_2_n_0));
  FDRE s_axi_ctrl_wready_reg
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(s_axi_ctrl_wready_i_2_n_0),
        .Q(s_axi_ctrl_wready_reg_0),
        .R(s_axi_ctrl_wready0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \test_chan_en[7]_i_1 
       (.I0(s_axi_ctrl_aresetn),
        .I1(mm_addr[3]),
        .I2(mm_addr[4]),
        .I3(mm_addr[2]),
        .I4(mm_addr[5]),
        .I5(\led_reg[1]_i_2_n_0 ),
        .O(test_chan_en));
  FDRE \test_chan_en_reg[0] 
       (.C(s_axi_ctrl_aclk),
        .CE(test_chan_en),
        .D(mm_wr_data[0]),
        .Q(\test_chan_en_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \test_chan_en_reg[1] 
       (.C(s_axi_ctrl_aclk),
        .CE(test_chan_en),
        .D(mm_wr_data[1]),
        .Q(\test_chan_en_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \test_chan_en_reg[2] 
       (.C(s_axi_ctrl_aclk),
        .CE(test_chan_en),
        .D(mm_wr_data[2]),
        .Q(\test_chan_en_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \test_chan_en_reg[3] 
       (.C(s_axi_ctrl_aclk),
        .CE(test_chan_en),
        .D(mm_wr_data[3]),
        .Q(\test_chan_en_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \test_chan_en_reg[4] 
       (.C(s_axi_ctrl_aclk),
        .CE(test_chan_en),
        .D(mm_wr_data[4]),
        .Q(\test_chan_en_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \test_chan_en_reg[5] 
       (.C(s_axi_ctrl_aclk),
        .CE(test_chan_en),
        .D(mm_wr_data[5]),
        .Q(\test_chan_en_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \test_chan_en_reg[6] 
       (.C(s_axi_ctrl_aclk),
        .CE(test_chan_en),
        .D(mm_wr_data[6]),
        .Q(\test_chan_en_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \test_chan_en_reg[7] 
       (.C(s_axi_ctrl_aclk),
        .CE(test_chan_en),
        .D(mm_wr_data[7]),
        .Q(\test_chan_en_reg_n_0_[7] ),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \test_mode_en[3]_i_1 
       (.I0(s_axi_ctrl_aresetn),
        .I1(mm_addr[4]),
        .I2(mm_addr[2]),
        .I3(mm_addr[3]),
        .I4(mm_addr[5]),
        .I5(\led_reg[1]_i_2_n_0 ),
        .O(test_mode_en));
  FDRE \test_mode_en_reg[0] 
       (.C(s_axi_ctrl_aclk),
        .CE(test_mode_en),
        .D(mm_wr_data[0]),
        .Q(\test_mode_en_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \test_mode_en_reg[1] 
       (.C(s_axi_ctrl_aclk),
        .CE(test_mode_en),
        .D(mm_wr_data[1]),
        .Q(\test_mode_en_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \test_mode_en_reg[2] 
       (.C(s_axi_ctrl_aclk),
        .CE(test_mode_en),
        .D(mm_wr_data[2]),
        .Q(\test_mode_en_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \test_mode_en_reg[3] 
       (.C(s_axi_ctrl_aclk),
        .CE(test_mode_en),
        .D(mm_wr_data[3]),
        .Q(\test_mode_en_reg_n_0_[3] ),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tmp_data_sel[0]_i_2 
       (.I0(\orx_srx_vld_reg_n_0_[0] ),
        .I1(orx_recv_en),
        .I2(s_axi_ctrl_araddr[1]),
        .I3(led_test[0]),
        .I4(s_axi_ctrl_araddr[0]),
        .I5(rst_post_reg[0]),
        .O(\tmp_data_sel[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \tmp_data_sel[0]_i_3 
       (.I0(\test_chan_en_reg_n_0_[0] ),
        .I1(s_axi_ctrl_araddr[1]),
        .I2(\test_mode_en_reg_n_0_[0] ),
        .I3(s_axi_ctrl_araddr[0]),
        .I4(\orx_srx_user_reg_n_0_[0] ),
        .O(\tmp_data_sel[0]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hE500E000)) 
    \tmp_data_sel[10]_i_1 
       (.I0(s_axi_ctrl_araddr[2]),
        .I1(\orx_srx_vld_reg_n_0_[10] ),
        .I2(s_axi_ctrl_araddr[1]),
        .I3(s_axi_ctrl_araddr[0]),
        .I4(led_reg[10]),
        .O(\tmp_data_sel[10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h0000C808)) 
    \tmp_data_sel[11]_i_1 
       (.I0(led_reg[11]),
        .I1(s_axi_ctrl_araddr[0]),
        .I2(s_axi_ctrl_araddr[1]),
        .I3(\orx_srx_vld_reg_n_0_[11] ),
        .I4(s_axi_ctrl_araddr[2]),
        .O(\tmp_data_sel[11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hE500E000)) 
    \tmp_data_sel[12]_i_1 
       (.I0(s_axi_ctrl_araddr[2]),
        .I1(\orx_srx_vld_reg_n_0_[12] ),
        .I2(s_axi_ctrl_araddr[1]),
        .I3(s_axi_ctrl_araddr[0]),
        .I4(led_reg[12]),
        .O(\tmp_data_sel[12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h0000C808)) 
    \tmp_data_sel[13]_i_1 
       (.I0(led_reg[13]),
        .I1(s_axi_ctrl_araddr[0]),
        .I2(s_axi_ctrl_araddr[1]),
        .I3(\orx_srx_vld_reg_n_0_[13] ),
        .I4(s_axi_ctrl_araddr[2]),
        .O(\tmp_data_sel[13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hE500E000)) 
    \tmp_data_sel[14]_i_1 
       (.I0(s_axi_ctrl_araddr[2]),
        .I1(\orx_srx_vld_reg_n_0_[14] ),
        .I2(s_axi_ctrl_araddr[1]),
        .I3(s_axi_ctrl_araddr[0]),
        .I4(led_reg[14]),
        .O(\tmp_data_sel[14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h0000C808)) 
    \tmp_data_sel[15]_i_1 
       (.I0(led_reg[15]),
        .I1(s_axi_ctrl_araddr[0]),
        .I2(s_axi_ctrl_araddr[1]),
        .I3(\orx_srx_vld_reg_n_0_[15] ),
        .I4(s_axi_ctrl_araddr[2]),
        .O(\tmp_data_sel[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h0040)) 
    \tmp_data_sel[16]_i_1 
       (.I0(s_axi_ctrl_araddr[1]),
        .I1(s_axi_ctrl_araddr[0]),
        .I2(led_reg[16]),
        .I3(s_axi_ctrl_araddr[2]),
        .O(\tmp_data_sel[16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h0040)) 
    \tmp_data_sel[17]_i_1 
       (.I0(s_axi_ctrl_araddr[1]),
        .I1(s_axi_ctrl_araddr[0]),
        .I2(led_reg[17]),
        .I3(s_axi_ctrl_araddr[2]),
        .O(\tmp_data_sel[17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hA040)) 
    \tmp_data_sel[18]_i_1 
       (.I0(s_axi_ctrl_araddr[2]),
        .I1(led_reg[18]),
        .I2(s_axi_ctrl_araddr[0]),
        .I3(s_axi_ctrl_araddr[1]),
        .O(\tmp_data_sel[18]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0040)) 
    \tmp_data_sel[19]_i_1 
       (.I0(s_axi_ctrl_araddr[1]),
        .I1(s_axi_ctrl_araddr[0]),
        .I2(led_reg[19]),
        .I3(s_axi_ctrl_araddr[2]),
        .O(\tmp_data_sel[19]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \tmp_data_sel[1]_i_2 
       (.I0(\orx_srx_vld_reg_n_0_[1] ),
        .I1(s_axi_ctrl_araddr[1]),
        .I2(led_test[1]),
        .I3(s_axi_ctrl_araddr[0]),
        .I4(rst_post_reg[1]),
        .O(\tmp_data_sel[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \tmp_data_sel[1]_i_3 
       (.I0(\test_chan_en_reg_n_0_[1] ),
        .I1(s_axi_ctrl_araddr[1]),
        .I2(\test_mode_en_reg_n_0_[1] ),
        .I3(s_axi_ctrl_araddr[0]),
        .I4(\orx_srx_user_reg_n_0_[1] ),
        .O(\tmp_data_sel[1]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hA040)) 
    \tmp_data_sel[20]_i_1 
       (.I0(s_axi_ctrl_araddr[2]),
        .I1(led_reg[20]),
        .I2(s_axi_ctrl_araddr[0]),
        .I3(s_axi_ctrl_araddr[1]),
        .O(\tmp_data_sel[20]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hA040)) 
    \tmp_data_sel[21]_i_1 
       (.I0(s_axi_ctrl_araddr[2]),
        .I1(led_reg[21]),
        .I2(s_axi_ctrl_araddr[0]),
        .I3(s_axi_ctrl_araddr[1]),
        .O(\tmp_data_sel[21]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h0040)) 
    \tmp_data_sel[22]_i_1 
       (.I0(s_axi_ctrl_araddr[1]),
        .I1(s_axi_ctrl_araddr[0]),
        .I2(led_reg[22]),
        .I3(s_axi_ctrl_araddr[2]),
        .O(\tmp_data_sel[22]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h0040)) 
    \tmp_data_sel[23]_i_1 
       (.I0(s_axi_ctrl_araddr[1]),
        .I1(s_axi_ctrl_araddr[0]),
        .I2(led_reg[23]),
        .I3(s_axi_ctrl_araddr[2]),
        .O(\tmp_data_sel[23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h0040)) 
    \tmp_data_sel[24]_i_1 
       (.I0(s_axi_ctrl_araddr[1]),
        .I1(s_axi_ctrl_araddr[0]),
        .I2(led_reg[24]),
        .I3(s_axi_ctrl_araddr[2]),
        .O(\tmp_data_sel[24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hA040)) 
    \tmp_data_sel[25]_i_1 
       (.I0(s_axi_ctrl_araddr[2]),
        .I1(led_reg[25]),
        .I2(s_axi_ctrl_araddr[0]),
        .I3(s_axi_ctrl_araddr[1]),
        .O(\tmp_data_sel[25]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h0040)) 
    \tmp_data_sel[26]_i_1 
       (.I0(s_axi_ctrl_araddr[1]),
        .I1(s_axi_ctrl_araddr[0]),
        .I2(led_reg[26]),
        .I3(s_axi_ctrl_araddr[2]),
        .O(\tmp_data_sel[26]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h0040)) 
    \tmp_data_sel[27]_i_1 
       (.I0(s_axi_ctrl_araddr[1]),
        .I1(s_axi_ctrl_araddr[0]),
        .I2(led_reg[27]),
        .I3(s_axi_ctrl_araddr[2]),
        .O(\tmp_data_sel[27]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hA040)) 
    \tmp_data_sel[28]_i_1 
       (.I0(s_axi_ctrl_araddr[2]),
        .I1(led_reg[28]),
        .I2(s_axi_ctrl_araddr[0]),
        .I3(s_axi_ctrl_araddr[1]),
        .O(\tmp_data_sel[28]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h0040)) 
    \tmp_data_sel[29]_i_1 
       (.I0(s_axi_ctrl_araddr[1]),
        .I1(s_axi_ctrl_araddr[0]),
        .I2(led_reg[29]),
        .I3(s_axi_ctrl_araddr[2]),
        .O(\tmp_data_sel[29]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \tmp_data_sel[2]_i_2 
       (.I0(\orx_srx_vld_reg_n_0_[2] ),
        .I1(s_axi_ctrl_araddr[1]),
        .I2(led_reg[2]),
        .I3(s_axi_ctrl_araddr[0]),
        .I4(rst_post_reg[2]),
        .O(\tmp_data_sel[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \tmp_data_sel[2]_i_3 
       (.I0(\test_chan_en_reg_n_0_[2] ),
        .I1(s_axi_ctrl_araddr[1]),
        .I2(\test_mode_en_reg_n_0_[2] ),
        .I3(s_axi_ctrl_araddr[0]),
        .I4(\orx_srx_user_reg_n_0_[2] ),
        .O(\tmp_data_sel[2]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h0040)) 
    \tmp_data_sel[30]_i_1 
       (.I0(s_axi_ctrl_araddr[1]),
        .I1(s_axi_ctrl_araddr[0]),
        .I2(led_reg[30]),
        .I3(s_axi_ctrl_araddr[2]),
        .O(\tmp_data_sel[30]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \tmp_data_sel[31]_i_1 
       (.I0(s_axi_ctrl_araddr[3]),
        .I1(s_axi_ctrl_araddr[9]),
        .I2(s_axi_ctrl_araddr[8]),
        .O(\tmp_data_sel[31]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \tmp_data_sel[31]_i_2 
       (.I0(s_axi_ctrl_araddr[9]),
        .I1(s_axi_ctrl_araddr[8]),
        .O(\tmp_data_sel[31]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h0040)) 
    \tmp_data_sel[31]_i_3 
       (.I0(s_axi_ctrl_araddr[1]),
        .I1(s_axi_ctrl_araddr[0]),
        .I2(led_reg[31]),
        .I3(s_axi_ctrl_araddr[2]),
        .O(\tmp_data_sel[31]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \tmp_data_sel[3]_i_2 
       (.I0(\orx_srx_vld_reg_n_0_[3] ),
        .I1(s_axi_ctrl_araddr[1]),
        .I2(led_reg[3]),
        .I3(s_axi_ctrl_araddr[0]),
        .I4(rst_post_reg[3]),
        .O(\tmp_data_sel[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFCBBFC88)) 
    \tmp_data_sel[3]_i_3 
       (.I0(\test_chan_en_reg_n_0_[3] ),
        .I1(s_axi_ctrl_araddr[1]),
        .I2(\test_mode_en_reg_n_0_[3] ),
        .I3(s_axi_ctrl_araddr[0]),
        .I4(\orx_srx_user_reg_n_0_[3] ),
        .O(\tmp_data_sel[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCCB8FFFFCCB80000)) 
    \tmp_data_sel[4]_i_1 
       (.I0(\test_chan_en_reg_n_0_[4] ),
        .I1(s_axi_ctrl_araddr[1]),
        .I2(\orx_srx_user_reg_n_0_[4] ),
        .I3(s_axi_ctrl_araddr[0]),
        .I4(s_axi_ctrl_araddr[2]),
        .I5(\tmp_data_sel[4]_i_2_n_0 ),
        .O(\tmp_data_sel[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \tmp_data_sel[4]_i_2 
       (.I0(\orx_srx_vld_reg_n_0_[4] ),
        .I1(s_axi_ctrl_araddr[1]),
        .I2(led_reg[4]),
        .I3(s_axi_ctrl_araddr[0]),
        .I4(rst_post_reg[4]),
        .O(\tmp_data_sel[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCCB8FFFFCCB80000)) 
    \tmp_data_sel[5]_i_1 
       (.I0(\test_chan_en_reg_n_0_[5] ),
        .I1(s_axi_ctrl_araddr[1]),
        .I2(\orx_srx_user_reg_n_0_[5] ),
        .I3(s_axi_ctrl_araddr[0]),
        .I4(s_axi_ctrl_araddr[2]),
        .I5(\tmp_data_sel[5]_i_2_n_0 ),
        .O(\tmp_data_sel[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \tmp_data_sel[5]_i_2 
       (.I0(\orx_srx_vld_reg_n_0_[5] ),
        .I1(s_axi_ctrl_araddr[1]),
        .I2(led_reg[5]),
        .I3(s_axi_ctrl_araddr[0]),
        .I4(rst_post_reg[5]),
        .O(\tmp_data_sel[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCCB8FFFFCCB80000)) 
    \tmp_data_sel[6]_i_1 
       (.I0(\test_chan_en_reg_n_0_[6] ),
        .I1(s_axi_ctrl_araddr[1]),
        .I2(\orx_srx_user_reg_n_0_[6] ),
        .I3(s_axi_ctrl_araddr[0]),
        .I4(s_axi_ctrl_araddr[2]),
        .I5(\tmp_data_sel[6]_i_2_n_0 ),
        .O(\tmp_data_sel[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \tmp_data_sel[6]_i_2 
       (.I0(\orx_srx_vld_reg_n_0_[6] ),
        .I1(s_axi_ctrl_araddr[1]),
        .I2(led_reg[6]),
        .I3(s_axi_ctrl_araddr[0]),
        .I4(rst_post_reg[6]),
        .O(\tmp_data_sel[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \tmp_data_sel[7]_i_1 
       (.I0(\test_chan_en_reg_n_0_[7] ),
        .I1(s_axi_ctrl_araddr[1]),
        .I2(\orx_srx_user_reg_n_0_[7] ),
        .I3(s_axi_ctrl_araddr[0]),
        .I4(s_axi_ctrl_araddr[2]),
        .I5(\tmp_data_sel[7]_i_2_n_0 ),
        .O(\tmp_data_sel[7]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB080)) 
    \tmp_data_sel[7]_i_2 
       (.I0(\orx_srx_vld_reg_n_0_[7] ),
        .I1(s_axi_ctrl_araddr[1]),
        .I2(s_axi_ctrl_araddr[0]),
        .I3(led_reg[7]),
        .O(\tmp_data_sel[7]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0000C808)) 
    \tmp_data_sel[8]_i_1 
       (.I0(led_reg[8]),
        .I1(s_axi_ctrl_araddr[0]),
        .I2(s_axi_ctrl_araddr[1]),
        .I3(\orx_srx_vld_reg_n_0_[8] ),
        .I4(s_axi_ctrl_araddr[2]),
        .O(\tmp_data_sel[8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hE500E000)) 
    \tmp_data_sel[9]_i_1 
       (.I0(s_axi_ctrl_araddr[2]),
        .I1(\orx_srx_vld_reg_n_0_[9] ),
        .I2(s_axi_ctrl_araddr[1]),
        .I3(s_axi_ctrl_araddr[0]),
        .I4(led_reg[9]),
        .O(\tmp_data_sel[9]_i_1_n_0 ));
  FDRE \tmp_data_sel_reg[0] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel_reg[0]_i_1_n_0 ),
        .Q(tmp_data_sel[0]),
        .R(\tmp_data_sel[31]_i_1_n_0 ));
  MUXF7 \tmp_data_sel_reg[0]_i_1 
       (.I0(\tmp_data_sel[0]_i_2_n_0 ),
        .I1(\tmp_data_sel[0]_i_3_n_0 ),
        .O(\tmp_data_sel_reg[0]_i_1_n_0 ),
        .S(s_axi_ctrl_araddr[2]));
  FDSE \tmp_data_sel_reg[10] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[10]_i_1_n_0 ),
        .Q(tmp_data_sel[10]),
        .S(\tmp_data_sel[31]_i_1_n_0 ));
  FDRE \tmp_data_sel_reg[11] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[11]_i_1_n_0 ),
        .Q(tmp_data_sel[11]),
        .R(\tmp_data_sel[31]_i_1_n_0 ));
  FDSE \tmp_data_sel_reg[12] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[12]_i_1_n_0 ),
        .Q(tmp_data_sel[12]),
        .S(\tmp_data_sel[31]_i_1_n_0 ));
  FDRE \tmp_data_sel_reg[13] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[13]_i_1_n_0 ),
        .Q(tmp_data_sel[13]),
        .R(\tmp_data_sel[31]_i_1_n_0 ));
  FDSE \tmp_data_sel_reg[14] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[14]_i_1_n_0 ),
        .Q(tmp_data_sel[14]),
        .S(\tmp_data_sel[31]_i_1_n_0 ));
  FDRE \tmp_data_sel_reg[15] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[15]_i_1_n_0 ),
        .Q(tmp_data_sel[15]),
        .R(\tmp_data_sel[31]_i_1_n_0 ));
  FDRE \tmp_data_sel_reg[16] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[16]_i_1_n_0 ),
        .Q(tmp_data_sel[16]),
        .R(\tmp_data_sel[31]_i_1_n_0 ));
  FDRE \tmp_data_sel_reg[17] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[17]_i_1_n_0 ),
        .Q(tmp_data_sel[17]),
        .R(\tmp_data_sel[31]_i_1_n_0 ));
  FDSE \tmp_data_sel_reg[18] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[18]_i_1_n_0 ),
        .Q(tmp_data_sel[18]),
        .S(\tmp_data_sel[31]_i_1_n_0 ));
  FDRE \tmp_data_sel_reg[19] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[19]_i_1_n_0 ),
        .Q(tmp_data_sel[19]),
        .R(\tmp_data_sel[31]_i_1_n_0 ));
  FDRE \tmp_data_sel_reg[1] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel_reg[1]_i_1_n_0 ),
        .Q(tmp_data_sel[1]),
        .R(\tmp_data_sel[31]_i_1_n_0 ));
  MUXF7 \tmp_data_sel_reg[1]_i_1 
       (.I0(\tmp_data_sel[1]_i_2_n_0 ),
        .I1(\tmp_data_sel[1]_i_3_n_0 ),
        .O(\tmp_data_sel_reg[1]_i_1_n_0 ),
        .S(s_axi_ctrl_araddr[2]));
  FDSE \tmp_data_sel_reg[20] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[20]_i_1_n_0 ),
        .Q(tmp_data_sel[20]),
        .S(\tmp_data_sel[31]_i_1_n_0 ));
  FDSE \tmp_data_sel_reg[21] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[21]_i_1_n_0 ),
        .Q(tmp_data_sel[21]),
        .S(\tmp_data_sel[31]_i_1_n_0 ));
  FDRE \tmp_data_sel_reg[22] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[22]_i_1_n_0 ),
        .Q(tmp_data_sel[22]),
        .R(\tmp_data_sel[31]_i_1_n_0 ));
  FDRE \tmp_data_sel_reg[23] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[23]_i_1_n_0 ),
        .Q(tmp_data_sel[23]),
        .R(\tmp_data_sel[31]_i_1_n_0 ));
  FDRE \tmp_data_sel_reg[24] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[24]_i_1_n_0 ),
        .Q(tmp_data_sel[24]),
        .R(\tmp_data_sel[31]_i_1_n_0 ));
  FDSE \tmp_data_sel_reg[25] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[25]_i_1_n_0 ),
        .Q(tmp_data_sel[25]),
        .S(\tmp_data_sel[31]_i_1_n_0 ));
  FDRE \tmp_data_sel_reg[26] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[26]_i_1_n_0 ),
        .Q(tmp_data_sel[26]),
        .R(\tmp_data_sel[31]_i_1_n_0 ));
  FDRE \tmp_data_sel_reg[27] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[27]_i_1_n_0 ),
        .Q(tmp_data_sel[27]),
        .R(\tmp_data_sel[31]_i_1_n_0 ));
  FDSE \tmp_data_sel_reg[28] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[28]_i_1_n_0 ),
        .Q(tmp_data_sel[28]),
        .S(\tmp_data_sel[31]_i_1_n_0 ));
  FDRE \tmp_data_sel_reg[29] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[29]_i_1_n_0 ),
        .Q(tmp_data_sel[29]),
        .R(\tmp_data_sel[31]_i_1_n_0 ));
  FDRE \tmp_data_sel_reg[2] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel_reg[2]_i_1_n_0 ),
        .Q(tmp_data_sel[2]),
        .R(\tmp_data_sel[31]_i_1_n_0 ));
  MUXF7 \tmp_data_sel_reg[2]_i_1 
       (.I0(\tmp_data_sel[2]_i_2_n_0 ),
        .I1(\tmp_data_sel[2]_i_3_n_0 ),
        .O(\tmp_data_sel_reg[2]_i_1_n_0 ),
        .S(s_axi_ctrl_araddr[2]));
  FDRE \tmp_data_sel_reg[30] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[30]_i_1_n_0 ),
        .Q(tmp_data_sel[30]),
        .R(\tmp_data_sel[31]_i_1_n_0 ));
  FDRE \tmp_data_sel_reg[31] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[31]_i_3_n_0 ),
        .Q(tmp_data_sel[31]),
        .R(\tmp_data_sel[31]_i_1_n_0 ));
  FDSE \tmp_data_sel_reg[3] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel_reg[3]_i_1_n_0 ),
        .Q(tmp_data_sel[3]),
        .S(\tmp_data_sel[31]_i_1_n_0 ));
  MUXF7 \tmp_data_sel_reg[3]_i_1 
       (.I0(\tmp_data_sel[3]_i_2_n_0 ),
        .I1(\tmp_data_sel[3]_i_3_n_0 ),
        .O(\tmp_data_sel_reg[3]_i_1_n_0 ),
        .S(s_axi_ctrl_araddr[2]));
  FDSE \tmp_data_sel_reg[4] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[4]_i_1_n_0 ),
        .Q(tmp_data_sel[4]),
        .S(\tmp_data_sel[31]_i_1_n_0 ));
  FDSE \tmp_data_sel_reg[5] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[5]_i_1_n_0 ),
        .Q(tmp_data_sel[5]),
        .S(\tmp_data_sel[31]_i_1_n_0 ));
  FDSE \tmp_data_sel_reg[6] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[6]_i_1_n_0 ),
        .Q(tmp_data_sel[6]),
        .S(\tmp_data_sel[31]_i_1_n_0 ));
  FDRE \tmp_data_sel_reg[7] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[7]_i_1_n_0 ),
        .Q(tmp_data_sel[7]),
        .R(\tmp_data_sel[31]_i_1_n_0 ));
  FDRE \tmp_data_sel_reg[8] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[8]_i_1_n_0 ),
        .Q(tmp_data_sel[8]),
        .R(\tmp_data_sel[31]_i_1_n_0 ));
  FDSE \tmp_data_sel_reg[9] 
       (.C(s_axi_ctrl_aclk),
        .CE(\tmp_data_sel[31]_i_2_n_0 ),
        .D(\tmp_data_sel[9]_i_1_n_0 ),
        .Q(tmp_data_sel[9]),
        .S(\tmp_data_sel[31]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h2A)) 
    wr_rd_bit_i_1
       (.I0(wr_rd_bit),
        .I1(Q),
        .I2(s_axi_ctrl_arvalid),
        .O(wr_rd_bit_i_1_n_0));
  FDSE wr_rd_bit_reg
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(wr_rd_bit_i_1_n_0),
        .Q(wr_rd_bit),
        .S(s_axi_ctrl_wready0));
  FDRE \wr_rd_data_reg[0] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[0]),
        .Q(wr_rd_data[0]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[10] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[10]),
        .Q(wr_rd_data[10]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[11] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[11]),
        .Q(wr_rd_data[11]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[12] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[12]),
        .Q(wr_rd_data[12]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[13] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[13]),
        .Q(wr_rd_data[13]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[14] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[14]),
        .Q(wr_rd_data[14]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[15] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[15]),
        .Q(wr_rd_data[15]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[16] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[16]),
        .Q(wr_rd_data[16]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[17] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[17]),
        .Q(wr_rd_data[17]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[18] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[18]),
        .Q(wr_rd_data[18]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[19] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[19]),
        .Q(wr_rd_data[19]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[1] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[1]),
        .Q(wr_rd_data[1]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[20] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[20]),
        .Q(wr_rd_data[20]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[21] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[21]),
        .Q(wr_rd_data[21]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[22] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[22]),
        .Q(wr_rd_data[22]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[23] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[23]),
        .Q(wr_rd_data[23]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[24] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[24]),
        .Q(wr_rd_data[24]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[25] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[25]),
        .Q(wr_rd_data[25]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[26] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[26]),
        .Q(wr_rd_data[26]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[27] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[27]),
        .Q(wr_rd_data[27]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[28] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[28]),
        .Q(wr_rd_data[28]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[29] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[29]),
        .Q(wr_rd_data[29]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[2] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[2]),
        .Q(wr_rd_data[2]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[30] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[30]),
        .Q(wr_rd_data[30]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[31] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[31]),
        .Q(wr_rd_data[31]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[32] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_addr[2]),
        .Q(wr_rd_data[32]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[33] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_addr[3]),
        .Q(wr_rd_data[33]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[34] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_addr[4]),
        .Q(wr_rd_data[34]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[35] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_addr[5]),
        .Q(wr_rd_data[35]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[36] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_addr_reg_n_0_[6] ),
        .Q(wr_rd_data[36]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[37] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_addr_reg_n_0_[7] ),
        .Q(wr_rd_data[37]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[38] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_addr_reg_n_0_[8] ),
        .Q(wr_rd_data[38]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[39] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_addr_reg_n_0_[9] ),
        .Q(wr_rd_data[39]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[3] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[3]),
        .Q(wr_rd_data[3]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[40] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_addr_reg_n_0_[10] ),
        .Q(wr_rd_data[40]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[41] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(\mm_addr_reg_n_0_[11] ),
        .Q(wr_rd_data[41]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[42] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(wr_rd_bit),
        .Q(wr_rd_data[42]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[4] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[4]),
        .Q(wr_rd_data[4]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[5] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[5]),
        .Q(wr_rd_data[5]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[6] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[6]),
        .Q(wr_rd_data[6]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[7] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[7]),
        .Q(wr_rd_data[7]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[8] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[8]),
        .Q(wr_rd_data[8]),
        .R(1'b0));
  FDRE \wr_rd_data_reg[9] 
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(mm_wr_data[9]),
        .Q(wr_rd_data[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hE0)) 
    wr_rd_vld_i_1
       (.I0(\mm_addr_reg_n_0_[11] ),
        .I1(\mm_addr_reg_n_0_[10] ),
        .I2(mm_wr_rd_en),
        .O(wr_rd_vld_i_1_n_0));
  FDRE wr_rd_vld_reg
       (.C(s_axi_ctrl_aclk),
        .CE(1'b1),
        .D(wr_rd_vld_i_1_n_0),
        .Q(wr_rd_vld),
        .R(1'b0));
  (* DEST_SYNC_FF = "4" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* SRC_INPUT_REG = "0" *) 
  (* VERSION = "0" *) 
  (* WIDTH = "8" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1 xpm_array_chan_sel
       (.dest_clk(pre_clk),
        .dest_out(chan_num),
        .src_clk(1'b0),
        .src_in({\test_chan_en_reg_n_0_[7] ,\test_chan_en_reg_n_0_[6] ,\test_chan_en_reg_n_0_[5] ,\test_chan_en_reg_n_0_[4] ,\test_chan_en_reg_n_0_[3] ,\test_chan_en_reg_n_0_[2] ,\test_chan_en_reg_n_0_[1] ,\test_chan_en_reg_n_0_[0] }));
  (* DEST_SYNC_FF = "4" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* SRC_INPUT_REG = "0" *) 
  (* VERSION = "0" *) 
  (* WIDTH = "7" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single xpm_array_rst_post
       (.dest_clk(s_axi_ctrl_aclk),
        .dest_out(rst_post_reg),
        .src_clk(1'b0),
        .src_in({src_in[4:3],src_in}));
  (* DEST_SYNC_FF = "4" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* SRC_INPUT_REG = "0" *) 
  (* VERSION = "0" *) 
  (* WIDTH = "8" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1__2 xpm_array_srx_cfg
       (.dest_clk(pre_clk),
        .dest_out(srx_cfg_user),
        .src_clk(1'b0),
        .src_in({\orx_srx_user_reg_n_0_[7] ,\orx_srx_user_reg_n_0_[6] ,\orx_srx_user_reg_n_0_[5] ,\orx_srx_user_reg_n_0_[4] ,\orx_srx_user_reg_n_0_[3] ,\orx_srx_user_reg_n_0_[2] ,\orx_srx_user_reg_n_0_[1] ,\orx_srx_user_reg_n_0_[0] }));
  (* DEST_SYNC_FF = "4" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* SRC_INPUT_REG = "0" *) 
  (* VERSION = "0" *) 
  (* WIDTH = "4" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized2 xpm_array_test_mode
       (.dest_clk(pre_clk),
        .dest_out(test_valid),
        .src_clk(1'b0),
        .src_in({\test_mode_en_reg_n_0_[3] ,\test_mode_en_reg_n_0_[2] ,\test_mode_en_reg_n_0_[1] ,\test_mode_en_reg_n_0_[0] }));
  (* DEF_VAL = "1'b1" *) 
  (* DEST_SYNC_FF = "8" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* INV_DEF_VAL = "1'b0" *) 
  (* RST_ACTIVE_HIGH = "0" *) 
  (* VERSION = "0" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__1 xpm_async_rst_cfr
       (.dest_arst(src_in[0]),
        .dest_clk(pre_clk),
        .src_arst(\rst_reg_reg_n_0_[0] ));
  (* DEF_VAL = "1'b1" *) 
  (* DEST_SYNC_FF = "8" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* INV_DEF_VAL = "1'b0" *) 
  (* RST_ACTIVE_HIGH = "0" *) 
  (* VERSION = "0" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__2 xpm_async_rst_cpg
       (.dest_arst(src_in[1]),
        .dest_clk(pre_clk),
        .src_arst(cpg_rstn));
  (* DEF_VAL = "1'b1" *) 
  (* DEST_SYNC_FF = "8" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* INV_DEF_VAL = "1'b0" *) 
  (* RST_ACTIVE_HIGH = "0" *) 
  (* VERSION = "0" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__3 xpm_async_rst_dpd
       (.dest_arst(src_in[2]),
        .dest_clk(pre_clk),
        .src_arst(dpd_rstn));
  (* DEST_SYNC_FF = "4" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* SRC_INPUT_REG = "0" *) 
  (* VERSION = "0" *) 
  (* XPM_CDC = "SINGLE" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_s_axi_lite_0_0_xpm_cdc_single xpm_recv_en
       (.dest_clk(pre_clk),
        .dest_out(recv_en),
        .src_clk(1'b0),
        .src_in(orx_recv_en));
  (* DEST_SYNC_FF = "4" *) 
  (* INIT_SYNC_FF = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* SRC_INPUT_REG = "0" *) 
  (* VERSION = "0" *) 
  (* WIDTH = "16" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  (* XPM_MODULE = "TRUE" *) 
  dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized0 xpm_srx_vld
       (.dest_clk(pre_clk),
        .dest_out(srx_cfg_vld),
        .src_clk(1'b0),
        .src_in({\orx_srx_vld_reg_n_0_[15] ,\orx_srx_vld_reg_n_0_[14] ,\orx_srx_vld_reg_n_0_[13] ,\orx_srx_vld_reg_n_0_[12] ,\orx_srx_vld_reg_n_0_[11] ,\orx_srx_vld_reg_n_0_[10] ,\orx_srx_vld_reg_n_0_[9] ,\orx_srx_vld_reg_n_0_[8] ,\orx_srx_vld_reg_n_0_[7] ,\orx_srx_vld_reg_n_0_[6] ,\orx_srx_vld_reg_n_0_[5] ,\orx_srx_vld_reg_n_0_[4] ,\orx_srx_vld_reg_n_0_[3] ,\orx_srx_vld_reg_n_0_[2] ,\orx_srx_vld_reg_n_0_[1] ,\orx_srx_vld_reg_n_0_[0] }));
endmodule

(* DEST_SYNC_FF = "4" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_array_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* WIDTH = "7" *) (* XPM_MODULE = "TRUE" *) (* xpm_cdc = "ARRAY_SINGLE" *) 
module dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input [6:0]src_in;
  input dest_clk;
  output [6:0]dest_out;

  wire [6:0]async_path_bit;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [6:0]\syncstages_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [6:0]\syncstages_ff[1] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [6:0]\syncstages_ff[2] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [6:0]\syncstages_ff[3] ;

  assign async_path_bit = src_in[6:0];
  assign dest_out[6:0] = \syncstages_ff[3] ;
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[0]),
        .Q(\syncstages_ff[0] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[1]),
        .Q(\syncstages_ff[0] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[2]),
        .Q(\syncstages_ff[0] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[3]),
        .Q(\syncstages_ff[0] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[4]),
        .Q(\syncstages_ff[0] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[5]),
        .Q(\syncstages_ff[0] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[6]),
        .Q(\syncstages_ff[0] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [0]),
        .Q(\syncstages_ff[1] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [1]),
        .Q(\syncstages_ff[1] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [2]),
        .Q(\syncstages_ff[1] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [3]),
        .Q(\syncstages_ff[1] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [4]),
        .Q(\syncstages_ff[1] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [5]),
        .Q(\syncstages_ff[1] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [6]),
        .Q(\syncstages_ff[1] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [0]),
        .Q(\syncstages_ff[2] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [1]),
        .Q(\syncstages_ff[2] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [2]),
        .Q(\syncstages_ff[2] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [3]),
        .Q(\syncstages_ff[2] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [4]),
        .Q(\syncstages_ff[2] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [5]),
        .Q(\syncstages_ff[2] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [6]),
        .Q(\syncstages_ff[2] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [0]),
        .Q(\syncstages_ff[3] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [1]),
        .Q(\syncstages_ff[3] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [2]),
        .Q(\syncstages_ff[3] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [3]),
        .Q(\syncstages_ff[3] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [4]),
        .Q(\syncstages_ff[3] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [5]),
        .Q(\syncstages_ff[3] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [6]),
        .Q(\syncstages_ff[3] [6]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "4" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_array_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* WIDTH = "16" *) (* XPM_MODULE = "TRUE" *) (* xpm_cdc = "ARRAY_SINGLE" *) 
module dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized0
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input [15:0]src_in;
  input dest_clk;
  output [15:0]dest_out;

  wire [15:0]async_path_bit;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [15:0]\syncstages_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [15:0]\syncstages_ff[1] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [15:0]\syncstages_ff[2] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [15:0]\syncstages_ff[3] ;

  assign async_path_bit = src_in[15:0];
  assign dest_out[15:0] = \syncstages_ff[3] ;
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[0]),
        .Q(\syncstages_ff[0] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][10] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[10]),
        .Q(\syncstages_ff[0] [10]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][11] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[11]),
        .Q(\syncstages_ff[0] [11]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][12] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[12]),
        .Q(\syncstages_ff[0] [12]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][13] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[13]),
        .Q(\syncstages_ff[0] [13]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][14] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[14]),
        .Q(\syncstages_ff[0] [14]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][15] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[15]),
        .Q(\syncstages_ff[0] [15]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[1]),
        .Q(\syncstages_ff[0] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[2]),
        .Q(\syncstages_ff[0] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[3]),
        .Q(\syncstages_ff[0] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[4]),
        .Q(\syncstages_ff[0] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[5]),
        .Q(\syncstages_ff[0] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[6]),
        .Q(\syncstages_ff[0] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[7]),
        .Q(\syncstages_ff[0] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[8]),
        .Q(\syncstages_ff[0] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[9]),
        .Q(\syncstages_ff[0] [9]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [0]),
        .Q(\syncstages_ff[1] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][10] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [10]),
        .Q(\syncstages_ff[1] [10]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][11] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [11]),
        .Q(\syncstages_ff[1] [11]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][12] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [12]),
        .Q(\syncstages_ff[1] [12]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][13] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [13]),
        .Q(\syncstages_ff[1] [13]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][14] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [14]),
        .Q(\syncstages_ff[1] [14]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][15] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [15]),
        .Q(\syncstages_ff[1] [15]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [1]),
        .Q(\syncstages_ff[1] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [2]),
        .Q(\syncstages_ff[1] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [3]),
        .Q(\syncstages_ff[1] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [4]),
        .Q(\syncstages_ff[1] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [5]),
        .Q(\syncstages_ff[1] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [6]),
        .Q(\syncstages_ff[1] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [7]),
        .Q(\syncstages_ff[1] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [8]),
        .Q(\syncstages_ff[1] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [9]),
        .Q(\syncstages_ff[1] [9]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [0]),
        .Q(\syncstages_ff[2] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][10] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [10]),
        .Q(\syncstages_ff[2] [10]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][11] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [11]),
        .Q(\syncstages_ff[2] [11]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][12] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [12]),
        .Q(\syncstages_ff[2] [12]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][13] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [13]),
        .Q(\syncstages_ff[2] [13]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][14] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [14]),
        .Q(\syncstages_ff[2] [14]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][15] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [15]),
        .Q(\syncstages_ff[2] [15]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [1]),
        .Q(\syncstages_ff[2] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [2]),
        .Q(\syncstages_ff[2] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [3]),
        .Q(\syncstages_ff[2] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [4]),
        .Q(\syncstages_ff[2] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [5]),
        .Q(\syncstages_ff[2] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [6]),
        .Q(\syncstages_ff[2] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [7]),
        .Q(\syncstages_ff[2] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [8]),
        .Q(\syncstages_ff[2] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [9]),
        .Q(\syncstages_ff[2] [9]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [0]),
        .Q(\syncstages_ff[3] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][10] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [10]),
        .Q(\syncstages_ff[3] [10]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][11] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [11]),
        .Q(\syncstages_ff[3] [11]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][12] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [12]),
        .Q(\syncstages_ff[3] [12]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][13] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [13]),
        .Q(\syncstages_ff[3] [13]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][14] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [14]),
        .Q(\syncstages_ff[3] [14]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][15] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [15]),
        .Q(\syncstages_ff[3] [15]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [1]),
        .Q(\syncstages_ff[3] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [2]),
        .Q(\syncstages_ff[3] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [3]),
        .Q(\syncstages_ff[3] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [4]),
        .Q(\syncstages_ff[3] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [5]),
        .Q(\syncstages_ff[3] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [6]),
        .Q(\syncstages_ff[3] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [7]),
        .Q(\syncstages_ff[3] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [8]),
        .Q(\syncstages_ff[3] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [9]),
        .Q(\syncstages_ff[3] [9]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "4" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_array_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* WIDTH = "8" *) (* XPM_MODULE = "TRUE" *) (* xpm_cdc = "ARRAY_SINGLE" *) 
module dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input [7:0]src_in;
  input dest_clk;
  output [7:0]dest_out;

  wire [7:0]async_path_bit;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [7:0]\syncstages_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [7:0]\syncstages_ff[1] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [7:0]\syncstages_ff[2] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [7:0]\syncstages_ff[3] ;

  assign async_path_bit = src_in[7:0];
  assign dest_out[7:0] = \syncstages_ff[3] ;
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[0]),
        .Q(\syncstages_ff[0] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[1]),
        .Q(\syncstages_ff[0] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[2]),
        .Q(\syncstages_ff[0] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[3]),
        .Q(\syncstages_ff[0] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[4]),
        .Q(\syncstages_ff[0] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[5]),
        .Q(\syncstages_ff[0] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[6]),
        .Q(\syncstages_ff[0] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[7]),
        .Q(\syncstages_ff[0] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [0]),
        .Q(\syncstages_ff[1] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [1]),
        .Q(\syncstages_ff[1] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [2]),
        .Q(\syncstages_ff[1] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [3]),
        .Q(\syncstages_ff[1] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [4]),
        .Q(\syncstages_ff[1] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [5]),
        .Q(\syncstages_ff[1] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [6]),
        .Q(\syncstages_ff[1] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [7]),
        .Q(\syncstages_ff[1] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [0]),
        .Q(\syncstages_ff[2] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [1]),
        .Q(\syncstages_ff[2] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [2]),
        .Q(\syncstages_ff[2] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [3]),
        .Q(\syncstages_ff[2] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [4]),
        .Q(\syncstages_ff[2] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [5]),
        .Q(\syncstages_ff[2] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [6]),
        .Q(\syncstages_ff[2] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [7]),
        .Q(\syncstages_ff[2] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [0]),
        .Q(\syncstages_ff[3] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [1]),
        .Q(\syncstages_ff[3] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [2]),
        .Q(\syncstages_ff[3] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [3]),
        .Q(\syncstages_ff[3] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [4]),
        .Q(\syncstages_ff[3] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [5]),
        .Q(\syncstages_ff[3] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [6]),
        .Q(\syncstages_ff[3] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [7]),
        .Q(\syncstages_ff[3] [7]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "4" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_array_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* WIDTH = "8" *) (* XPM_MODULE = "TRUE" *) (* xpm_cdc = "ARRAY_SINGLE" *) 
module dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized1__2
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input [7:0]src_in;
  input dest_clk;
  output [7:0]dest_out;

  wire [7:0]async_path_bit;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [7:0]\syncstages_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [7:0]\syncstages_ff[1] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [7:0]\syncstages_ff[2] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [7:0]\syncstages_ff[3] ;

  assign async_path_bit = src_in[7:0];
  assign dest_out[7:0] = \syncstages_ff[3] ;
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[0]),
        .Q(\syncstages_ff[0] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[1]),
        .Q(\syncstages_ff[0] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[2]),
        .Q(\syncstages_ff[0] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[3]),
        .Q(\syncstages_ff[0] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[4]),
        .Q(\syncstages_ff[0] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[5]),
        .Q(\syncstages_ff[0] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[6]),
        .Q(\syncstages_ff[0] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[7]),
        .Q(\syncstages_ff[0] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [0]),
        .Q(\syncstages_ff[1] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [1]),
        .Q(\syncstages_ff[1] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [2]),
        .Q(\syncstages_ff[1] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [3]),
        .Q(\syncstages_ff[1] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [4]),
        .Q(\syncstages_ff[1] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [5]),
        .Q(\syncstages_ff[1] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [6]),
        .Q(\syncstages_ff[1] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [7]),
        .Q(\syncstages_ff[1] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [0]),
        .Q(\syncstages_ff[2] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [1]),
        .Q(\syncstages_ff[2] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [2]),
        .Q(\syncstages_ff[2] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [3]),
        .Q(\syncstages_ff[2] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [4]),
        .Q(\syncstages_ff[2] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [5]),
        .Q(\syncstages_ff[2] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [6]),
        .Q(\syncstages_ff[2] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [7]),
        .Q(\syncstages_ff[2] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [0]),
        .Q(\syncstages_ff[3] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [1]),
        .Q(\syncstages_ff[3] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [2]),
        .Q(\syncstages_ff[3] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [3]),
        .Q(\syncstages_ff[3] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [4]),
        .Q(\syncstages_ff[3] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [5]),
        .Q(\syncstages_ff[3] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [6]),
        .Q(\syncstages_ff[3] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [7]),
        .Q(\syncstages_ff[3] [7]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "4" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_array_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* WIDTH = "4" *) (* XPM_MODULE = "TRUE" *) (* xpm_cdc = "ARRAY_SINGLE" *) 
module dpd_jesd_s_axi_lite_0_0_xpm_cdc_array_single__parameterized2
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input [3:0]src_in;
  input dest_clk;
  output [3:0]dest_out;

  wire [3:0]async_path_bit;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [3:0]\syncstages_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [3:0]\syncstages_ff[1] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [3:0]\syncstages_ff[2] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ARRAY_SINGLE" *) wire [3:0]\syncstages_ff[3] ;

  assign async_path_bit = src_in[3:0];
  assign dest_out[3:0] = \syncstages_ff[3] ;
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[0]),
        .Q(\syncstages_ff[0] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[1]),
        .Q(\syncstages_ff[0] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[2]),
        .Q(\syncstages_ff[0] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[0][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path_bit[3]),
        .Q(\syncstages_ff[0] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [0]),
        .Q(\syncstages_ff[1] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [1]),
        .Q(\syncstages_ff[1] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [2]),
        .Q(\syncstages_ff[1] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[1][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[0] [3]),
        .Q(\syncstages_ff[1] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [0]),
        .Q(\syncstages_ff[2] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [1]),
        .Q(\syncstages_ff[2] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [2]),
        .Q(\syncstages_ff[2] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[2][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[1] [3]),
        .Q(\syncstages_ff[2] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [0]),
        .Q(\syncstages_ff[3] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [1]),
        .Q(\syncstages_ff[3] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [2]),
        .Q(\syncstages_ff[3] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ARRAY_SINGLE" *) 
  FDRE \syncstages_ff_reg[3][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\syncstages_ff[2] [3]),
        .Q(\syncstages_ff[3] [3]),
        .R(1'b0));
endmodule

(* DEF_VAL = "1'b1" *) (* DEST_SYNC_FF = "8" *) (* INIT_SYNC_FF = "0" *) 
(* INV_DEF_VAL = "1'b0" *) (* ORIG_REF_NAME = "xpm_cdc_async_rst" *) (* RST_ACTIVE_HIGH = "0" *) 
(* VERSION = "0" *) (* XPM_MODULE = "TRUE" *) (* xpm_cdc = "ASYNC_RST" *) 
module dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst
   (src_arst,
    dest_clk,
    dest_arst);
  input src_arst;
  input dest_clk;
  output dest_arst;

  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ASYNC_RST" *) wire [7:0]arststages_ff;
  wire dest_clk;
  wire reset_pol;
  wire src_arst;

  assign dest_arst = arststages_ff[7];
  LUT1 #(
    .INIT(2'h1)) 
    \arststages_ff[7]_i_1 
       (.I0(src_arst),
        .O(reset_pol));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(1'b1),
        .Q(arststages_ff[0]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[0]),
        .Q(arststages_ff[1]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[1]),
        .Q(arststages_ff[2]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[2]),
        .Q(arststages_ff[3]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[3]),
        .Q(arststages_ff[4]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[5] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[4]),
        .Q(arststages_ff[5]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[6] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[5]),
        .Q(arststages_ff[6]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[7] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[6]),
        .Q(arststages_ff[7]));
endmodule

(* DEF_VAL = "1'b1" *) (* DEST_SYNC_FF = "8" *) (* INIT_SYNC_FF = "0" *) 
(* INV_DEF_VAL = "1'b0" *) (* ORIG_REF_NAME = "xpm_cdc_async_rst" *) (* RST_ACTIVE_HIGH = "0" *) 
(* VERSION = "0" *) (* XPM_MODULE = "TRUE" *) (* xpm_cdc = "ASYNC_RST" *) 
module dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__1
   (src_arst,
    dest_clk,
    dest_arst);
  input src_arst;
  input dest_clk;
  output dest_arst;

  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ASYNC_RST" *) wire [7:0]arststages_ff;
  wire dest_clk;
  wire reset_pol;
  wire src_arst;

  assign dest_arst = arststages_ff[7];
  LUT1 #(
    .INIT(2'h1)) 
    \arststages_ff[7]_i_1 
       (.I0(src_arst),
        .O(reset_pol));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(1'b1),
        .Q(arststages_ff[0]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[0]),
        .Q(arststages_ff[1]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[1]),
        .Q(arststages_ff[2]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[2]),
        .Q(arststages_ff[3]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[3]),
        .Q(arststages_ff[4]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[5] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[4]),
        .Q(arststages_ff[5]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[6] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[5]),
        .Q(arststages_ff[6]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[7] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[6]),
        .Q(arststages_ff[7]));
endmodule

(* DEF_VAL = "1'b1" *) (* DEST_SYNC_FF = "8" *) (* INIT_SYNC_FF = "0" *) 
(* INV_DEF_VAL = "1'b0" *) (* ORIG_REF_NAME = "xpm_cdc_async_rst" *) (* RST_ACTIVE_HIGH = "0" *) 
(* VERSION = "0" *) (* XPM_MODULE = "TRUE" *) (* xpm_cdc = "ASYNC_RST" *) 
module dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__2
   (src_arst,
    dest_clk,
    dest_arst);
  input src_arst;
  input dest_clk;
  output dest_arst;

  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ASYNC_RST" *) wire [7:0]arststages_ff;
  wire dest_clk;
  wire reset_pol;
  wire src_arst;

  assign dest_arst = arststages_ff[7];
  LUT1 #(
    .INIT(2'h1)) 
    \arststages_ff[7]_i_1 
       (.I0(src_arst),
        .O(reset_pol));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(1'b1),
        .Q(arststages_ff[0]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[0]),
        .Q(arststages_ff[1]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[1]),
        .Q(arststages_ff[2]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[2]),
        .Q(arststages_ff[3]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[3]),
        .Q(arststages_ff[4]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[5] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[4]),
        .Q(arststages_ff[5]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[6] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[5]),
        .Q(arststages_ff[6]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[7] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[6]),
        .Q(arststages_ff[7]));
endmodule

(* DEF_VAL = "1'b1" *) (* DEST_SYNC_FF = "8" *) (* INIT_SYNC_FF = "0" *) 
(* INV_DEF_VAL = "1'b0" *) (* ORIG_REF_NAME = "xpm_cdc_async_rst" *) (* RST_ACTIVE_HIGH = "0" *) 
(* VERSION = "0" *) (* XPM_MODULE = "TRUE" *) (* xpm_cdc = "ASYNC_RST" *) 
module dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__3
   (src_arst,
    dest_clk,
    dest_arst);
  input src_arst;
  input dest_clk;
  output dest_arst;

  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ASYNC_RST" *) wire [7:0]arststages_ff;
  wire dest_clk;
  wire reset_pol;
  wire src_arst;

  assign dest_arst = arststages_ff[7];
  LUT1 #(
    .INIT(2'h1)) 
    \arststages_ff[7]_i_1 
       (.I0(src_arst),
        .O(reset_pol));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(1'b1),
        .Q(arststages_ff[0]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[0]),
        .Q(arststages_ff[1]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[1]),
        .Q(arststages_ff[2]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[2]),
        .Q(arststages_ff[3]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[3]),
        .Q(arststages_ff[4]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[5] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[4]),
        .Q(arststages_ff[5]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[6] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[5]),
        .Q(arststages_ff[6]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[7] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[6]),
        .Q(arststages_ff[7]));
endmodule

(* DEF_VAL = "1'b1" *) (* DEST_SYNC_FF = "8" *) (* INIT_SYNC_FF = "0" *) 
(* INV_DEF_VAL = "1'b0" *) (* ORIG_REF_NAME = "xpm_cdc_async_rst" *) (* RST_ACTIVE_HIGH = "0" *) 
(* VERSION = "0" *) (* XPM_MODULE = "TRUE" *) (* xpm_cdc = "ASYNC_RST" *) 
module dpd_jesd_s_axi_lite_0_0_xpm_cdc_async_rst__4
   (src_arst,
    dest_clk,
    dest_arst);
  input src_arst;
  input dest_clk;
  output dest_arst;

  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ASYNC_RST" *) wire [7:0]arststages_ff;
  wire dest_clk;
  wire reset_pol;
  wire src_arst;

  assign dest_arst = arststages_ff[7];
  LUT1 #(
    .INIT(2'h1)) 
    \arststages_ff[7]_i_1 
       (.I0(src_arst),
        .O(reset_pol));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(1'b1),
        .Q(arststages_ff[0]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[0]),
        .Q(arststages_ff[1]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[1]),
        .Q(arststages_ff[2]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[2]),
        .Q(arststages_ff[3]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[3]),
        .Q(arststages_ff[4]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[5] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[4]),
        .Q(arststages_ff[5]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[6] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[5]),
        .Q(arststages_ff[6]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDCE #(
    .INIT(1'b1)) 
    \arststages_ff_reg[7] 
       (.C(dest_clk),
        .CE(1'b1),
        .CLR(reset_pol),
        .D(arststages_ff[6]),
        .Q(arststages_ff[7]));
endmodule

(* DEST_SYNC_FF = "4" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* xpm_cdc = "SINGLE" *) 
module dpd_jesd_s_axi_lite_0_0_xpm_cdc_single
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
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SINGLE" *) wire [3:0]syncstages_ff;

  assign dest_out = syncstages_ff[3];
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
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[1]),
        .Q(syncstages_ff[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[2]),
        .Q(syncstages_ff[3]),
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
