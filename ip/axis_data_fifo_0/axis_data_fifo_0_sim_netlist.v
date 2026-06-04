// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Wed Jun  2 11:04:24 2021
// Host        : DESKTOP-U89VGSI running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               D:/version_0526/one_prach_dma/ordu_top.srcs/sources_1/ip/axis_data_fifo_0/axis_data_fifo_0_sim_netlist.v
// Design      : axis_data_fifo_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xczu7cg-fbvb900-2-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "axis_data_fifo_0,axis_data_fifo_v2_0_2_top,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "axis_data_fifo_v2_0_2_top,Vivado 2019.2" *) 
(* NotValidForBitStream *)
module axis_data_fifo_0
   (s_axis_aresetn,
    s_axis_aclk,
    s_axis_tvalid,
    s_axis_tready,
    s_axis_tdata,
    s_axis_tlast,
    m_axis_tvalid,
    m_axis_tready,
    m_axis_tdata,
    m_axis_tlast,
    axis_rd_data_count,
    prog_empty);
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 S_RSTIF RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_RSTIF, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s_axis_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 S_CLKIF CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_CLKIF, ASSOCIATED_BUSIF S_AXIS, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input s_axis_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS TVALID" *) input s_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS TREADY" *) output s_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS TDATA" *) input [127:0]s_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS TLAST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXIS, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.000, LAYERED_METADATA undef, INSERT_VIP 0" *) input s_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS TVALID" *) output m_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS TREADY" *) input m_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS TDATA" *) output [127:0]m_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS TLAST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M_AXIS, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.000, LAYERED_METADATA undef, INSERT_VIP 0" *) output m_axis_tlast;
  output [31:0]axis_rd_data_count;
  output prog_empty;

  wire [31:0]axis_rd_data_count;
  wire [127:0]m_axis_tdata;
  wire m_axis_tlast;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire prog_empty;
  wire s_axis_aclk;
  wire s_axis_aresetn;
  wire [127:0]s_axis_tdata;
  wire s_axis_tlast;
  wire s_axis_tready;
  wire s_axis_tvalid;
  wire NLW_inst_almost_empty_UNCONNECTED;
  wire NLW_inst_almost_full_UNCONNECTED;
  wire NLW_inst_dbiterr_UNCONNECTED;
  wire NLW_inst_prog_full_UNCONNECTED;
  wire NLW_inst_sbiterr_UNCONNECTED;
  wire [31:0]NLW_inst_axis_wr_data_count_UNCONNECTED;
  wire [0:0]NLW_inst_m_axis_tdest_UNCONNECTED;
  wire [0:0]NLW_inst_m_axis_tid_UNCONNECTED;
  wire [15:0]NLW_inst_m_axis_tkeep_UNCONNECTED;
  wire [15:0]NLW_inst_m_axis_tstrb_UNCONNECTED;
  wire [0:0]NLW_inst_m_axis_tuser_UNCONNECTED;

  (* C_ACLKEN_CONV_MODE = "0" *) 
  (* C_AXIS_SIGNAL_SET = "32'b00000000000000000000000000010011" *) 
  (* C_AXIS_TDATA_WIDTH = "128" *) 
  (* C_AXIS_TDEST_WIDTH = "1" *) 
  (* C_AXIS_TID_WIDTH = "1" *) 
  (* C_AXIS_TUSER_WIDTH = "1" *) 
  (* C_ECC_MODE = "0" *) 
  (* C_FAMILY = "zynquplus" *) 
  (* C_FIFO_DEPTH = "16384" *) 
  (* C_FIFO_MEMORY_TYPE = "ultra" *) 
  (* C_FIFO_MODE = "2" *) 
  (* C_IS_ACLK_ASYNC = "0" *) 
  (* C_PROG_EMPTY_THRESH = "5" *) 
  (* C_PROG_FULL_THRESH = "11" *) 
  (* C_SYNCHRONIZER_STAGE = "3" *) 
  (* C_USE_ADV_FEATURES = "826617912" *) 
  (* G_INDX_SS_TDATA = "1" *) 
  (* G_INDX_SS_TDEST = "6" *) 
  (* G_INDX_SS_TID = "5" *) 
  (* G_INDX_SS_TKEEP = "3" *) 
  (* G_INDX_SS_TLAST = "4" *) 
  (* G_INDX_SS_TREADY = "0" *) 
  (* G_INDX_SS_TSTRB = "2" *) 
  (* G_INDX_SS_TUSER = "7" *) 
  (* G_MASK_SS_TDATA = "2" *) 
  (* G_MASK_SS_TDEST = "64" *) 
  (* G_MASK_SS_TID = "32" *) 
  (* G_MASK_SS_TKEEP = "8" *) 
  (* G_MASK_SS_TLAST = "16" *) 
  (* G_MASK_SS_TREADY = "1" *) 
  (* G_MASK_SS_TSTRB = "4" *) 
  (* G_MASK_SS_TUSER = "128" *) 
  (* G_TASK_SEVERITY_ERR = "2" *) 
  (* G_TASK_SEVERITY_INFO = "0" *) 
  (* G_TASK_SEVERITY_WARNING = "1" *) 
  (* LP_CDC_SYNC_STAGES = "3" *) 
  (* LP_CLOCKING_MODE = "common_clock" *) 
  (* LP_ECC_MODE = "no_ecc" *) 
  (* LP_FIFO_DEPTH = "16384" *) 
  (* LP_FIFO_MEMORY_TYPE = "ultra" *) 
  (* LP_M_ACLKEN_CAN_TOGGLE = "0" *) 
  (* LP_PACKET_FIFO = "true" *) 
  (* LP_PROG_EMPTY_THRESH = "5" *) 
  (* LP_PROG_FULL_THRESH = "11" *) 
  (* LP_RD_DATA_COUNT_WIDTH = "15" *) 
  (* LP_RELATED_CLOCKS = "0" *) 
  (* LP_S_ACLKEN_CAN_TOGGLE = "0" *) 
  (* LP_TDATA_WIDTH = "128" *) 
  (* LP_TDEST_WIDTH = "1" *) 
  (* LP_TID_WIDTH = "1" *) 
  (* LP_TUSER_WIDTH = "1" *) 
  (* LP_USE_ADV_FEATURES = "826617912" *) 
  (* LP_WR_DATA_COUNT_WIDTH = "15" *) 
  axis_data_fifo_0_axis_data_fifo_v2_0_2_top inst
       (.almost_empty(NLW_inst_almost_empty_UNCONNECTED),
        .almost_full(NLW_inst_almost_full_UNCONNECTED),
        .axis_rd_data_count(axis_rd_data_count),
        .axis_wr_data_count(NLW_inst_axis_wr_data_count_UNCONNECTED[31:0]),
        .dbiterr(NLW_inst_dbiterr_UNCONNECTED),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .m_axis_aclk(1'b0),
        .m_axis_aclken(1'b1),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tdest(NLW_inst_m_axis_tdest_UNCONNECTED[0]),
        .m_axis_tid(NLW_inst_m_axis_tid_UNCONNECTED[0]),
        .m_axis_tkeep(NLW_inst_m_axis_tkeep_UNCONNECTED[15:0]),
        .m_axis_tlast(m_axis_tlast),
        .m_axis_tready(m_axis_tready),
        .m_axis_tstrb(NLW_inst_m_axis_tstrb_UNCONNECTED[15:0]),
        .m_axis_tuser(NLW_inst_m_axis_tuser_UNCONNECTED[0]),
        .m_axis_tvalid(m_axis_tvalid),
        .prog_empty(prog_empty),
        .prog_full(NLW_inst_prog_full_UNCONNECTED),
        .s_axis_aclk(s_axis_aclk),
        .s_axis_aclken(1'b1),
        .s_axis_aresetn(s_axis_aresetn),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tdest(1'b0),
        .s_axis_tid(1'b0),
        .s_axis_tkeep({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tready(s_axis_tready),
        .s_axis_tstrb({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .s_axis_tuser(1'b0),
        .s_axis_tvalid(s_axis_tvalid),
        .sbiterr(NLW_inst_sbiterr_UNCONNECTED));
endmodule

(* C_ACLKEN_CONV_MODE = "0" *) (* C_AXIS_SIGNAL_SET = "32'b00000000000000000000000000010011" *) (* C_AXIS_TDATA_WIDTH = "128" *) 
(* C_AXIS_TDEST_WIDTH = "1" *) (* C_AXIS_TID_WIDTH = "1" *) (* C_AXIS_TUSER_WIDTH = "1" *) 
(* C_ECC_MODE = "0" *) (* C_FAMILY = "zynquplus" *) (* C_FIFO_DEPTH = "16384" *) 
(* C_FIFO_MEMORY_TYPE = "ultra" *) (* C_FIFO_MODE = "2" *) (* C_IS_ACLK_ASYNC = "0" *) 
(* C_PROG_EMPTY_THRESH = "5" *) (* C_PROG_FULL_THRESH = "11" *) (* C_SYNCHRONIZER_STAGE = "3" *) 
(* C_USE_ADV_FEATURES = "826617912" *) (* G_INDX_SS_TDATA = "1" *) (* G_INDX_SS_TDEST = "6" *) 
(* G_INDX_SS_TID = "5" *) (* G_INDX_SS_TKEEP = "3" *) (* G_INDX_SS_TLAST = "4" *) 
(* G_INDX_SS_TREADY = "0" *) (* G_INDX_SS_TSTRB = "2" *) (* G_INDX_SS_TUSER = "7" *) 
(* G_MASK_SS_TDATA = "2" *) (* G_MASK_SS_TDEST = "64" *) (* G_MASK_SS_TID = "32" *) 
(* G_MASK_SS_TKEEP = "8" *) (* G_MASK_SS_TLAST = "16" *) (* G_MASK_SS_TREADY = "1" *) 
(* G_MASK_SS_TSTRB = "4" *) (* G_MASK_SS_TUSER = "128" *) (* G_TASK_SEVERITY_ERR = "2" *) 
(* G_TASK_SEVERITY_INFO = "0" *) (* G_TASK_SEVERITY_WARNING = "1" *) (* LP_CDC_SYNC_STAGES = "3" *) 
(* LP_CLOCKING_MODE = "common_clock" *) (* LP_ECC_MODE = "no_ecc" *) (* LP_FIFO_DEPTH = "16384" *) 
(* LP_FIFO_MEMORY_TYPE = "ultra" *) (* LP_M_ACLKEN_CAN_TOGGLE = "0" *) (* LP_PACKET_FIFO = "true" *) 
(* LP_PROG_EMPTY_THRESH = "5" *) (* LP_PROG_FULL_THRESH = "11" *) (* LP_RD_DATA_COUNT_WIDTH = "15" *) 
(* LP_RELATED_CLOCKS = "0" *) (* LP_S_ACLKEN_CAN_TOGGLE = "0" *) (* LP_TDATA_WIDTH = "128" *) 
(* LP_TDEST_WIDTH = "1" *) (* LP_TID_WIDTH = "1" *) (* LP_TUSER_WIDTH = "1" *) 
(* LP_USE_ADV_FEATURES = "826617912" *) (* LP_WR_DATA_COUNT_WIDTH = "15" *) (* ORIG_REF_NAME = "axis_data_fifo_v2_0_2_top" *) 
module axis_data_fifo_0_axis_data_fifo_v2_0_2_top
   (s_axis_aclk,
    s_axis_aresetn,
    s_axis_aclken,
    s_axis_tvalid,
    s_axis_tready,
    s_axis_tdata,
    s_axis_tstrb,
    s_axis_tkeep,
    s_axis_tlast,
    s_axis_tid,
    s_axis_tdest,
    s_axis_tuser,
    almost_full,
    prog_full,
    axis_wr_data_count,
    injectsbiterr,
    injectdbiterr,
    m_axis_aclk,
    m_axis_aclken,
    m_axis_tvalid,
    m_axis_tready,
    m_axis_tdata,
    m_axis_tstrb,
    m_axis_tkeep,
    m_axis_tlast,
    m_axis_tid,
    m_axis_tdest,
    m_axis_tuser,
    almost_empty,
    prog_empty,
    axis_rd_data_count,
    sbiterr,
    dbiterr);
  input s_axis_aclk;
  input s_axis_aresetn;
  input s_axis_aclken;
  input s_axis_tvalid;
  output s_axis_tready;
  input [127:0]s_axis_tdata;
  input [15:0]s_axis_tstrb;
  input [15:0]s_axis_tkeep;
  input s_axis_tlast;
  input [0:0]s_axis_tid;
  input [0:0]s_axis_tdest;
  input [0:0]s_axis_tuser;
  output almost_full;
  output prog_full;
  output [31:0]axis_wr_data_count;
  input injectsbiterr;
  input injectdbiterr;
  input m_axis_aclk;
  input m_axis_aclken;
  output m_axis_tvalid;
  input m_axis_tready;
  output [127:0]m_axis_tdata;
  output [15:0]m_axis_tstrb;
  output [15:0]m_axis_tkeep;
  output m_axis_tlast;
  output [0:0]m_axis_tid;
  output [0:0]m_axis_tdest;
  output [0:0]m_axis_tuser;
  output almost_empty;
  output prog_empty;
  output [31:0]axis_rd_data_count;
  output sbiterr;
  output dbiterr;

  wire \<const0> ;
  wire \<const1> ;
  wire almost_empty;
  wire almost_full;
  wire [14:0]\^axis_rd_data_count ;
  wire [14:0]\^axis_wr_data_count ;
  wire dbiterr;
  wire injectdbiterr;
  wire injectsbiterr;
  wire [127:0]m_axis_tdata;
  wire m_axis_tlast;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire prog_empty;
  wire prog_full;
  wire s_axis_aclk;
  wire s_axis_aresetn;
  wire [127:0]s_axis_tdata;
  wire s_axis_tlast;
  wire s_axis_tready;
  wire s_axis_tvalid;
  wire sbiterr;
  wire [0:0]\NLW_gen_fifo.xpm_fifo_axis_inst_m_axis_tdest_UNCONNECTED ;
  wire [0:0]\NLW_gen_fifo.xpm_fifo_axis_inst_m_axis_tid_UNCONNECTED ;
  wire [15:0]\NLW_gen_fifo.xpm_fifo_axis_inst_m_axis_tkeep_UNCONNECTED ;
  wire [15:0]\NLW_gen_fifo.xpm_fifo_axis_inst_m_axis_tstrb_UNCONNECTED ;
  wire [0:0]\NLW_gen_fifo.xpm_fifo_axis_inst_m_axis_tuser_UNCONNECTED ;

  assign axis_rd_data_count[31] = \<const0> ;
  assign axis_rd_data_count[30] = \<const0> ;
  assign axis_rd_data_count[29] = \<const0> ;
  assign axis_rd_data_count[28] = \<const0> ;
  assign axis_rd_data_count[27] = \<const0> ;
  assign axis_rd_data_count[26] = \<const0> ;
  assign axis_rd_data_count[25] = \<const0> ;
  assign axis_rd_data_count[24] = \<const0> ;
  assign axis_rd_data_count[23] = \<const0> ;
  assign axis_rd_data_count[22] = \<const0> ;
  assign axis_rd_data_count[21] = \<const0> ;
  assign axis_rd_data_count[20] = \<const0> ;
  assign axis_rd_data_count[19] = \<const0> ;
  assign axis_rd_data_count[18] = \<const0> ;
  assign axis_rd_data_count[17] = \<const0> ;
  assign axis_rd_data_count[16] = \<const0> ;
  assign axis_rd_data_count[15] = \<const0> ;
  assign axis_rd_data_count[14:0] = \^axis_rd_data_count [14:0];
  assign axis_wr_data_count[31] = \<const0> ;
  assign axis_wr_data_count[30] = \<const0> ;
  assign axis_wr_data_count[29] = \<const0> ;
  assign axis_wr_data_count[28] = \<const0> ;
  assign axis_wr_data_count[27] = \<const0> ;
  assign axis_wr_data_count[26] = \<const0> ;
  assign axis_wr_data_count[25] = \<const0> ;
  assign axis_wr_data_count[24] = \<const0> ;
  assign axis_wr_data_count[23] = \<const0> ;
  assign axis_wr_data_count[22] = \<const0> ;
  assign axis_wr_data_count[21] = \<const0> ;
  assign axis_wr_data_count[20] = \<const0> ;
  assign axis_wr_data_count[19] = \<const0> ;
  assign axis_wr_data_count[18] = \<const0> ;
  assign axis_wr_data_count[17] = \<const0> ;
  assign axis_wr_data_count[16] = \<const0> ;
  assign axis_wr_data_count[15] = \<const0> ;
  assign axis_wr_data_count[14:0] = \^axis_wr_data_count [14:0];
  assign m_axis_tdest[0] = \<const0> ;
  assign m_axis_tid[0] = \<const0> ;
  assign m_axis_tkeep[15] = \<const1> ;
  assign m_axis_tkeep[14] = \<const1> ;
  assign m_axis_tkeep[13] = \<const1> ;
  assign m_axis_tkeep[12] = \<const1> ;
  assign m_axis_tkeep[11] = \<const1> ;
  assign m_axis_tkeep[10] = \<const1> ;
  assign m_axis_tkeep[9] = \<const1> ;
  assign m_axis_tkeep[8] = \<const1> ;
  assign m_axis_tkeep[7] = \<const1> ;
  assign m_axis_tkeep[6] = \<const1> ;
  assign m_axis_tkeep[5] = \<const1> ;
  assign m_axis_tkeep[4] = \<const1> ;
  assign m_axis_tkeep[3] = \<const1> ;
  assign m_axis_tkeep[2] = \<const1> ;
  assign m_axis_tkeep[1] = \<const1> ;
  assign m_axis_tkeep[0] = \<const1> ;
  assign m_axis_tstrb[15] = \<const1> ;
  assign m_axis_tstrb[14] = \<const1> ;
  assign m_axis_tstrb[13] = \<const1> ;
  assign m_axis_tstrb[12] = \<const1> ;
  assign m_axis_tstrb[11] = \<const1> ;
  assign m_axis_tstrb[10] = \<const1> ;
  assign m_axis_tstrb[9] = \<const1> ;
  assign m_axis_tstrb[8] = \<const1> ;
  assign m_axis_tstrb[7] = \<const1> ;
  assign m_axis_tstrb[6] = \<const1> ;
  assign m_axis_tstrb[5] = \<const1> ;
  assign m_axis_tstrb[4] = \<const1> ;
  assign m_axis_tstrb[3] = \<const1> ;
  assign m_axis_tstrb[2] = \<const1> ;
  assign m_axis_tstrb[1] = \<const1> ;
  assign m_axis_tstrb[0] = \<const1> ;
  assign m_axis_tuser[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  (* AXIS_DATA_WIDTH = "164" *) 
  (* AXIS_FINAL_DATA_WIDTH = "164" *) 
  (* CASCADE_HEIGHT = "0" *) 
  (* CDC_SYNC_STAGES = "3" *) 
  (* CLOCKING_MODE = "common_clock" *) 
  (* ECC_MODE = "no_ecc" *) 
  (* EN_ADV_FEATURE_AXIS = "16'b0001111000001000" *) 
  (* EN_ADV_FEATURE_AXIS_INT = "16'b0001111000001000" *) 
  (* EN_ALMOST_EMPTY_INT = "1'b1" *) 
  (* EN_ALMOST_FULL_INT = "1'b1" *) 
  (* EN_DATA_VALID_INT = "1'b1" *) 
  (* FIFO_DEPTH = "16384" *) 
  (* FIFO_MEMORY_TYPE = "ultra" *) 
  (* LOG_DEPTH_AXIS = "14" *) 
  (* PACKET_FIFO = "true" *) 
  (* PKT_SIZE_LT8 = "1'b0" *) 
  (* PROG_EMPTY_THRESH = "5" *) 
  (* PROG_FULL_THRESH = "11" *) 
  (* P_COMMON_CLOCK = "1" *) 
  (* P_ECC_MODE = "0" *) 
  (* P_FIFO_MEMORY_TYPE = "3" *) 
  (* P_PKT_MODE = "1" *) 
  (* RD_DATA_COUNT_WIDTH = "15" *) 
  (* RELATED_CLOCKS = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* TDATA_OFFSET = "128" *) 
  (* TDATA_WIDTH = "128" *) 
  (* TDEST_OFFSET = "162" *) 
  (* TDEST_WIDTH = "1" *) 
  (* TID_OFFSET = "161" *) 
  (* TID_WIDTH = "1" *) 
  (* TKEEP_OFFSET = "160" *) 
  (* TSTRB_OFFSET = "144" *) 
  (* TUSER_MAX_WIDTH = "3933" *) 
  (* TUSER_OFFSET = "163" *) 
  (* TUSER_WIDTH = "1" *) 
  (* USE_ADV_FEATURES = "826617912" *) 
  (* USE_ADV_FEATURES_INT = "826617912" *) 
  (* WR_DATA_COUNT_WIDTH = "15" *) 
  (* XPM_MODULE = "TRUE" *) 
  axis_data_fifo_0_xpm_fifo_axis \gen_fifo.xpm_fifo_axis_inst 
       (.almost_empty_axis(almost_empty),
        .almost_full_axis(almost_full),
        .dbiterr_axis(dbiterr),
        .injectdbiterr_axis(injectdbiterr),
        .injectsbiterr_axis(injectsbiterr),
        .m_aclk(s_axis_aclk),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tdest(\NLW_gen_fifo.xpm_fifo_axis_inst_m_axis_tdest_UNCONNECTED [0]),
        .m_axis_tid(\NLW_gen_fifo.xpm_fifo_axis_inst_m_axis_tid_UNCONNECTED [0]),
        .m_axis_tkeep(\NLW_gen_fifo.xpm_fifo_axis_inst_m_axis_tkeep_UNCONNECTED [15:0]),
        .m_axis_tlast(m_axis_tlast),
        .m_axis_tready(m_axis_tready),
        .m_axis_tstrb(\NLW_gen_fifo.xpm_fifo_axis_inst_m_axis_tstrb_UNCONNECTED [15:0]),
        .m_axis_tuser(\NLW_gen_fifo.xpm_fifo_axis_inst_m_axis_tuser_UNCONNECTED [0]),
        .m_axis_tvalid(m_axis_tvalid),
        .prog_empty_axis(prog_empty),
        .prog_full_axis(prog_full),
        .rd_data_count_axis(\^axis_rd_data_count ),
        .s_aclk(s_axis_aclk),
        .s_aresetn(s_axis_aresetn),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tdest(1'b0),
        .s_axis_tid(1'b0),
        .s_axis_tkeep({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tready(s_axis_tready),
        .s_axis_tstrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axis_tuser(1'b0),
        .s_axis_tvalid(s_axis_tvalid),
        .sbiterr_axis(sbiterr),
        .wr_data_count_axis(\^axis_wr_data_count ));
endmodule

(* DEF_VAL = "1'b0" *) (* DEST_SYNC_FF = "4" *) (* INIT = "0" *) 
(* INIT_SYNC_FF = "1" *) (* ORIG_REF_NAME = "xpm_cdc_sync_rst" *) (* SIM_ASSERT_CHK = "0" *) 
(* VERSION = "0" *) (* XPM_MODULE = "TRUE" *) (* xpm_cdc = "SYNC_RST" *) 
module axis_data_fifo_0_xpm_cdc_sync_rst
   (src_rst,
    dest_clk,
    dest_rst);
  input src_rst;
  input dest_clk;
  output dest_rst;

  wire dest_clk;
  wire src_rst;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SYNC_RST" *) wire [3:0]syncstages_ff;

  assign dest_rst = syncstages_ff[3];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b0)) 
    \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_rst),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b0)) 
    \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b0)) 
    \syncstages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[1]),
        .Q(syncstages_ff[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b0)) 
    \syncstages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[2]),
        .Q(syncstages_ff[3]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "xpm_counter_updn" *) 
module axis_data_fifo_0_xpm_counter_updn__parameterized0
   (Q,
    ram_wr_en_i,
    wr_en,
    \count_value_i_reg[5]_0 ,
    \count_value_i_reg[0]_0 ,
    rst_d1,
    wr_clk);
  output [13:0]Q;
  input ram_wr_en_i;
  input wr_en;
  input \count_value_i_reg[5]_0 ;
  input [0:0]\count_value_i_reg[0]_0 ;
  input rst_d1;
  input wr_clk;

  wire [13:0]Q;
  wire \count_value_i[0]_i_1__1_n_0 ;
  wire \count_value_i[10]_i_1_n_0 ;
  wire \count_value_i[11]_i_1_n_0 ;
  wire \count_value_i[11]_i_2_n_0 ;
  wire \count_value_i[12]_i_1_n_0 ;
  wire \count_value_i[13]_i_1_n_0 ;
  wire \count_value_i[13]_i_2_n_0 ;
  wire \count_value_i[1]_i_1__1_n_0 ;
  wire \count_value_i[2]_i_1__1_n_0 ;
  wire \count_value_i[3]_i_1__1_n_0 ;
  wire \count_value_i[4]_i_1__1_n_0 ;
  wire \count_value_i[5]_i_1_n_0 ;
  wire \count_value_i[6]_i_1_n_0 ;
  wire \count_value_i[6]_i_2_n_0 ;
  wire \count_value_i[7]_i_1_n_0 ;
  wire \count_value_i[8]_i_1_n_0 ;
  wire \count_value_i[9]_i_1_n_0 ;
  wire \count_value_i[9]_i_2_n_0 ;
  wire [0:0]\count_value_i_reg[0]_0 ;
  wire \count_value_i_reg[5]_0 ;
  wire ram_wr_en_i;
  wire rst_d1;
  wire wr_clk;
  wire wr_en;

  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \count_value_i[0]_i_1__1 
       (.I0(Q[0]),
        .O(\count_value_i[0]_i_1__1_n_0 ));
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[10]_i_1 
       (.I0(Q[8]),
        .I1(\count_value_i[11]_i_2_n_0 ),
        .I2(Q[7]),
        .I3(Q[9]),
        .I4(Q[10]),
        .O(\count_value_i[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \count_value_i[11]_i_1 
       (.I0(Q[9]),
        .I1(Q[7]),
        .I2(\count_value_i[11]_i_2_n_0 ),
        .I3(Q[8]),
        .I4(Q[10]),
        .I5(Q[11]),
        .O(\count_value_i[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \count_value_i[11]_i_2 
       (.I0(Q[6]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(\count_value_i[6]_i_2_n_0 ),
        .I4(Q[3]),
        .I5(Q[5]),
        .O(\count_value_i[11]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \count_value_i[12]_i_1 
       (.I0(Q[10]),
        .I1(\count_value_i[13]_i_2_n_0 ),
        .I2(Q[11]),
        .I3(Q[12]),
        .O(\count_value_i[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[13]_i_1 
       (.I0(Q[11]),
        .I1(\count_value_i[13]_i_2_n_0 ),
        .I2(Q[10]),
        .I3(Q[12]),
        .I4(Q[13]),
        .O(\count_value_i[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \count_value_i[13]_i_2 
       (.I0(Q[9]),
        .I1(Q[7]),
        .I2(Q[5]),
        .I3(\count_value_i[9]_i_2_n_0 ),
        .I4(Q[6]),
        .I5(Q[8]),
        .O(\count_value_i[13]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \count_value_i[1]_i_1__1 
       (.I0(Q[0]),
        .I1(Q[1]),
        .O(\count_value_i[1]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \count_value_i[2]_i_1__1 
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(Q[2]),
        .O(\count_value_i[2]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \count_value_i[3]_i_1__1 
       (.I0(Q[1]),
        .I1(Q[0]),
        .I2(Q[2]),
        .I3(Q[3]),
        .O(\count_value_i[3]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[4]_i_1__1 
       (.I0(Q[2]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(Q[3]),
        .I4(Q[4]),
        .O(\count_value_i[4]_i_1__1_n_0 ));
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[5]_i_1 
       (.I0(Q[3]),
        .I1(\count_value_i[6]_i_2_n_0 ),
        .I2(Q[2]),
        .I3(Q[4]),
        .I4(Q[5]),
        .O(\count_value_i[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \count_value_i[6]_i_1 
       (.I0(Q[4]),
        .I1(Q[2]),
        .I2(\count_value_i[6]_i_2_n_0 ),
        .I3(Q[3]),
        .I4(Q[5]),
        .I5(Q[6]),
        .O(\count_value_i[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000800000000)) 
    \count_value_i[6]_i_2 
       (.I0(Q[1]),
        .I1(wr_en),
        .I2(\count_value_i_reg[5]_0 ),
        .I3(\count_value_i_reg[0]_0 ),
        .I4(rst_d1),
        .I5(Q[0]),
        .O(\count_value_i[6]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \count_value_i[7]_i_1 
       (.I0(Q[5]),
        .I1(\count_value_i[9]_i_2_n_0 ),
        .I2(Q[6]),
        .I3(Q[7]),
        .O(\count_value_i[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[8]_i_1 
       (.I0(Q[6]),
        .I1(\count_value_i[9]_i_2_n_0 ),
        .I2(Q[5]),
        .I3(Q[7]),
        .I4(Q[8]),
        .O(\count_value_i[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \count_value_i[9]_i_1 
       (.I0(Q[7]),
        .I1(Q[5]),
        .I2(\count_value_i[9]_i_2_n_0 ),
        .I3(Q[6]),
        .I4(Q[8]),
        .I5(Q[9]),
        .O(\count_value_i[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \count_value_i[9]_i_2 
       (.I0(Q[4]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(ram_wr_en_i),
        .I4(Q[1]),
        .I5(Q[3]),
        .O(\count_value_i[9]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[0] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[0]_i_1__1_n_0 ),
        .Q(Q[0]),
        .R(\count_value_i_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[10] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[10]_i_1_n_0 ),
        .Q(Q[10]),
        .R(\count_value_i_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[11] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[11]_i_1_n_0 ),
        .Q(Q[11]),
        .R(\count_value_i_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[12] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[12]_i_1_n_0 ),
        .Q(Q[12]),
        .R(\count_value_i_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[13] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[13]_i_1_n_0 ),
        .Q(Q[13]),
        .R(\count_value_i_reg[0]_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \count_value_i_reg[1] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[1]_i_1__1_n_0 ),
        .Q(Q[1]),
        .S(\count_value_i_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[2] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[2]_i_1__1_n_0 ),
        .Q(Q[2]),
        .R(\count_value_i_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[3] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[3]_i_1__1_n_0 ),
        .Q(Q[3]),
        .R(\count_value_i_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[4] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[4]_i_1__1_n_0 ),
        .Q(Q[4]),
        .R(\count_value_i_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[5] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[5]_i_1_n_0 ),
        .Q(Q[5]),
        .R(\count_value_i_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[6] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[6]_i_1_n_0 ),
        .Q(Q[6]),
        .R(\count_value_i_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[7] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[7]_i_1_n_0 ),
        .Q(Q[7]),
        .R(\count_value_i_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[8] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[8]_i_1_n_0 ),
        .Q(Q[8]),
        .R(\count_value_i_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[9] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[9]_i_1_n_0 ),
        .Q(Q[9]),
        .R(\count_value_i_reg[0]_0 ));
endmodule

(* ORIG_REF_NAME = "xpm_counter_updn" *) 
module axis_data_fifo_0_xpm_counter_updn__parameterized1
   (Q,
    S,
    DI,
    ram_empty_i,
    \count_value_i_reg[0]_0 ,
    rd_en,
    \grdc.rd_data_count_i_reg[7] ,
    \grdc.rd_data_count_i_reg[7]_0 ,
    SR,
    wr_clk);
  output [0:0]Q;
  output [1:0]S;
  output [0:0]DI;
  input ram_empty_i;
  input [1:0]\count_value_i_reg[0]_0 ;
  input rd_en;
  input [1:0]\grdc.rd_data_count_i_reg[7] ;
  input [1:0]\grdc.rd_data_count_i_reg[7]_0 ;
  input [0:0]SR;
  input wr_clk;

  wire [0:0]DI;
  wire [0:0]Q;
  wire [1:0]S;
  wire [0:0]SR;
  wire [0:0]count_value_i;
  wire \count_value_i[0]_i_1__4_n_0 ;
  wire \count_value_i[1]_i_3_n_0 ;
  wire [1:0]\count_value_i_reg[0]_0 ;
  wire \gen_fwft.count_en ;
  wire [1:0]\grdc.rd_data_count_i_reg[7] ;
  wire [1:0]\grdc.rd_data_count_i_reg[7]_0 ;
  wire ram_empty_i;
  wire rd_en;
  wire wr_clk;

  LUT5 #(
    .INIT(32'h5AAAA655)) 
    \count_value_i[0]_i_1__4 
       (.I0(count_value_i),
        .I1(\count_value_i_reg[0]_0 [0]),
        .I2(rd_en),
        .I3(\count_value_i_reg[0]_0 [1]),
        .I4(ram_empty_i),
        .O(\count_value_i[0]_i_1__4_n_0 ));
  LUT4 #(
    .INIT(16'hC02F)) 
    \count_value_i[1]_i_2 
       (.I0(\count_value_i_reg[0]_0 [0]),
        .I1(rd_en),
        .I2(\count_value_i_reg[0]_0 [1]),
        .I3(ram_empty_i),
        .O(\gen_fwft.count_en ));
  LUT6 #(
    .INIT(64'hA999A9A96AAA6AAA)) 
    \count_value_i[1]_i_3 
       (.I0(Q),
        .I1(ram_empty_i),
        .I2(\count_value_i_reg[0]_0 [1]),
        .I3(rd_en),
        .I4(\count_value_i_reg[0]_0 [0]),
        .I5(count_value_i),
        .O(\count_value_i[1]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[0] 
       (.C(wr_clk),
        .CE(\gen_fwft.count_en ),
        .D(\count_value_i[0]_i_1__4_n_0 ),
        .Q(count_value_i),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[1] 
       (.C(wr_clk),
        .CE(\gen_fwft.count_en ),
        .D(\count_value_i[1]_i_3_n_0 ),
        .Q(Q),
        .R(SR));
  LUT4 #(
    .INIT(16'h9669)) 
    \grdc.rd_data_count_i[7]_i_15 
       (.I0(DI),
        .I1(Q),
        .I2(\grdc.rd_data_count_i_reg[7] [1]),
        .I3(\grdc.rd_data_count_i_reg[7]_0 [1]),
        .O(S[1]));
  (* HLUTNM = "lutpair0" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \grdc.rd_data_count_i[7]_i_16 
       (.I0(count_value_i),
        .I1(\grdc.rd_data_count_i_reg[7] [0]),
        .I2(\grdc.rd_data_count_i_reg[7]_0 [0]),
        .O(S[0]));
  (* HLUTNM = "lutpair0" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \grdc.rd_data_count_i[7]_i_8 
       (.I0(count_value_i),
        .I1(\grdc.rd_data_count_i_reg[7] [0]),
        .O(DI));
endmodule

(* ORIG_REF_NAME = "xpm_counter_updn" *) 
module axis_data_fifo_0_xpm_counter_updn__parameterized2
   (d_out_reg,
    \FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ,
    DI,
    Q,
    leaving_empty0,
    S,
    \count_value_i_reg[6]_0 ,
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_reg ,
    \count_value_i_reg[7]_0 ,
    \count_value_i_reg[13]_0 ,
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_reg_0 ,
    rst_d1,
    rst,
    almost_full,
    ram_wr_en_i,
    \grdc.rd_data_count_i_reg[7] ,
    \grdc.rd_data_count_i_reg[14] ,
    \count_value_i_reg[0]_0 ,
    rd_en,
    ram_empty_i,
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_4_0 ,
    \gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_3_0 ,
    clr_full,
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_reg ,
    \count_value_i_reg[14]_0 ,
    wr_clk);
  output d_out_reg;
  output \FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ;
  output [0:0]DI;
  output [13:0]Q;
  output leaving_empty0;
  output [6:0]S;
  output [4:0]\count_value_i_reg[6]_0 ;
  output \gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_reg ;
  output [6:0]\count_value_i_reg[7]_0 ;
  output [5:0]\count_value_i_reg[13]_0 ;
  output \gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_reg_0 ;
  input rst_d1;
  input rst;
  input almost_full;
  input ram_wr_en_i;
  input [0:0]\grdc.rd_data_count_i_reg[7] ;
  input [14:0]\grdc.rd_data_count_i_reg[14] ;
  input [1:0]\count_value_i_reg[0]_0 ;
  input rd_en;
  input ram_empty_i;
  input [13:0]\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_4_0 ;
  input [13:0]\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_3_0 ;
  input clr_full;
  input \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_reg ;
  input [0:0]\count_value_i_reg[14]_0 ;
  input wr_clk;

  wire [0:0]DI;
  wire \FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ;
  wire [13:0]Q;
  wire [6:0]S;
  wire almost_full;
  wire clr_full;
  wire \count_value_i[0]_i_1__2_n_0 ;
  wire \count_value_i[10]_i_1__2_n_0 ;
  wire \count_value_i[11]_i_1__2_n_0 ;
  wire \count_value_i[11]_i_2__2_n_0 ;
  wire \count_value_i[12]_i_1__2_n_0 ;
  wire \count_value_i[13]_i_1__2_n_0 ;
  wire \count_value_i[14]_i_1__0_n_0 ;
  wire \count_value_i[14]_i_2__0_n_0 ;
  wire \count_value_i[1]_i_1__2_n_0 ;
  wire \count_value_i[2]_i_1__2_n_0 ;
  wire \count_value_i[3]_i_1__2_n_0 ;
  wire \count_value_i[4]_i_1__2_n_0 ;
  wire \count_value_i[5]_i_1__2_n_0 ;
  wire \count_value_i[6]_i_1__2_n_0 ;
  wire \count_value_i[6]_i_2__2_n_0 ;
  wire \count_value_i[7]_i_1__2_n_0 ;
  wire \count_value_i[8]_i_1__2_n_0 ;
  wire \count_value_i[9]_i_1__2_n_0 ;
  wire \count_value_i[9]_i_2__2_n_0 ;
  wire [1:0]\count_value_i_reg[0]_0 ;
  wire [5:0]\count_value_i_reg[13]_0 ;
  wire [0:0]\count_value_i_reg[14]_0 ;
  wire [4:0]\count_value_i_reg[6]_0 ;
  wire [6:0]\count_value_i_reg[7]_0 ;
  wire \count_value_i_reg_n_0_[14] ;
  wire d_out_reg;
  wire [13:0]\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_3_0 ;
  wire \gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_4_n_0 ;
  wire \gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_5_n_0 ;
  wire \gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_6_n_0 ;
  wire \gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_7_n_0 ;
  wire \gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_8_n_0 ;
  wire \gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_reg ;
  wire \gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_reg_0 ;
  wire \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_10_n_0 ;
  wire \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_11_n_0 ;
  wire \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_12_n_0 ;
  wire \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_13_n_0 ;
  wire \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_14_n_0 ;
  wire [13:0]\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_4_0 ;
  wire \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_5_n_0 ;
  wire \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_6_n_0 ;
  wire \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_7_n_0 ;
  wire \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_8_n_0 ;
  wire \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_9_n_0 ;
  wire \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_reg ;
  wire going_afull1;
  wire going_full1;
  wire [14:0]\grdc.rd_data_count_i_reg[14] ;
  wire [0:0]\grdc.rd_data_count_i_reg[7] ;
  wire leaving_empty0;
  wire ram_afull_i0;
  wire ram_empty_i;
  wire ram_wr_en_i;
  wire rd_en;
  wire rst;
  wire rst_d1;
  wire wr_clk;

  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h10EF)) 
    \count_value_i[0]_i_1__2 
       (.I0(rd_en),
        .I1(\count_value_i_reg[0]_0 [0]),
        .I2(\count_value_i_reg[0]_0 [1]),
        .I3(Q[0]),
        .O(\count_value_i[0]_i_1__2_n_0 ));
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[10]_i_1__2 
       (.I0(Q[8]),
        .I1(\count_value_i[11]_i_2__2_n_0 ),
        .I2(Q[7]),
        .I3(Q[9]),
        .I4(Q[10]),
        .O(\count_value_i[10]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \count_value_i[11]_i_1__2 
       (.I0(Q[9]),
        .I1(Q[7]),
        .I2(\count_value_i[11]_i_2__2_n_0 ),
        .I3(Q[8]),
        .I4(Q[10]),
        .I5(Q[11]),
        .O(\count_value_i[11]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \count_value_i[11]_i_2__2 
       (.I0(Q[6]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(\count_value_i[6]_i_2__2_n_0 ),
        .I4(Q[3]),
        .I5(Q[5]),
        .O(\count_value_i[11]_i_2__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \count_value_i[12]_i_1__2 
       (.I0(Q[10]),
        .I1(\count_value_i[14]_i_2__0_n_0 ),
        .I2(Q[11]),
        .I3(Q[12]),
        .O(\count_value_i[12]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[13]_i_1__2 
       (.I0(Q[11]),
        .I1(\count_value_i[14]_i_2__0_n_0 ),
        .I2(Q[10]),
        .I3(Q[12]),
        .I4(Q[13]),
        .O(\count_value_i[13]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \count_value_i[14]_i_1__0 
       (.I0(Q[12]),
        .I1(Q[10]),
        .I2(\count_value_i[14]_i_2__0_n_0 ),
        .I3(Q[11]),
        .I4(Q[13]),
        .I5(\count_value_i_reg_n_0_[14] ),
        .O(\count_value_i[14]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \count_value_i[14]_i_2__0 
       (.I0(Q[9]),
        .I1(Q[7]),
        .I2(Q[5]),
        .I3(\count_value_i[9]_i_2__2_n_0 ),
        .I4(Q[6]),
        .I5(Q[8]),
        .O(\count_value_i[14]_i_2__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h02FFFD00)) 
    \count_value_i[1]_i_1__2 
       (.I0(\count_value_i_reg[0]_0 [1]),
        .I1(\count_value_i_reg[0]_0 [0]),
        .I2(rd_en),
        .I3(Q[0]),
        .I4(Q[1]),
        .O(\count_value_i[1]_i_1__2_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \count_value_i[2]_i_1__2 
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(Q[2]),
        .O(\count_value_i[2]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \count_value_i[3]_i_1__2 
       (.I0(Q[1]),
        .I1(Q[0]),
        .I2(Q[2]),
        .I3(Q[3]),
        .O(\count_value_i[3]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[4]_i_1__2 
       (.I0(Q[2]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(Q[3]),
        .I4(Q[4]),
        .O(\count_value_i[4]_i_1__2_n_0 ));
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[5]_i_1__2 
       (.I0(Q[3]),
        .I1(\count_value_i[6]_i_2__2_n_0 ),
        .I2(Q[2]),
        .I3(Q[4]),
        .I4(Q[5]),
        .O(\count_value_i[5]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \count_value_i[6]_i_1__2 
       (.I0(Q[4]),
        .I1(Q[2]),
        .I2(\count_value_i[6]_i_2__2_n_0 ),
        .I3(Q[3]),
        .I4(Q[5]),
        .I5(Q[6]),
        .O(\count_value_i[6]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'h0000AAA200000000)) 
    \count_value_i[6]_i_2__2 
       (.I0(Q[1]),
        .I1(\count_value_i_reg[0]_0 [1]),
        .I2(\count_value_i_reg[0]_0 [0]),
        .I3(rd_en),
        .I4(ram_empty_i),
        .I5(Q[0]),
        .O(\count_value_i[6]_i_2__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \count_value_i[7]_i_1__2 
       (.I0(Q[5]),
        .I1(\count_value_i[9]_i_2__2_n_0 ),
        .I2(Q[6]),
        .I3(Q[7]),
        .O(\count_value_i[7]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[8]_i_1__2 
       (.I0(Q[6]),
        .I1(\count_value_i[9]_i_2__2_n_0 ),
        .I2(Q[5]),
        .I3(Q[7]),
        .I4(Q[8]),
        .O(\count_value_i[8]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \count_value_i[9]_i_1__2 
       (.I0(Q[7]),
        .I1(Q[5]),
        .I2(\count_value_i[9]_i_2__2_n_0 ),
        .I3(Q[6]),
        .I4(Q[8]),
        .I5(Q[9]),
        .O(\count_value_i[9]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \count_value_i[9]_i_2__2 
       (.I0(Q[4]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ),
        .I4(Q[1]),
        .I5(Q[3]),
        .O(\count_value_i[9]_i_2__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[0] 
       (.C(wr_clk),
        .CE(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ),
        .D(\count_value_i[0]_i_1__2_n_0 ),
        .Q(Q[0]),
        .R(\count_value_i_reg[14]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[10] 
       (.C(wr_clk),
        .CE(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ),
        .D(\count_value_i[10]_i_1__2_n_0 ),
        .Q(Q[10]),
        .R(\count_value_i_reg[14]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[11] 
       (.C(wr_clk),
        .CE(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ),
        .D(\count_value_i[11]_i_1__2_n_0 ),
        .Q(Q[11]),
        .R(\count_value_i_reg[14]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[12] 
       (.C(wr_clk),
        .CE(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ),
        .D(\count_value_i[12]_i_1__2_n_0 ),
        .Q(Q[12]),
        .R(\count_value_i_reg[14]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[13] 
       (.C(wr_clk),
        .CE(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ),
        .D(\count_value_i[13]_i_1__2_n_0 ),
        .Q(Q[13]),
        .R(\count_value_i_reg[14]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[14] 
       (.C(wr_clk),
        .CE(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ),
        .D(\count_value_i[14]_i_1__0_n_0 ),
        .Q(\count_value_i_reg_n_0_[14] ),
        .R(\count_value_i_reg[14]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[1] 
       (.C(wr_clk),
        .CE(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ),
        .D(\count_value_i[1]_i_1__2_n_0 ),
        .Q(Q[1]),
        .R(\count_value_i_reg[14]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[2] 
       (.C(wr_clk),
        .CE(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ),
        .D(\count_value_i[2]_i_1__2_n_0 ),
        .Q(Q[2]),
        .R(\count_value_i_reg[14]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[3] 
       (.C(wr_clk),
        .CE(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ),
        .D(\count_value_i[3]_i_1__2_n_0 ),
        .Q(Q[3]),
        .R(\count_value_i_reg[14]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[4] 
       (.C(wr_clk),
        .CE(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ),
        .D(\count_value_i[4]_i_1__2_n_0 ),
        .Q(Q[4]),
        .R(\count_value_i_reg[14]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[5] 
       (.C(wr_clk),
        .CE(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ),
        .D(\count_value_i[5]_i_1__2_n_0 ),
        .Q(Q[5]),
        .R(\count_value_i_reg[14]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[6] 
       (.C(wr_clk),
        .CE(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ),
        .D(\count_value_i[6]_i_1__2_n_0 ),
        .Q(Q[6]),
        .R(\count_value_i_reg[14]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[7] 
       (.C(wr_clk),
        .CE(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ),
        .D(\count_value_i[7]_i_1__2_n_0 ),
        .Q(Q[7]),
        .R(\count_value_i_reg[14]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[8] 
       (.C(wr_clk),
        .CE(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ),
        .D(\count_value_i[8]_i_1__2_n_0 ),
        .Q(Q[8]),
        .R(\count_value_i_reg[14]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[9] 
       (.C(wr_clk),
        .CE(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ),
        .D(\count_value_i[9]_i_1__2_n_0 ),
        .Q(Q[9]),
        .R(\count_value_i_reg[14]_0 ));
  LUT4 #(
    .INIT(16'hF202)) 
    \gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_1 
       (.I0(ram_afull_i0),
        .I1(rst_d1),
        .I2(rst),
        .I3(almost_full),
        .O(d_out_reg));
  LUT5 #(
    .INIT(32'hF3FF00A0)) 
    \gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_2 
       (.I0(going_afull1),
        .I1(going_full1),
        .I2(ram_wr_en_i),
        .I3(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ),
        .I4(almost_full),
        .O(ram_afull_i0));
  LUT5 #(
    .INIT(32'h20000000)) 
    \gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_3 
       (.I0(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_4_n_0 ),
        .I1(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_5_n_0 ),
        .I2(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_6_n_0 ),
        .I3(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_7_n_0 ),
        .I4(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_8_n_0 ),
        .O(going_afull1));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_4 
       (.I0(Q[6]),
        .I1(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_3_0 [6]),
        .I2(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_3_0 [8]),
        .I3(Q[8]),
        .I4(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_3_0 [7]),
        .I5(Q[7]),
        .O(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h6FF6)) 
    \gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_5 
       (.I0(Q[12]),
        .I1(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_3_0 [12]),
        .I2(Q[13]),
        .I3(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_3_0 [13]),
        .O(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_6 
       (.I0(Q[3]),
        .I1(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_3_0 [3]),
        .I2(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_3_0 [5]),
        .I3(Q[5]),
        .I4(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_3_0 [4]),
        .I5(Q[4]),
        .O(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_7 
       (.I0(Q[0]),
        .I1(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_3_0 [0]),
        .I2(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_3_0 [2]),
        .I3(Q[2]),
        .I4(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_3_0 [1]),
        .I5(Q[1]),
        .O(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_8 
       (.I0(Q[9]),
        .I1(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_3_0 [9]),
        .I2(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_3_0 [11]),
        .I3(Q[11]),
        .I4(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_3_0 [10]),
        .I5(Q[10]),
        .O(\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h0545044404440444)) 
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_i_1 
       (.I0(clr_full),
        .I1(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_reg ),
        .I2(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ),
        .I3(leaving_empty0),
        .I4(going_full1),
        .I5(ram_wr_en_i),
        .O(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_reg_0 ));
  LUT6 #(
    .INIT(64'hFABAFBBBFBBBFBBB)) 
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_1 
       (.I0(clr_full),
        .I1(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_reg ),
        .I2(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ),
        .I3(leaving_empty0),
        .I4(going_full1),
        .I5(ram_wr_en_i),
        .O(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_reg ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_10 
       (.I0(Q[6]),
        .I1(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_4_0 [6]),
        .I2(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_4_0 [8]),
        .I3(Q[8]),
        .I4(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_4_0 [7]),
        .I5(Q[7]),
        .O(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h6FF6)) 
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_11 
       (.I0(Q[12]),
        .I1(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_4_0 [12]),
        .I2(Q[13]),
        .I3(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_4_0 [13]),
        .O(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_12 
       (.I0(Q[3]),
        .I1(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_4_0 [3]),
        .I2(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_4_0 [5]),
        .I3(Q[5]),
        .I4(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_4_0 [4]),
        .I5(Q[4]),
        .O(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_13 
       (.I0(Q[0]),
        .I1(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_4_0 [0]),
        .I2(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_4_0 [2]),
        .I3(Q[2]),
        .I4(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_4_0 [1]),
        .I5(Q[1]),
        .O(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_14 
       (.I0(Q[9]),
        .I1(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_4_0 [9]),
        .I2(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_4_0 [11]),
        .I3(Q[11]),
        .I4(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_4_0 [10]),
        .I5(Q[10]),
        .O(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_14_n_0 ));
  LUT5 #(
    .INIT(32'h20000000)) 
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_3 
       (.I0(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_5_n_0 ),
        .I1(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_6_n_0 ),
        .I2(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_7_n_0 ),
        .I3(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_8_n_0 ),
        .I4(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_9_n_0 ),
        .O(leaving_empty0));
  LUT5 #(
    .INIT(32'h20000000)) 
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_4 
       (.I0(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_10_n_0 ),
        .I1(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_11_n_0 ),
        .I2(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_12_n_0 ),
        .I3(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_13_n_0 ),
        .I4(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_14_n_0 ),
        .O(going_full1));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_5 
       (.I0(Q[6]),
        .I1(\grdc.rd_data_count_i_reg[14] [6]),
        .I2(\grdc.rd_data_count_i_reg[14] [8]),
        .I3(Q[8]),
        .I4(\grdc.rd_data_count_i_reg[14] [7]),
        .I5(Q[7]),
        .O(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h6FF6)) 
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_6 
       (.I0(Q[12]),
        .I1(\grdc.rd_data_count_i_reg[14] [12]),
        .I2(Q[13]),
        .I3(\grdc.rd_data_count_i_reg[14] [13]),
        .O(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_7 
       (.I0(Q[3]),
        .I1(\grdc.rd_data_count_i_reg[14] [3]),
        .I2(\grdc.rd_data_count_i_reg[14] [5]),
        .I3(Q[5]),
        .I4(\grdc.rd_data_count_i_reg[14] [4]),
        .I5(Q[4]),
        .O(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_8 
       (.I0(Q[0]),
        .I1(\grdc.rd_data_count_i_reg[14] [0]),
        .I2(\grdc.rd_data_count_i_reg[14] [2]),
        .I3(Q[2]),
        .I4(\grdc.rd_data_count_i_reg[14] [1]),
        .I5(Q[1]),
        .O(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_9 
       (.I0(Q[9]),
        .I1(\grdc.rd_data_count_i_reg[14] [9]),
        .I2(\grdc.rd_data_count_i_reg[14] [11]),
        .I3(Q[11]),
        .I4(\grdc.rd_data_count_i_reg[14] [10]),
        .I5(Q[10]),
        .O(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe[13]_i_2 
       (.I0(Q[13]),
        .I1(\grdc.rd_data_count_i_reg[14] [13]),
        .O(\count_value_i_reg[13]_0 [5]));
  LUT2 #(
    .INIT(4'h9)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe[13]_i_3 
       (.I0(Q[12]),
        .I1(\grdc.rd_data_count_i_reg[14] [12]),
        .O(\count_value_i_reg[13]_0 [4]));
  LUT2 #(
    .INIT(4'h9)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe[13]_i_4 
       (.I0(Q[11]),
        .I1(\grdc.rd_data_count_i_reg[14] [11]),
        .O(\count_value_i_reg[13]_0 [3]));
  LUT2 #(
    .INIT(4'h9)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe[13]_i_5 
       (.I0(Q[10]),
        .I1(\grdc.rd_data_count_i_reg[14] [10]),
        .O(\count_value_i_reg[13]_0 [2]));
  LUT2 #(
    .INIT(4'h9)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe[13]_i_6 
       (.I0(Q[9]),
        .I1(\grdc.rd_data_count_i_reg[14] [9]),
        .O(\count_value_i_reg[13]_0 [1]));
  LUT2 #(
    .INIT(4'h9)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe[13]_i_7 
       (.I0(Q[8]),
        .I1(\grdc.rd_data_count_i_reg[14] [8]),
        .O(\count_value_i_reg[13]_0 [0]));
  LUT2 #(
    .INIT(4'h9)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe[7]_i_3 
       (.I0(Q[7]),
        .I1(\grdc.rd_data_count_i_reg[14] [7]),
        .O(\count_value_i_reg[7]_0 [6]));
  LUT2 #(
    .INIT(4'h9)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe[7]_i_4 
       (.I0(Q[6]),
        .I1(\grdc.rd_data_count_i_reg[14] [6]),
        .O(\count_value_i_reg[7]_0 [5]));
  LUT2 #(
    .INIT(4'h9)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe[7]_i_5 
       (.I0(Q[5]),
        .I1(\grdc.rd_data_count_i_reg[14] [5]),
        .O(\count_value_i_reg[7]_0 [4]));
  LUT2 #(
    .INIT(4'h9)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe[7]_i_6 
       (.I0(Q[4]),
        .I1(\grdc.rd_data_count_i_reg[14] [4]),
        .O(\count_value_i_reg[7]_0 [3]));
  LUT2 #(
    .INIT(4'h9)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe[7]_i_7 
       (.I0(Q[3]),
        .I1(\grdc.rd_data_count_i_reg[14] [3]),
        .O(\count_value_i_reg[7]_0 [2]));
  LUT2 #(
    .INIT(4'h9)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe[7]_i_8 
       (.I0(Q[2]),
        .I1(\grdc.rd_data_count_i_reg[14] [2]),
        .O(\count_value_i_reg[7]_0 [1]));
  LUT2 #(
    .INIT(4'h9)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe[7]_i_9 
       (.I0(Q[1]),
        .I1(\grdc.rd_data_count_i_reg[14] [1]),
        .O(\count_value_i_reg[7]_0 [0]));
  LUT4 #(
    .INIT(16'h00FD)) 
    \gen_sdpram.xpm_memory_base_inst_i_2 
       (.I0(\count_value_i_reg[0]_0 [1]),
        .I1(\count_value_i_reg[0]_0 [0]),
        .I2(rd_en),
        .I3(ram_empty_i),
        .O(\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] ));
  LUT4 #(
    .INIT(16'hB44B)) 
    \grdc.rd_data_count_i[14]_i_10 
       (.I0(Q[12]),
        .I1(\grdc.rd_data_count_i_reg[14] [12]),
        .I2(Q[13]),
        .I3(\grdc.rd_data_count_i_reg[14] [13]),
        .O(S[5]));
  LUT4 #(
    .INIT(16'hB44B)) 
    \grdc.rd_data_count_i[14]_i_11 
       (.I0(Q[11]),
        .I1(\grdc.rd_data_count_i_reg[14] [11]),
        .I2(Q[12]),
        .I3(\grdc.rd_data_count_i_reg[14] [12]),
        .O(S[4]));
  LUT4 #(
    .INIT(16'hB44B)) 
    \grdc.rd_data_count_i[14]_i_12 
       (.I0(Q[10]),
        .I1(\grdc.rd_data_count_i_reg[14] [10]),
        .I2(Q[11]),
        .I3(\grdc.rd_data_count_i_reg[14] [11]),
        .O(S[3]));
  LUT4 #(
    .INIT(16'hB44B)) 
    \grdc.rd_data_count_i[14]_i_13 
       (.I0(Q[9]),
        .I1(\grdc.rd_data_count_i_reg[14] [9]),
        .I2(Q[10]),
        .I3(\grdc.rd_data_count_i_reg[14] [10]),
        .O(S[2]));
  LUT4 #(
    .INIT(16'hB44B)) 
    \grdc.rd_data_count_i[14]_i_14 
       (.I0(Q[8]),
        .I1(\grdc.rd_data_count_i_reg[14] [8]),
        .I2(Q[9]),
        .I3(\grdc.rd_data_count_i_reg[14] [9]),
        .O(S[1]));
  LUT4 #(
    .INIT(16'hB44B)) 
    \grdc.rd_data_count_i[14]_i_15 
       (.I0(Q[7]),
        .I1(\grdc.rd_data_count_i_reg[14] [7]),
        .I2(Q[8]),
        .I3(\grdc.rd_data_count_i_reg[14] [8]),
        .O(S[0]));
  LUT4 #(
    .INIT(16'hB44B)) 
    \grdc.rd_data_count_i[14]_i_9 
       (.I0(Q[13]),
        .I1(\grdc.rd_data_count_i_reg[14] [13]),
        .I2(\count_value_i_reg_n_0_[14] ),
        .I3(\grdc.rd_data_count_i_reg[14] [14]),
        .O(S[6]));
  LUT4 #(
    .INIT(16'hB44B)) 
    \grdc.rd_data_count_i[7]_i_10 
       (.I0(Q[5]),
        .I1(\grdc.rd_data_count_i_reg[14] [5]),
        .I2(Q[6]),
        .I3(\grdc.rd_data_count_i_reg[14] [6]),
        .O(\count_value_i_reg[6]_0 [3]));
  LUT4 #(
    .INIT(16'hB44B)) 
    \grdc.rd_data_count_i[7]_i_11 
       (.I0(Q[4]),
        .I1(\grdc.rd_data_count_i_reg[14] [4]),
        .I2(Q[5]),
        .I3(\grdc.rd_data_count_i_reg[14] [5]),
        .O(\count_value_i_reg[6]_0 [2]));
  LUT4 #(
    .INIT(16'hB44B)) 
    \grdc.rd_data_count_i[7]_i_12 
       (.I0(Q[3]),
        .I1(\grdc.rd_data_count_i_reg[14] [3]),
        .I2(Q[4]),
        .I3(\grdc.rd_data_count_i_reg[14] [4]),
        .O(\count_value_i_reg[6]_0 [1]));
  LUT4 #(
    .INIT(16'hB44B)) 
    \grdc.rd_data_count_i[7]_i_13 
       (.I0(Q[2]),
        .I1(\grdc.rd_data_count_i_reg[14] [2]),
        .I2(Q[3]),
        .I3(\grdc.rd_data_count_i_reg[14] [3]),
        .O(\count_value_i_reg[6]_0 [0]));
  LUT3 #(
    .INIT(8'hD4)) 
    \grdc.rd_data_count_i[7]_i_7 
       (.I0(Q[1]),
        .I1(\grdc.rd_data_count_i_reg[7] ),
        .I2(\grdc.rd_data_count_i_reg[14] [1]),
        .O(DI));
  LUT4 #(
    .INIT(16'hB44B)) 
    \grdc.rd_data_count_i[7]_i_9 
       (.I0(Q[6]),
        .I1(\grdc.rd_data_count_i_reg[14] [6]),
        .I2(Q[7]),
        .I3(\grdc.rd_data_count_i_reg[14] [7]),
        .O(\count_value_i_reg[6]_0 [4]));
endmodule

(* ORIG_REF_NAME = "xpm_counter_updn" *) 
module axis_data_fifo_0_xpm_counter_updn__parameterized2_0
   (Q,
    ram_empty_i0,
    D,
    \count_value_i_reg[0]_0 ,
    ram_wr_en_i,
    wr_en,
    \count_value_i_reg[5]_0 ,
    \count_value_i_reg[0]_1 ,
    rst_d1,
    \gen_pntr_flags_cc.ram_empty_i_reg ,
    leaving_empty0,
    ram_empty_i,
    \gen_pntr_flags_cc.ram_empty_i_i_2_0 ,
    DI,
    S,
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13] ,
    \grdc.rd_data_count_i_reg[7] ,
    \grdc.rd_data_count_i_reg[7]_0 ,
    \grdc.rd_data_count_i_reg[14] ,
    \grdc.rd_data_count_i_reg[7]_1 ,
    \grdc.rd_data_count_i_reg[14]_0 ,
    wr_clk);
  output [14:0]Q;
  output ram_empty_i0;
  output [13:0]D;
  output [14:0]\count_value_i_reg[0]_0 ;
  input ram_wr_en_i;
  input wr_en;
  input \count_value_i_reg[5]_0 ;
  input [0:0]\count_value_i_reg[0]_1 ;
  input rst_d1;
  input \gen_pntr_flags_cc.ram_empty_i_reg ;
  input leaving_empty0;
  input ram_empty_i;
  input [13:0]\gen_pntr_flags_cc.ram_empty_i_i_2_0 ;
  input [0:0]DI;
  input [7:0]S;
  input [5:0]\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13] ;
  input [1:0]\grdc.rd_data_count_i_reg[7] ;
  input [6:0]\grdc.rd_data_count_i_reg[7]_0 ;
  input [6:0]\grdc.rd_data_count_i_reg[14] ;
  input [0:0]\grdc.rd_data_count_i_reg[7]_1 ;
  input [11:0]\grdc.rd_data_count_i_reg[14]_0 ;
  input wr_clk;

  wire [13:0]D;
  wire [0:0]DI;
  wire [14:0]Q;
  wire [7:0]S;
  wire \count_value_i[0]_i_1_n_0 ;
  wire \count_value_i[10]_i_1__0_n_0 ;
  wire \count_value_i[11]_i_1__0_n_0 ;
  wire \count_value_i[11]_i_2__0_n_0 ;
  wire \count_value_i[12]_i_1__0_n_0 ;
  wire \count_value_i[13]_i_1__0_n_0 ;
  wire \count_value_i[14]_i_1_n_0 ;
  wire \count_value_i[14]_i_2_n_0 ;
  wire \count_value_i[1]_i_1_n_0 ;
  wire \count_value_i[2]_i_1_n_0 ;
  wire \count_value_i[3]_i_1_n_0 ;
  wire \count_value_i[4]_i_1_n_0 ;
  wire \count_value_i[5]_i_1__0_n_0 ;
  wire \count_value_i[6]_i_1__0_n_0 ;
  wire \count_value_i[6]_i_2__0_n_0 ;
  wire \count_value_i[7]_i_1__0_n_0 ;
  wire \count_value_i[8]_i_1__0_n_0 ;
  wire \count_value_i[9]_i_1__0_n_0 ;
  wire \count_value_i[9]_i_2__0_n_0 ;
  wire [14:0]\count_value_i_reg[0]_0 ;
  wire [0:0]\count_value_i_reg[0]_1 ;
  wire \count_value_i_reg[5]_0 ;
  wire [13:0]\gen_pntr_flags_cc.ram_empty_i_i_2_0 ;
  wire \gen_pntr_flags_cc.ram_empty_i_i_3_n_0 ;
  wire \gen_pntr_flags_cc.ram_empty_i_i_4_n_0 ;
  wire \gen_pntr_flags_cc.ram_empty_i_i_5_n_0 ;
  wire \gen_pntr_flags_cc.ram_empty_i_i_6_n_0 ;
  wire \gen_pntr_flags_cc.ram_empty_i_i_7_n_0 ;
  wire \gen_pntr_flags_cc.ram_empty_i_reg ;
  wire [5:0]\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13] ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13]_i_1_n_3 ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13]_i_1_n_4 ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13]_i_1_n_5 ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13]_i_1_n_6 ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13]_i_1_n_7 ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_i_1_n_0 ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_i_1_n_1 ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_i_1_n_2 ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_i_1_n_3 ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_i_1_n_4 ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_i_1_n_5 ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_i_1_n_6 ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_i_1_n_7 ;
  wire going_empty1;
  wire \grdc.rd_data_count_i[14]_i_3_n_0 ;
  wire \grdc.rd_data_count_i[14]_i_4_n_0 ;
  wire \grdc.rd_data_count_i[14]_i_5_n_0 ;
  wire \grdc.rd_data_count_i[14]_i_6_n_0 ;
  wire \grdc.rd_data_count_i[14]_i_7_n_0 ;
  wire \grdc.rd_data_count_i[14]_i_8_n_0 ;
  wire \grdc.rd_data_count_i[7]_i_14_n_0 ;
  wire \grdc.rd_data_count_i[7]_i_2_n_0 ;
  wire \grdc.rd_data_count_i[7]_i_3_n_0 ;
  wire \grdc.rd_data_count_i[7]_i_4_n_0 ;
  wire \grdc.rd_data_count_i[7]_i_5_n_0 ;
  wire \grdc.rd_data_count_i[7]_i_6_n_0 ;
  wire [6:0]\grdc.rd_data_count_i_reg[14] ;
  wire [11:0]\grdc.rd_data_count_i_reg[14]_0 ;
  wire \grdc.rd_data_count_i_reg[14]_i_2_n_2 ;
  wire \grdc.rd_data_count_i_reg[14]_i_2_n_3 ;
  wire \grdc.rd_data_count_i_reg[14]_i_2_n_4 ;
  wire \grdc.rd_data_count_i_reg[14]_i_2_n_5 ;
  wire \grdc.rd_data_count_i_reg[14]_i_2_n_6 ;
  wire \grdc.rd_data_count_i_reg[14]_i_2_n_7 ;
  wire [1:0]\grdc.rd_data_count_i_reg[7] ;
  wire [6:0]\grdc.rd_data_count_i_reg[7]_0 ;
  wire [0:0]\grdc.rd_data_count_i_reg[7]_1 ;
  wire \grdc.rd_data_count_i_reg[7]_i_1_n_0 ;
  wire \grdc.rd_data_count_i_reg[7]_i_1_n_1 ;
  wire \grdc.rd_data_count_i_reg[7]_i_1_n_2 ;
  wire \grdc.rd_data_count_i_reg[7]_i_1_n_3 ;
  wire \grdc.rd_data_count_i_reg[7]_i_1_n_4 ;
  wire \grdc.rd_data_count_i_reg[7]_i_1_n_5 ;
  wire \grdc.rd_data_count_i_reg[7]_i_1_n_6 ;
  wire \grdc.rd_data_count_i_reg[7]_i_1_n_7 ;
  wire leaving_empty0;
  wire ram_empty_i;
  wire ram_empty_i0;
  wire ram_wr_en_i;
  wire rst_d1;
  wire wr_clk;
  wire wr_en;
  wire [7:5]\NLW_gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13]_i_1_CO_UNCONNECTED ;
  wire [7:6]\NLW_gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13]_i_1_O_UNCONNECTED ;
  wire [7:6]\NLW_grdc.rd_data_count_i_reg[14]_i_2_CO_UNCONNECTED ;
  wire [7:7]\NLW_grdc.rd_data_count_i_reg[14]_i_2_O_UNCONNECTED ;

  LUT1 #(
    .INIT(2'h1)) 
    \count_value_i[0]_i_1 
       (.I0(Q[0]),
        .O(\count_value_i[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[10]_i_1__0 
       (.I0(Q[8]),
        .I1(\count_value_i[11]_i_2__0_n_0 ),
        .I2(Q[7]),
        .I3(Q[9]),
        .I4(Q[10]),
        .O(\count_value_i[10]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \count_value_i[11]_i_1__0 
       (.I0(Q[9]),
        .I1(Q[7]),
        .I2(\count_value_i[11]_i_2__0_n_0 ),
        .I3(Q[8]),
        .I4(Q[10]),
        .I5(Q[11]),
        .O(\count_value_i[11]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \count_value_i[11]_i_2__0 
       (.I0(Q[6]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(\count_value_i[6]_i_2__0_n_0 ),
        .I4(Q[3]),
        .I5(Q[5]),
        .O(\count_value_i[11]_i_2__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \count_value_i[12]_i_1__0 
       (.I0(Q[10]),
        .I1(\count_value_i[14]_i_2_n_0 ),
        .I2(Q[11]),
        .I3(Q[12]),
        .O(\count_value_i[12]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[13]_i_1__0 
       (.I0(Q[11]),
        .I1(\count_value_i[14]_i_2_n_0 ),
        .I2(Q[10]),
        .I3(Q[12]),
        .I4(Q[13]),
        .O(\count_value_i[13]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \count_value_i[14]_i_1 
       (.I0(Q[12]),
        .I1(Q[10]),
        .I2(\count_value_i[14]_i_2_n_0 ),
        .I3(Q[11]),
        .I4(Q[13]),
        .I5(Q[14]),
        .O(\count_value_i[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \count_value_i[14]_i_2 
       (.I0(Q[9]),
        .I1(Q[7]),
        .I2(Q[5]),
        .I3(\count_value_i[9]_i_2__0_n_0 ),
        .I4(Q[6]),
        .I5(Q[8]),
        .O(\count_value_i[14]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \count_value_i[1]_i_1 
       (.I0(Q[0]),
        .I1(Q[1]),
        .O(\count_value_i[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \count_value_i[2]_i_1 
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(Q[2]),
        .O(\count_value_i[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \count_value_i[3]_i_1 
       (.I0(Q[1]),
        .I1(Q[0]),
        .I2(Q[2]),
        .I3(Q[3]),
        .O(\count_value_i[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[4]_i_1 
       (.I0(Q[2]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(Q[3]),
        .I4(Q[4]),
        .O(\count_value_i[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[5]_i_1__0 
       (.I0(Q[3]),
        .I1(\count_value_i[6]_i_2__0_n_0 ),
        .I2(Q[2]),
        .I3(Q[4]),
        .I4(Q[5]),
        .O(\count_value_i[5]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \count_value_i[6]_i_1__0 
       (.I0(Q[4]),
        .I1(Q[2]),
        .I2(\count_value_i[6]_i_2__0_n_0 ),
        .I3(Q[3]),
        .I4(Q[5]),
        .I5(Q[6]),
        .O(\count_value_i[6]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h0000000800000000)) 
    \count_value_i[6]_i_2__0 
       (.I0(Q[1]),
        .I1(wr_en),
        .I2(\count_value_i_reg[5]_0 ),
        .I3(\count_value_i_reg[0]_1 ),
        .I4(rst_d1),
        .I5(Q[0]),
        .O(\count_value_i[6]_i_2__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \count_value_i[7]_i_1__0 
       (.I0(Q[5]),
        .I1(\count_value_i[9]_i_2__0_n_0 ),
        .I2(Q[6]),
        .I3(Q[7]),
        .O(\count_value_i[7]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[8]_i_1__0 
       (.I0(Q[6]),
        .I1(\count_value_i[9]_i_2__0_n_0 ),
        .I2(Q[5]),
        .I3(Q[7]),
        .I4(Q[8]),
        .O(\count_value_i[8]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \count_value_i[9]_i_1__0 
       (.I0(Q[7]),
        .I1(Q[5]),
        .I2(\count_value_i[9]_i_2__0_n_0 ),
        .I3(Q[6]),
        .I4(Q[8]),
        .I5(Q[9]),
        .O(\count_value_i[9]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \count_value_i[9]_i_2__0 
       (.I0(Q[4]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(ram_wr_en_i),
        .I4(Q[1]),
        .I5(Q[3]),
        .O(\count_value_i[9]_i_2__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[0] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[0]_i_1_n_0 ),
        .Q(Q[0]),
        .R(\count_value_i_reg[0]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[10] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[10]_i_1__0_n_0 ),
        .Q(Q[10]),
        .R(\count_value_i_reg[0]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[11] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[11]_i_1__0_n_0 ),
        .Q(Q[11]),
        .R(\count_value_i_reg[0]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[12] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[12]_i_1__0_n_0 ),
        .Q(Q[12]),
        .R(\count_value_i_reg[0]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[13] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[13]_i_1__0_n_0 ),
        .Q(Q[13]),
        .R(\count_value_i_reg[0]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[14] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[14]_i_1_n_0 ),
        .Q(Q[14]),
        .R(\count_value_i_reg[0]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[1] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[1]_i_1_n_0 ),
        .Q(Q[1]),
        .R(\count_value_i_reg[0]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[2] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[2]_i_1_n_0 ),
        .Q(Q[2]),
        .R(\count_value_i_reg[0]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[3] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[3]_i_1_n_0 ),
        .Q(Q[3]),
        .R(\count_value_i_reg[0]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[4] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[4]_i_1_n_0 ),
        .Q(Q[4]),
        .R(\count_value_i_reg[0]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[5] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[5]_i_1__0_n_0 ),
        .Q(Q[5]),
        .R(\count_value_i_reg[0]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[6] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[6]_i_1__0_n_0 ),
        .Q(Q[6]),
        .R(\count_value_i_reg[0]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[7] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[7]_i_1__0_n_0 ),
        .Q(Q[7]),
        .R(\count_value_i_reg[0]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[8] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[8]_i_1__0_n_0 ),
        .Q(Q[8]),
        .R(\count_value_i_reg[0]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[9] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[9]_i_1__0_n_0 ),
        .Q(Q[9]),
        .R(\count_value_i_reg[0]_1 ));
  LUT5 #(
    .INIT(32'h0FFF0088)) 
    \gen_pntr_flags_cc.ram_empty_i_i_1 
       (.I0(\gen_pntr_flags_cc.ram_empty_i_reg ),
        .I1(going_empty1),
        .I2(leaving_empty0),
        .I3(ram_wr_en_i),
        .I4(ram_empty_i),
        .O(ram_empty_i0));
  LUT5 #(
    .INIT(32'h20000000)) 
    \gen_pntr_flags_cc.ram_empty_i_i_2 
       (.I0(\gen_pntr_flags_cc.ram_empty_i_i_3_n_0 ),
        .I1(\gen_pntr_flags_cc.ram_empty_i_i_4_n_0 ),
        .I2(\gen_pntr_flags_cc.ram_empty_i_i_5_n_0 ),
        .I3(\gen_pntr_flags_cc.ram_empty_i_i_6_n_0 ),
        .I4(\gen_pntr_flags_cc.ram_empty_i_i_7_n_0 ),
        .O(going_empty1));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \gen_pntr_flags_cc.ram_empty_i_i_3 
       (.I0(Q[6]),
        .I1(\gen_pntr_flags_cc.ram_empty_i_i_2_0 [6]),
        .I2(\gen_pntr_flags_cc.ram_empty_i_i_2_0 [8]),
        .I3(Q[8]),
        .I4(\gen_pntr_flags_cc.ram_empty_i_i_2_0 [7]),
        .I5(Q[7]),
        .O(\gen_pntr_flags_cc.ram_empty_i_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h6FF6)) 
    \gen_pntr_flags_cc.ram_empty_i_i_4 
       (.I0(Q[12]),
        .I1(\gen_pntr_flags_cc.ram_empty_i_i_2_0 [12]),
        .I2(Q[13]),
        .I3(\gen_pntr_flags_cc.ram_empty_i_i_2_0 [13]),
        .O(\gen_pntr_flags_cc.ram_empty_i_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \gen_pntr_flags_cc.ram_empty_i_i_5 
       (.I0(Q[3]),
        .I1(\gen_pntr_flags_cc.ram_empty_i_i_2_0 [3]),
        .I2(\gen_pntr_flags_cc.ram_empty_i_i_2_0 [5]),
        .I3(Q[5]),
        .I4(\gen_pntr_flags_cc.ram_empty_i_i_2_0 [4]),
        .I5(Q[4]),
        .O(\gen_pntr_flags_cc.ram_empty_i_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \gen_pntr_flags_cc.ram_empty_i_i_6 
       (.I0(Q[0]),
        .I1(\gen_pntr_flags_cc.ram_empty_i_i_2_0 [0]),
        .I2(\gen_pntr_flags_cc.ram_empty_i_i_2_0 [2]),
        .I3(Q[2]),
        .I4(\gen_pntr_flags_cc.ram_empty_i_i_2_0 [1]),
        .I5(Q[1]),
        .O(\gen_pntr_flags_cc.ram_empty_i_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \gen_pntr_flags_cc.ram_empty_i_i_7 
       (.I0(Q[9]),
        .I1(\gen_pntr_flags_cc.ram_empty_i_i_2_0 [9]),
        .I2(\gen_pntr_flags_cc.ram_empty_i_i_2_0 [11]),
        .I3(Q[11]),
        .I4(\gen_pntr_flags_cc.ram_empty_i_i_2_0 [10]),
        .I5(Q[10]),
        .O(\gen_pntr_flags_cc.ram_empty_i_i_7_n_0 ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY8 \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13]_i_1 
       (.CI(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13]_i_1_CO_UNCONNECTED [7:5],\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13]_i_1_n_3 ,\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13]_i_1_n_4 ,\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13]_i_1_n_5 ,\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13]_i_1_n_6 ,\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,Q[12:8]}),
        .O({\NLW_gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13]_i_1_O_UNCONNECTED [7:6],D[13:8]}),
        .S({1'b0,1'b0,\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13] }));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY8 \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_i_1 
       (.CI(Q[0]),
        .CI_TOP(1'b0),
        .CO({\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_i_1_n_0 ,\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_i_1_n_1 ,\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_i_1_n_2 ,\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_i_1_n_3 ,\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_i_1_n_4 ,\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_i_1_n_5 ,\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_i_1_n_6 ,\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_i_1_n_7 }),
        .DI({Q[7:1],DI}),
        .O(D[7:0]),
        .S(S));
  LUT2 #(
    .INIT(4'h2)) 
    \grdc.rd_data_count_i[14]_i_3 
       (.I0(Q[12]),
        .I1(\grdc.rd_data_count_i_reg[14]_0 [11]),
        .O(\grdc.rd_data_count_i[14]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \grdc.rd_data_count_i[14]_i_4 
       (.I0(Q[11]),
        .I1(\grdc.rd_data_count_i_reg[14]_0 [10]),
        .O(\grdc.rd_data_count_i[14]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \grdc.rd_data_count_i[14]_i_5 
       (.I0(Q[10]),
        .I1(\grdc.rd_data_count_i_reg[14]_0 [9]),
        .O(\grdc.rd_data_count_i[14]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \grdc.rd_data_count_i[14]_i_6 
       (.I0(Q[9]),
        .I1(\grdc.rd_data_count_i_reg[14]_0 [8]),
        .O(\grdc.rd_data_count_i[14]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \grdc.rd_data_count_i[14]_i_7 
       (.I0(Q[8]),
        .I1(\grdc.rd_data_count_i_reg[14]_0 [7]),
        .O(\grdc.rd_data_count_i[14]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \grdc.rd_data_count_i[14]_i_8 
       (.I0(Q[7]),
        .I1(\grdc.rd_data_count_i_reg[14]_0 [6]),
        .O(\grdc.rd_data_count_i[14]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h718E8E71)) 
    \grdc.rd_data_count_i[7]_i_14 
       (.I0(Q[1]),
        .I1(\grdc.rd_data_count_i_reg[7]_1 ),
        .I2(\grdc.rd_data_count_i_reg[14]_0 [0]),
        .I3(\grdc.rd_data_count_i_reg[14]_0 [1]),
        .I4(Q[2]),
        .O(\grdc.rd_data_count_i[7]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \grdc.rd_data_count_i[7]_i_2 
       (.I0(Q[6]),
        .I1(\grdc.rd_data_count_i_reg[14]_0 [5]),
        .O(\grdc.rd_data_count_i[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \grdc.rd_data_count_i[7]_i_3 
       (.I0(Q[5]),
        .I1(\grdc.rd_data_count_i_reg[14]_0 [4]),
        .O(\grdc.rd_data_count_i[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \grdc.rd_data_count_i[7]_i_4 
       (.I0(Q[4]),
        .I1(\grdc.rd_data_count_i_reg[14]_0 [3]),
        .O(\grdc.rd_data_count_i[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \grdc.rd_data_count_i[7]_i_5 
       (.I0(Q[3]),
        .I1(\grdc.rd_data_count_i_reg[14]_0 [2]),
        .O(\grdc.rd_data_count_i[7]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \grdc.rd_data_count_i[7]_i_6 
       (.I0(Q[2]),
        .I1(\grdc.rd_data_count_i_reg[14]_0 [1]),
        .O(\grdc.rd_data_count_i[7]_i_6_n_0 ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY8 \grdc.rd_data_count_i_reg[14]_i_2 
       (.CI(\grdc.rd_data_count_i_reg[7]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_grdc.rd_data_count_i_reg[14]_i_2_CO_UNCONNECTED [7:6],\grdc.rd_data_count_i_reg[14]_i_2_n_2 ,\grdc.rd_data_count_i_reg[14]_i_2_n_3 ,\grdc.rd_data_count_i_reg[14]_i_2_n_4 ,\grdc.rd_data_count_i_reg[14]_i_2_n_5 ,\grdc.rd_data_count_i_reg[14]_i_2_n_6 ,\grdc.rd_data_count_i_reg[14]_i_2_n_7 }),
        .DI({1'b0,1'b0,\grdc.rd_data_count_i[14]_i_3_n_0 ,\grdc.rd_data_count_i[14]_i_4_n_0 ,\grdc.rd_data_count_i[14]_i_5_n_0 ,\grdc.rd_data_count_i[14]_i_6_n_0 ,\grdc.rd_data_count_i[14]_i_7_n_0 ,\grdc.rd_data_count_i[14]_i_8_n_0 }),
        .O({\NLW_grdc.rd_data_count_i_reg[14]_i_2_O_UNCONNECTED [7],\count_value_i_reg[0]_0 [14:8]}),
        .S({1'b0,\grdc.rd_data_count_i_reg[14] }));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY8 \grdc.rd_data_count_i_reg[7]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\grdc.rd_data_count_i_reg[7]_i_1_n_0 ,\grdc.rd_data_count_i_reg[7]_i_1_n_1 ,\grdc.rd_data_count_i_reg[7]_i_1_n_2 ,\grdc.rd_data_count_i_reg[7]_i_1_n_3 ,\grdc.rd_data_count_i_reg[7]_i_1_n_4 ,\grdc.rd_data_count_i_reg[7]_i_1_n_5 ,\grdc.rd_data_count_i_reg[7]_i_1_n_6 ,\grdc.rd_data_count_i_reg[7]_i_1_n_7 }),
        .DI({\grdc.rd_data_count_i[7]_i_2_n_0 ,\grdc.rd_data_count_i[7]_i_3_n_0 ,\grdc.rd_data_count_i[7]_i_4_n_0 ,\grdc.rd_data_count_i[7]_i_5_n_0 ,\grdc.rd_data_count_i[7]_i_6_n_0 ,\grdc.rd_data_count_i_reg[7] ,Q[0]}),
        .O(\count_value_i_reg[0]_0 [7:0]),
        .S({\grdc.rd_data_count_i_reg[7]_0 [6:2],\grdc.rd_data_count_i[7]_i_14_n_0 ,\grdc.rd_data_count_i_reg[7]_0 [1:0]}));
endmodule

(* ORIG_REF_NAME = "xpm_counter_updn" *) 
module axis_data_fifo_0_xpm_counter_updn__parameterized3
   (Q,
    \count_value_i_reg[0]_0 ,
    \count_value_i_reg[1]_0 ,
    rd_en,
    ram_empty_i,
    \count_value_i_reg[1]_1 ,
    wr_clk);
  output [13:0]Q;
  input \count_value_i_reg[0]_0 ;
  input [1:0]\count_value_i_reg[1]_0 ;
  input rd_en;
  input ram_empty_i;
  input [0:0]\count_value_i_reg[1]_1 ;
  input wr_clk;

  wire [13:0]Q;
  wire \count_value_i[0]_i_1__3_n_0 ;
  wire \count_value_i[10]_i_1__3_n_0 ;
  wire \count_value_i[11]_i_1__3_n_0 ;
  wire \count_value_i[11]_i_2__3_n_0 ;
  wire \count_value_i[12]_i_1__3_n_0 ;
  wire \count_value_i[13]_i_1__3_n_0 ;
  wire \count_value_i[13]_i_2__1_n_0 ;
  wire \count_value_i[1]_i_1__3_n_0 ;
  wire \count_value_i[2]_i_1__3_n_0 ;
  wire \count_value_i[3]_i_1__3_n_0 ;
  wire \count_value_i[4]_i_1__3_n_0 ;
  wire \count_value_i[5]_i_1__3_n_0 ;
  wire \count_value_i[6]_i_1__3_n_0 ;
  wire \count_value_i[6]_i_2__3_n_0 ;
  wire \count_value_i[7]_i_1__3_n_0 ;
  wire \count_value_i[8]_i_1__3_n_0 ;
  wire \count_value_i[9]_i_1__3_n_0 ;
  wire \count_value_i[9]_i_2__3_n_0 ;
  wire \count_value_i_reg[0]_0 ;
  wire [1:0]\count_value_i_reg[1]_0 ;
  wire [0:0]\count_value_i_reg[1]_1 ;
  wire ram_empty_i;
  wire rd_en;
  wire wr_clk;

  LUT4 #(
    .INIT(16'h10EF)) 
    \count_value_i[0]_i_1__3 
       (.I0(rd_en),
        .I1(\count_value_i_reg[1]_0 [0]),
        .I2(\count_value_i_reg[1]_0 [1]),
        .I3(Q[0]),
        .O(\count_value_i[0]_i_1__3_n_0 ));
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[10]_i_1__3 
       (.I0(Q[8]),
        .I1(\count_value_i[11]_i_2__3_n_0 ),
        .I2(Q[7]),
        .I3(Q[9]),
        .I4(Q[10]),
        .O(\count_value_i[10]_i_1__3_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \count_value_i[11]_i_1__3 
       (.I0(Q[9]),
        .I1(Q[7]),
        .I2(\count_value_i[11]_i_2__3_n_0 ),
        .I3(Q[8]),
        .I4(Q[10]),
        .I5(Q[11]),
        .O(\count_value_i[11]_i_1__3_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \count_value_i[11]_i_2__3 
       (.I0(Q[6]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(\count_value_i[6]_i_2__3_n_0 ),
        .I4(Q[3]),
        .I5(Q[5]),
        .O(\count_value_i[11]_i_2__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \count_value_i[12]_i_1__3 
       (.I0(Q[10]),
        .I1(\count_value_i[13]_i_2__1_n_0 ),
        .I2(Q[11]),
        .I3(Q[12]),
        .O(\count_value_i[12]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[13]_i_1__3 
       (.I0(Q[11]),
        .I1(\count_value_i[13]_i_2__1_n_0 ),
        .I2(Q[10]),
        .I3(Q[12]),
        .I4(Q[13]),
        .O(\count_value_i[13]_i_1__3_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \count_value_i[13]_i_2__1 
       (.I0(Q[9]),
        .I1(Q[7]),
        .I2(Q[5]),
        .I3(\count_value_i[9]_i_2__3_n_0 ),
        .I4(Q[6]),
        .I5(Q[8]),
        .O(\count_value_i[13]_i_2__1_n_0 ));
  LUT5 #(
    .INIT(32'h02FFFD00)) 
    \count_value_i[1]_i_1__3 
       (.I0(\count_value_i_reg[1]_0 [1]),
        .I1(\count_value_i_reg[1]_0 [0]),
        .I2(rd_en),
        .I3(Q[0]),
        .I4(Q[1]),
        .O(\count_value_i[1]_i_1__3_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \count_value_i[2]_i_1__3 
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(Q[2]),
        .O(\count_value_i[2]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \count_value_i[3]_i_1__3 
       (.I0(Q[1]),
        .I1(Q[0]),
        .I2(Q[2]),
        .I3(Q[3]),
        .O(\count_value_i[3]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[4]_i_1__3 
       (.I0(Q[2]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(Q[3]),
        .I4(Q[4]),
        .O(\count_value_i[4]_i_1__3_n_0 ));
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[5]_i_1__3 
       (.I0(Q[3]),
        .I1(\count_value_i[6]_i_2__3_n_0 ),
        .I2(Q[2]),
        .I3(Q[4]),
        .I4(Q[5]),
        .O(\count_value_i[5]_i_1__3_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \count_value_i[6]_i_1__3 
       (.I0(Q[4]),
        .I1(Q[2]),
        .I2(\count_value_i[6]_i_2__3_n_0 ),
        .I3(Q[3]),
        .I4(Q[5]),
        .I5(Q[6]),
        .O(\count_value_i[6]_i_1__3_n_0 ));
  LUT6 #(
    .INIT(64'h0000AAA200000000)) 
    \count_value_i[6]_i_2__3 
       (.I0(Q[1]),
        .I1(\count_value_i_reg[1]_0 [1]),
        .I2(\count_value_i_reg[1]_0 [0]),
        .I3(rd_en),
        .I4(ram_empty_i),
        .I5(Q[0]),
        .O(\count_value_i[6]_i_2__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \count_value_i[7]_i_1__3 
       (.I0(Q[5]),
        .I1(\count_value_i[9]_i_2__3_n_0 ),
        .I2(Q[6]),
        .I3(Q[7]),
        .O(\count_value_i[7]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[8]_i_1__3 
       (.I0(Q[6]),
        .I1(\count_value_i[9]_i_2__3_n_0 ),
        .I2(Q[5]),
        .I3(Q[7]),
        .I4(Q[8]),
        .O(\count_value_i[8]_i_1__3_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \count_value_i[9]_i_1__3 
       (.I0(Q[7]),
        .I1(Q[5]),
        .I2(\count_value_i[9]_i_2__3_n_0 ),
        .I3(Q[6]),
        .I4(Q[8]),
        .I5(Q[9]),
        .O(\count_value_i[9]_i_1__3_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \count_value_i[9]_i_2__3 
       (.I0(Q[4]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(\count_value_i_reg[0]_0 ),
        .I4(Q[1]),
        .I5(Q[3]),
        .O(\count_value_i[9]_i_2__3_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \count_value_i_reg[0] 
       (.C(wr_clk),
        .CE(\count_value_i_reg[0]_0 ),
        .D(\count_value_i[0]_i_1__3_n_0 ),
        .Q(Q[0]),
        .S(\count_value_i_reg[1]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[10] 
       (.C(wr_clk),
        .CE(\count_value_i_reg[0]_0 ),
        .D(\count_value_i[10]_i_1__3_n_0 ),
        .Q(Q[10]),
        .R(\count_value_i_reg[1]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[11] 
       (.C(wr_clk),
        .CE(\count_value_i_reg[0]_0 ),
        .D(\count_value_i[11]_i_1__3_n_0 ),
        .Q(Q[11]),
        .R(\count_value_i_reg[1]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[12] 
       (.C(wr_clk),
        .CE(\count_value_i_reg[0]_0 ),
        .D(\count_value_i[12]_i_1__3_n_0 ),
        .Q(Q[12]),
        .R(\count_value_i_reg[1]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[13] 
       (.C(wr_clk),
        .CE(\count_value_i_reg[0]_0 ),
        .D(\count_value_i[13]_i_1__3_n_0 ),
        .Q(Q[13]),
        .R(\count_value_i_reg[1]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[1] 
       (.C(wr_clk),
        .CE(\count_value_i_reg[0]_0 ),
        .D(\count_value_i[1]_i_1__3_n_0 ),
        .Q(Q[1]),
        .R(\count_value_i_reg[1]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[2] 
       (.C(wr_clk),
        .CE(\count_value_i_reg[0]_0 ),
        .D(\count_value_i[2]_i_1__3_n_0 ),
        .Q(Q[2]),
        .R(\count_value_i_reg[1]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[3] 
       (.C(wr_clk),
        .CE(\count_value_i_reg[0]_0 ),
        .D(\count_value_i[3]_i_1__3_n_0 ),
        .Q(Q[3]),
        .R(\count_value_i_reg[1]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[4] 
       (.C(wr_clk),
        .CE(\count_value_i_reg[0]_0 ),
        .D(\count_value_i[4]_i_1__3_n_0 ),
        .Q(Q[4]),
        .R(\count_value_i_reg[1]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[5] 
       (.C(wr_clk),
        .CE(\count_value_i_reg[0]_0 ),
        .D(\count_value_i[5]_i_1__3_n_0 ),
        .Q(Q[5]),
        .R(\count_value_i_reg[1]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[6] 
       (.C(wr_clk),
        .CE(\count_value_i_reg[0]_0 ),
        .D(\count_value_i[6]_i_1__3_n_0 ),
        .Q(Q[6]),
        .R(\count_value_i_reg[1]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[7] 
       (.C(wr_clk),
        .CE(\count_value_i_reg[0]_0 ),
        .D(\count_value_i[7]_i_1__3_n_0 ),
        .Q(Q[7]),
        .R(\count_value_i_reg[1]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[8] 
       (.C(wr_clk),
        .CE(\count_value_i_reg[0]_0 ),
        .D(\count_value_i[8]_i_1__3_n_0 ),
        .Q(Q[8]),
        .R(\count_value_i_reg[1]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[9] 
       (.C(wr_clk),
        .CE(\count_value_i_reg[0]_0 ),
        .D(\count_value_i[9]_i_1__3_n_0 ),
        .Q(Q[9]),
        .R(\count_value_i_reg[1]_1 ));
endmodule

(* ORIG_REF_NAME = "xpm_counter_updn" *) 
module axis_data_fifo_0_xpm_counter_updn__parameterized3_1
   (Q,
    ram_wr_en_i,
    wr_en,
    \count_value_i_reg[5]_0 ,
    \count_value_i_reg[1]_0 ,
    rst_d1,
    wr_clk);
  output [13:0]Q;
  input ram_wr_en_i;
  input wr_en;
  input \count_value_i_reg[5]_0 ;
  input [0:0]\count_value_i_reg[1]_0 ;
  input rst_d1;
  input wr_clk;

  wire [13:0]Q;
  wire \count_value_i[0]_i_1__0_n_0 ;
  wire \count_value_i[10]_i_1__1_n_0 ;
  wire \count_value_i[11]_i_1__1_n_0 ;
  wire \count_value_i[11]_i_2__1_n_0 ;
  wire \count_value_i[12]_i_1__1_n_0 ;
  wire \count_value_i[13]_i_1__1_n_0 ;
  wire \count_value_i[13]_i_2__0_n_0 ;
  wire \count_value_i[1]_i_1__0_n_0 ;
  wire \count_value_i[2]_i_1__0_n_0 ;
  wire \count_value_i[3]_i_1__0_n_0 ;
  wire \count_value_i[4]_i_1__0_n_0 ;
  wire \count_value_i[5]_i_1__1_n_0 ;
  wire \count_value_i[6]_i_1__1_n_0 ;
  wire \count_value_i[6]_i_2__1_n_0 ;
  wire \count_value_i[7]_i_1__1_n_0 ;
  wire \count_value_i[8]_i_1__1_n_0 ;
  wire \count_value_i[9]_i_1__1_n_0 ;
  wire \count_value_i[9]_i_2__1_n_0 ;
  wire [0:0]\count_value_i_reg[1]_0 ;
  wire \count_value_i_reg[5]_0 ;
  wire ram_wr_en_i;
  wire rst_d1;
  wire wr_clk;
  wire wr_en;

  LUT1 #(
    .INIT(2'h1)) 
    \count_value_i[0]_i_1__0 
       (.I0(Q[0]),
        .O(\count_value_i[0]_i_1__0_n_0 ));
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[10]_i_1__1 
       (.I0(Q[8]),
        .I1(\count_value_i[11]_i_2__1_n_0 ),
        .I2(Q[7]),
        .I3(Q[9]),
        .I4(Q[10]),
        .O(\count_value_i[10]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \count_value_i[11]_i_1__1 
       (.I0(Q[9]),
        .I1(Q[7]),
        .I2(\count_value_i[11]_i_2__1_n_0 ),
        .I3(Q[8]),
        .I4(Q[10]),
        .I5(Q[11]),
        .O(\count_value_i[11]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \count_value_i[11]_i_2__1 
       (.I0(Q[6]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(\count_value_i[6]_i_2__1_n_0 ),
        .I4(Q[3]),
        .I5(Q[5]),
        .O(\count_value_i[11]_i_2__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \count_value_i[12]_i_1__1 
       (.I0(Q[10]),
        .I1(\count_value_i[13]_i_2__0_n_0 ),
        .I2(Q[11]),
        .I3(Q[12]),
        .O(\count_value_i[12]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[13]_i_1__1 
       (.I0(Q[11]),
        .I1(\count_value_i[13]_i_2__0_n_0 ),
        .I2(Q[10]),
        .I3(Q[12]),
        .I4(Q[13]),
        .O(\count_value_i[13]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \count_value_i[13]_i_2__0 
       (.I0(Q[9]),
        .I1(Q[7]),
        .I2(Q[5]),
        .I3(\count_value_i[9]_i_2__1_n_0 ),
        .I4(Q[6]),
        .I5(Q[8]),
        .O(\count_value_i[13]_i_2__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \count_value_i[1]_i_1__0 
       (.I0(Q[0]),
        .I1(Q[1]),
        .O(\count_value_i[1]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \count_value_i[2]_i_1__0 
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(Q[2]),
        .O(\count_value_i[2]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \count_value_i[3]_i_1__0 
       (.I0(Q[1]),
        .I1(Q[0]),
        .I2(Q[2]),
        .I3(Q[3]),
        .O(\count_value_i[3]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[4]_i_1__0 
       (.I0(Q[2]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(Q[3]),
        .I4(Q[4]),
        .O(\count_value_i[4]_i_1__0_n_0 ));
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[5]_i_1__1 
       (.I0(Q[3]),
        .I1(\count_value_i[6]_i_2__1_n_0 ),
        .I2(Q[2]),
        .I3(Q[4]),
        .I4(Q[5]),
        .O(\count_value_i[5]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \count_value_i[6]_i_1__1 
       (.I0(Q[4]),
        .I1(Q[2]),
        .I2(\count_value_i[6]_i_2__1_n_0 ),
        .I3(Q[3]),
        .I4(Q[5]),
        .I5(Q[6]),
        .O(\count_value_i[6]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000800000000)) 
    \count_value_i[6]_i_2__1 
       (.I0(Q[1]),
        .I1(wr_en),
        .I2(\count_value_i_reg[5]_0 ),
        .I3(\count_value_i_reg[1]_0 ),
        .I4(rst_d1),
        .I5(Q[0]),
        .O(\count_value_i[6]_i_2__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \count_value_i[7]_i_1__1 
       (.I0(Q[5]),
        .I1(\count_value_i[9]_i_2__1_n_0 ),
        .I2(Q[6]),
        .I3(Q[7]),
        .O(\count_value_i[7]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count_value_i[8]_i_1__1 
       (.I0(Q[6]),
        .I1(\count_value_i[9]_i_2__1_n_0 ),
        .I2(Q[5]),
        .I3(Q[7]),
        .I4(Q[8]),
        .O(\count_value_i[8]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \count_value_i[9]_i_1__1 
       (.I0(Q[7]),
        .I1(Q[5]),
        .I2(\count_value_i[9]_i_2__1_n_0 ),
        .I3(Q[6]),
        .I4(Q[8]),
        .I5(Q[9]),
        .O(\count_value_i[9]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \count_value_i[9]_i_2__1 
       (.I0(Q[4]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(ram_wr_en_i),
        .I4(Q[1]),
        .I5(Q[3]),
        .O(\count_value_i[9]_i_2__1_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \count_value_i_reg[0] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[0]_i_1__0_n_0 ),
        .Q(Q[0]),
        .S(\count_value_i_reg[1]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[10] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[10]_i_1__1_n_0 ),
        .Q(Q[10]),
        .R(\count_value_i_reg[1]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[11] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[11]_i_1__1_n_0 ),
        .Q(Q[11]),
        .R(\count_value_i_reg[1]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[12] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[12]_i_1__1_n_0 ),
        .Q(Q[12]),
        .R(\count_value_i_reg[1]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[13] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[13]_i_1__1_n_0 ),
        .Q(Q[13]),
        .R(\count_value_i_reg[1]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[1] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[1]_i_1__0_n_0 ),
        .Q(Q[1]),
        .R(\count_value_i_reg[1]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[2] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[2]_i_1__0_n_0 ),
        .Q(Q[2]),
        .R(\count_value_i_reg[1]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[3] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[3]_i_1__0_n_0 ),
        .Q(Q[3]),
        .R(\count_value_i_reg[1]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[4] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[4]_i_1__0_n_0 ),
        .Q(Q[4]),
        .R(\count_value_i_reg[1]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[5] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[5]_i_1__1_n_0 ),
        .Q(Q[5]),
        .R(\count_value_i_reg[1]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[6] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[6]_i_1__1_n_0 ),
        .Q(Q[6]),
        .R(\count_value_i_reg[1]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[7] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[7]_i_1__1_n_0 ),
        .Q(Q[7]),
        .R(\count_value_i_reg[1]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[8] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[8]_i_1__1_n_0 ),
        .Q(Q[8]),
        .R(\count_value_i_reg[1]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_value_i_reg[9] 
       (.C(wr_clk),
        .CE(ram_wr_en_i),
        .D(\count_value_i[9]_i_1__1_n_0 ),
        .Q(Q[9]),
        .R(\count_value_i_reg[1]_0 ));
endmodule

(* AXIS_DATA_WIDTH = "164" *) (* AXIS_FINAL_DATA_WIDTH = "164" *) (* CASCADE_HEIGHT = "0" *) 
(* CDC_SYNC_STAGES = "3" *) (* CLOCKING_MODE = "common_clock" *) (* ECC_MODE = "no_ecc" *) 
(* EN_ADV_FEATURE_AXIS = "16'b0001111000001000" *) (* EN_ADV_FEATURE_AXIS_INT = "16'b0001111000001000" *) (* EN_ALMOST_EMPTY_INT = "1'b1" *) 
(* EN_ALMOST_FULL_INT = "1'b1" *) (* EN_DATA_VALID_INT = "1'b1" *) (* FIFO_DEPTH = "16384" *) 
(* FIFO_MEMORY_TYPE = "ultra" *) (* LOG_DEPTH_AXIS = "14" *) (* ORIG_REF_NAME = "xpm_fifo_axis" *) 
(* PACKET_FIFO = "true" *) (* PKT_SIZE_LT8 = "1'b0" *) (* PROG_EMPTY_THRESH = "5" *) 
(* PROG_FULL_THRESH = "11" *) (* P_COMMON_CLOCK = "1" *) (* P_ECC_MODE = "0" *) 
(* P_FIFO_MEMORY_TYPE = "3" *) (* P_PKT_MODE = "1" *) (* RD_DATA_COUNT_WIDTH = "15" *) 
(* RELATED_CLOCKS = "0" *) (* SIM_ASSERT_CHK = "0" *) (* TDATA_OFFSET = "128" *) 
(* TDATA_WIDTH = "128" *) (* TDEST_OFFSET = "162" *) (* TDEST_WIDTH = "1" *) 
(* TID_OFFSET = "161" *) (* TID_WIDTH = "1" *) (* TKEEP_OFFSET = "160" *) 
(* TSTRB_OFFSET = "144" *) (* TUSER_MAX_WIDTH = "3933" *) (* TUSER_OFFSET = "163" *) 
(* TUSER_WIDTH = "1" *) (* USE_ADV_FEATURES = "826617912" *) (* USE_ADV_FEATURES_INT = "826617912" *) 
(* WR_DATA_COUNT_WIDTH = "15" *) (* XPM_MODULE = "TRUE" *) 
module axis_data_fifo_0_xpm_fifo_axis
   (s_aresetn,
    s_aclk,
    m_aclk,
    s_axis_tvalid,
    s_axis_tready,
    s_axis_tdata,
    s_axis_tstrb,
    s_axis_tkeep,
    s_axis_tlast,
    s_axis_tid,
    s_axis_tdest,
    s_axis_tuser,
    m_axis_tvalid,
    m_axis_tready,
    m_axis_tdata,
    m_axis_tstrb,
    m_axis_tkeep,
    m_axis_tlast,
    m_axis_tid,
    m_axis_tdest,
    m_axis_tuser,
    prog_full_axis,
    wr_data_count_axis,
    almost_full_axis,
    prog_empty_axis,
    rd_data_count_axis,
    almost_empty_axis,
    injectsbiterr_axis,
    injectdbiterr_axis,
    sbiterr_axis,
    dbiterr_axis);
  input s_aresetn;
  input s_aclk;
  input m_aclk;
  input s_axis_tvalid;
  output s_axis_tready;
  input [127:0]s_axis_tdata;
  input [15:0]s_axis_tstrb;
  input [15:0]s_axis_tkeep;
  input s_axis_tlast;
  input [0:0]s_axis_tid;
  input [0:0]s_axis_tdest;
  input [0:0]s_axis_tuser;
  output m_axis_tvalid;
  input m_axis_tready;
  output [127:0]m_axis_tdata;
  output [15:0]m_axis_tstrb;
  output [15:0]m_axis_tkeep;
  output m_axis_tlast;
  output [0:0]m_axis_tid;
  output [0:0]m_axis_tdest;
  output [0:0]m_axis_tuser;
  output prog_full_axis;
  output [14:0]wr_data_count_axis;
  output almost_full_axis;
  output prog_empty_axis;
  output [14:0]rd_data_count_axis;
  output almost_empty_axis;
  input injectsbiterr_axis;
  input injectdbiterr_axis;
  output sbiterr_axis;
  output dbiterr_axis;

  wire \<const0> ;
  wire almost_empty_axis;
  wire almost_full_axis;
  wire axis_pkt_read;
  wire axis_rd_eop1;
  wire axis_wr_eop_d1;
  wire data_valid_axis;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_10_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_3_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_4_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_5_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_6_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_7_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_8_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_9_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_2_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_3_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_4_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_5_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_6_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_7_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_8_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_9_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_2_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_3_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_4_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_5_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_6_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_7_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_8_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_9_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_2_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_3_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_4_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_5_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_6_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_7_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_8_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_9_n_0 ;
  wire [31:0]\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_1 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_10 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_11 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_12 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_13 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_14 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_15 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_2 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_3 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_4 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_5 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_6 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_7 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_8 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_9 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_1 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_10 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_11 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_12 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_13 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_14 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_15 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_2 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_3 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_4 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_5 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_6 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_7 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_8 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_9 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_1 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_10 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_11 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_12 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_13 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_14 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_15 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_2 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_3 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_4 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_5 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_6 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_7 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_8 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_9 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_1 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_10 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_11 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_12 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_13 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_14 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_15 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_2 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_3 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_4 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_5 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_6 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_7 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_8 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_9 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_10_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_11_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_12_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_13_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_14_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_15_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_16_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_17_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_18_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_19_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_1_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_20_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_21_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_22_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_24_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_25_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_26_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_27_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_28_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_29_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_30_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_31_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_32_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_33_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_34_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_35_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_36_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_37_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_38_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_39_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_3_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_40_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_41_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_42_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_43_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_5_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_6_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_7_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_8_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_i_9_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2_n_1 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2_n_2 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2_n_3 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2_n_4 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2_n_5 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2_n_6 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2_n_7 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4_n_0 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4_n_1 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4_n_2 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4_n_3 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4_n_4 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4_n_5 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4_n_6 ;
  wire \gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4_n_7 ;
  wire \gaxis_pkt_fifo_cc.axis_wr_eop_d1_i_1_n_0 ;
  wire \gaxis_rst_sync.xpm_cdc_sync_rst_inst_i_1_n_0 ;
  wire [127:0]m_axis_tdata;
  wire m_axis_tlast;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire p_3_in;
  wire prog_empty_axis;
  wire [14:0]rd_data_count_axis;
  wire rst_axis;
  wire s_aclk;
  wire s_aresetn;
  wire [127:0]s_axis_tdata;
  wire s_axis_tlast;
  wire s_axis_tready;
  wire s_axis_tvalid;
  wire [7:7]\NLW_gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_CO_UNCONNECTED ;
  wire [7:0]\NLW_gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2_O_UNCONNECTED ;
  wire [7:0]\NLW_gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4_O_UNCONNECTED ;
  wire NLW_xpm_fifo_base_inst_dbiterr_UNCONNECTED;
  wire NLW_xpm_fifo_base_inst_empty_UNCONNECTED;
  wire NLW_xpm_fifo_base_inst_full_UNCONNECTED;
  wire NLW_xpm_fifo_base_inst_overflow_UNCONNECTED;
  wire NLW_xpm_fifo_base_inst_prog_full_UNCONNECTED;
  wire NLW_xpm_fifo_base_inst_rd_rst_busy_UNCONNECTED;
  wire NLW_xpm_fifo_base_inst_sbiterr_UNCONNECTED;
  wire NLW_xpm_fifo_base_inst_underflow_UNCONNECTED;
  wire NLW_xpm_fifo_base_inst_wr_ack_UNCONNECTED;
  wire NLW_xpm_fifo_base_inst_wr_rst_busy_UNCONNECTED;
  wire [162:128]NLW_xpm_fifo_base_inst_dout_UNCONNECTED;
  wire [14:0]NLW_xpm_fifo_base_inst_wr_data_count_UNCONNECTED;

  assign dbiterr_axis = \<const0> ;
  assign m_axis_tdest[0] = \<const0> ;
  assign m_axis_tid[0] = \<const0> ;
  assign m_axis_tkeep[15] = \<const0> ;
  assign m_axis_tkeep[14] = \<const0> ;
  assign m_axis_tkeep[13] = \<const0> ;
  assign m_axis_tkeep[12] = \<const0> ;
  assign m_axis_tkeep[11] = \<const0> ;
  assign m_axis_tkeep[10] = \<const0> ;
  assign m_axis_tkeep[9] = \<const0> ;
  assign m_axis_tkeep[8] = \<const0> ;
  assign m_axis_tkeep[7] = \<const0> ;
  assign m_axis_tkeep[6] = \<const0> ;
  assign m_axis_tkeep[5] = \<const0> ;
  assign m_axis_tkeep[4] = \<const0> ;
  assign m_axis_tkeep[3] = \<const0> ;
  assign m_axis_tkeep[2] = \<const0> ;
  assign m_axis_tkeep[1] = \<const0> ;
  assign m_axis_tkeep[0] = \<const0> ;
  assign m_axis_tstrb[15] = \<const0> ;
  assign m_axis_tstrb[14] = \<const0> ;
  assign m_axis_tstrb[13] = \<const0> ;
  assign m_axis_tstrb[12] = \<const0> ;
  assign m_axis_tstrb[11] = \<const0> ;
  assign m_axis_tstrb[10] = \<const0> ;
  assign m_axis_tstrb[9] = \<const0> ;
  assign m_axis_tstrb[8] = \<const0> ;
  assign m_axis_tstrb[7] = \<const0> ;
  assign m_axis_tstrb[6] = \<const0> ;
  assign m_axis_tstrb[5] = \<const0> ;
  assign m_axis_tstrb[4] = \<const0> ;
  assign m_axis_tstrb[3] = \<const0> ;
  assign m_axis_tstrb[2] = \<const0> ;
  assign m_axis_tstrb[1] = \<const0> ;
  assign m_axis_tstrb[0] = \<const0> ;
  assign m_axis_tuser[0] = \<const0> ;
  assign prog_full_axis = \<const0> ;
  assign sbiterr_axis = \<const0> ;
  assign wr_data_count_axis[14] = \<const0> ;
  assign wr_data_count_axis[13] = \<const0> ;
  assign wr_data_count_axis[12] = \<const0> ;
  assign wr_data_count_axis[11] = \<const0> ;
  assign wr_data_count_axis[10] = \<const0> ;
  assign wr_data_count_axis[9] = \<const0> ;
  assign wr_data_count_axis[8] = \<const0> ;
  assign wr_data_count_axis[7] = \<const0> ;
  assign wr_data_count_axis[6] = \<const0> ;
  assign wr_data_count_axis[5] = \<const0> ;
  assign wr_data_count_axis[4] = \<const0> ;
  assign wr_data_count_axis[3] = \<const0> ;
  assign wr_data_count_axis[2] = \<const0> ;
  assign wr_data_count_axis[1] = \<const0> ;
  assign wr_data_count_axis[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1 
       (.I0(axis_wr_eop_d1),
        .I1(m_axis_tready),
        .I2(data_valid_axis),
        .I3(m_axis_tlast),
        .I4(axis_pkt_read),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_10 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [0]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_3 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [7]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_4 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [6]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_5 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [5]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_6 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [4]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_7 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [3]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_8 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [2]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_9 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [1]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_2 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [23]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_3 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [22]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_4 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [21]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_5 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [20]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_6 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [19]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_7 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [18]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_8 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [17]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_9 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [16]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_2 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [31]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_3 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [30]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_4 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [29]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_5 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [28]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_6 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [27]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_7 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [26]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_8 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [25]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_9 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [24]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_2 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [15]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_3 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [14]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_4 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [13]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_5 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [12]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_6 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [11]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_7 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [10]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_8 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [9]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF00008000FFFF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_9 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .I4(axis_wr_eop_d1),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [8]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_9_n_0 ));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_15 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [0]),
        .R(rst_axis));
  CARRY8 \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_1 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_2 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_3 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_4 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_5 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_6 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_7 }),
        .DI({\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [7:1],1'b1}),
        .O({\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_8 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_9 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_10 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_11 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_12 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_13 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_14 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_15 }),
        .S({\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_3_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_4_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_5_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_6_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_7_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_8_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_9_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_10_n_0 }));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[10] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_13 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [10]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[11] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_12 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [11]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[12] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_11 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [12]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[13] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_10 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [13]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[14] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_9 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [14]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[15] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_8 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [15]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_15 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [16]),
        .R(rst_axis));
  CARRY8 \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1 
       (.CI(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_1 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_2 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_3 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_4 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_5 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_6 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_7 }),
        .DI(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [23:16]),
        .O({\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_8 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_9 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_10 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_11 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_12 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_13 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_14 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_15 }),
        .S({\gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_2_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_3_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_4_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_5_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_6_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_7_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_8_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[16]_i_9_n_0 }));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[17] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_14 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [17]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[18] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_13 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [18]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[19] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_12 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [19]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[1] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_14 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [1]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[20] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_11 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [20]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[21] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_10 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [21]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[22] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_9 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [22]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[23] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_8 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [23]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_15 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [24]),
        .R(rst_axis));
  CARRY8 \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1 
       (.CI(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[16]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_CO_UNCONNECTED [7],\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_1 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_2 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_3 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_4 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_5 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_6 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_7 }),
        .DI({1'b0,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [30:24]}),
        .O({\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_8 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_9 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_10 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_11 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_12 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_13 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_14 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_15 }),
        .S({\gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_2_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_3_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_4_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_5_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_6_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_7_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_8_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[24]_i_9_n_0 }));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[25] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_14 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [25]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[26] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_13 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [26]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[27] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_12 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [27]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[28] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_11 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [28]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[29] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_10 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [29]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[2] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_13 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [2]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[30] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_9 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [30]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[31] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[24]_i_1_n_8 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [31]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[3] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_12 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [3]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[4] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_11 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [4]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[5] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_10 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [5]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[6] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_9 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [6]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[7] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_8 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [7]),
        .R(rst_axis));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_15 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [8]),
        .R(rst_axis));
  CARRY8 \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1 
       (.CI(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[0]_i_2_n_0 ),
        .CI_TOP(1'b0),
        .CO({\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_1 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_2 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_3 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_4 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_5 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_6 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_7 }),
        .DI(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [15:8]),
        .O({\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_8 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_9 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_10 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_11 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_12 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_13 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_14 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_15 }),
        .S({\gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_2_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_3_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_4_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_5_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_6_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_7_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_8_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_cnt[8]_i_9_n_0 }));
  FDRE \gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[9] 
       (.C(s_aclk),
        .CE(\gaxis_pkt_fifo_cc.axis_pkt_cnt[0]_i_1_n_0 ),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg[8]_i_1_n_14 ),
        .Q(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [9]),
        .R(rst_axis));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT5 #(
    .INIT(32'h0000FEEE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_1 
       (.I0(axis_pkt_read),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2_n_0 ),
        .I2(data_valid_axis),
        .I3(almost_full_axis),
        .I4(\gaxis_pkt_fifo_cc.axis_pkt_read_i_3_n_0 ),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_10 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [20]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [21]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_10_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_11 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [18]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [19]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_11_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_12 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [16]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [17]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_13 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [31]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [30]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_14 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [28]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [29]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_15 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [26]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [27]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_16 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [24]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [25]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_16_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_17 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [22]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [23]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_17_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_18 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [20]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [21]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_19 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [18]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [19]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_19_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_20 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [16]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [17]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_21 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_read_i_40_n_0 ),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [30]),
        .I2(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [31]),
        .I3(\gaxis_pkt_fifo_cc.axis_pkt_read_i_41_n_0 ),
        .I4(\gaxis_pkt_fifo_cc.axis_pkt_read_i_42_n_0 ),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_read_i_43_n_0 ),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_22 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [24]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [25]),
        .I2(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [26]),
        .I3(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [27]),
        .I4(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [28]),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [29]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_22_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_23 
       (.I0(m_axis_tready),
        .I1(data_valid_axis),
        .I2(m_axis_tlast),
        .I3(axis_pkt_read),
        .O(p_3_in));
  LUT2 #(
    .INIT(4'hE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_24 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [14]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [15]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_24_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_25 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [12]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [13]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_25_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_26 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [10]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [11]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_26_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_27 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [8]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [9]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_27_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_28 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [6]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [7]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_28_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_29 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [4]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [5]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_29_n_0 ));
  LUT5 #(
    .INIT(32'hAAABAAAA)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_3 
       (.I0(rst_axis),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_read_i_21_n_0 ),
        .I2(\gaxis_pkt_fifo_cc.axis_pkt_read_i_22_n_0 ),
        .I3(axis_wr_eop_d1),
        .I4(p_3_in),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_3_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_30 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [2]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [3]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_30_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_31 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [0]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [1]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_31_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_32 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [14]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [15]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_32_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_33 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [12]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [13]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_33_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_34 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [10]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [11]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_34_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_35 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [8]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [9]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_35_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_36 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [6]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [7]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_36_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_37 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [4]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [5]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_37_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_38 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [2]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [3]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_38_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_39 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [0]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [1]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_39_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFEF)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_40 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [1]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [2]),
        .I2(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [0]),
        .I3(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [3]),
        .I4(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [4]),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [5]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_40_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_41 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [12]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [13]),
        .I2(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [14]),
        .I3(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [15]),
        .I4(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [16]),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [17]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_41_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_42 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [18]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [19]),
        .I2(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [20]),
        .I3(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [21]),
        .I4(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [22]),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [23]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_42_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_43 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [6]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [7]),
        .I2(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [8]),
        .I3(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [9]),
        .I4(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [10]),
        .I5(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [11]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_43_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_5 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [30]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [31]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_5_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_6 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [28]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [29]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_6_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_7 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [26]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [27]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_7_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_8 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [24]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [25]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_8_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_i_9 
       (.I0(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [22]),
        .I1(\gaxis_pkt_fifo_cc.axis_pkt_cnt_reg [23]),
        .O(\gaxis_pkt_fifo_cc.axis_pkt_read_i_9_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \gaxis_pkt_fifo_cc.axis_pkt_read_reg 
       (.C(s_aclk),
        .CE(1'b1),
        .D(\gaxis_pkt_fifo_cc.axis_pkt_read_i_1_n_0 ),
        .Q(axis_pkt_read),
        .R(1'b0));
  CARRY8 \gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2 
       (.CI(\gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4_n_0 ),
        .CI_TOP(1'b0),
        .CO({\gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2_n_1 ,\gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2_n_2 ,\gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2_n_3 ,\gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2_n_4 ,\gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2_n_5 ,\gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2_n_6 ,\gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2_n_7 }),
        .DI({\gaxis_pkt_fifo_cc.axis_pkt_read_i_5_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_6_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_7_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_8_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_9_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_10_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_11_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_12_n_0 }),
        .O(\NLW_gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_2_O_UNCONNECTED [7:0]),
        .S({\gaxis_pkt_fifo_cc.axis_pkt_read_i_13_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_14_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_15_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_16_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_17_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_18_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_19_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_20_n_0 }));
  CARRY8 \gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4_n_1 ,\gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4_n_2 ,\gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4_n_3 ,\gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4_n_4 ,\gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4_n_5 ,\gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4_n_6 ,\gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4_n_7 }),
        .DI({\gaxis_pkt_fifo_cc.axis_pkt_read_i_24_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_25_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_26_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_27_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_28_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_29_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_30_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_31_n_0 }),
        .O(\NLW_gaxis_pkt_fifo_cc.axis_pkt_read_reg_i_4_O_UNCONNECTED [7:0]),
        .S({\gaxis_pkt_fifo_cc.axis_pkt_read_i_32_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_33_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_34_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_35_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_36_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_37_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_38_n_0 ,\gaxis_pkt_fifo_cc.axis_pkt_read_i_39_n_0 }));
  LUT4 #(
    .INIT(16'h0080)) 
    \gaxis_pkt_fifo_cc.axis_wr_eop_d1_i_1 
       (.I0(s_axis_tlast),
        .I1(s_axis_tready),
        .I2(s_axis_tvalid),
        .I3(rst_axis),
        .O(\gaxis_pkt_fifo_cc.axis_wr_eop_d1_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \gaxis_pkt_fifo_cc.axis_wr_eop_d1_reg 
       (.C(s_aclk),
        .CE(1'b1),
        .D(\gaxis_pkt_fifo_cc.axis_wr_eop_d1_i_1_n_0 ),
        .Q(axis_wr_eop_d1),
        .R(1'b0));
  (* DEF_VAL = "1'b0" *) 
  (* DEST_SYNC_FF = "4" *) 
  (* INIT = "0" *) 
  (* INIT_SYNC_FF = "1" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* VERSION = "0" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  (* XPM_MODULE = "TRUE" *) 
  axis_data_fifo_0_xpm_cdc_sync_rst \gaxis_rst_sync.xpm_cdc_sync_rst_inst 
       (.dest_clk(s_aclk),
        .dest_rst(rst_axis),
        .src_rst(\gaxis_rst_sync.xpm_cdc_sync_rst_inst_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \gaxis_rst_sync.xpm_cdc_sync_rst_inst_i_1 
       (.I0(s_aresetn),
        .O(\gaxis_rst_sync.xpm_cdc_sync_rst_inst_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h8)) 
    m_axis_tvalid_INST_0
       (.I0(data_valid_axis),
        .I1(axis_pkt_read),
        .O(m_axis_tvalid));
  (* CASCADE_HEIGHT = "0" *) 
  (* CDC_DEST_SYNC_FF = "3" *) 
  (* COMMON_CLOCK = "1" *) 
  (* DOUT_RESET_VALUE = "" *) 
  (* ECC_MODE = "0" *) 
  (* ENABLE_ECC = "0" *) 
  (* EN_ADV_FEATURE = "16'b0001111000001000" *) 
  (* EN_AE = "1'b1" *) 
  (* EN_AF = "1'b1" *) 
  (* EN_DVLD = "1'b1" *) 
  (* EN_OF = "1'b0" *) 
  (* EN_PE = "1'b1" *) 
  (* EN_PF = "1'b0" *) 
  (* EN_RDC = "1'b1" *) 
  (* EN_UF = "1'b0" *) 
  (* EN_WACK = "1'b0" *) 
  (* EN_WDC = "1'b0" *) 
  (* FG_EQ_ASYM_DOUT = "1'b0" *) 
  (* FIFO_MEMORY_TYPE = "3" *) 
  (* FIFO_MEM_TYPE = "3" *) 
  (* FIFO_READ_DEPTH = "16384" *) 
  (* FIFO_READ_LATENCY = "0" *) 
  (* FIFO_SIZE = "2686976" *) 
  (* FIFO_WRITE_DEPTH = "16384" *) 
  (* FULL_RESET_VALUE = "1" *) 
  (* FULL_RST_VAL = "1'b1" *) 
  (* PE_THRESH_ADJ = "3" *) 
  (* PE_THRESH_MAX = "16379" *) 
  (* PE_THRESH_MIN = "5" *) 
  (* PF_THRESH_ADJ = "9" *) 
  (* PF_THRESH_MAX = "16379" *) 
  (* PF_THRESH_MIN = "5" *) 
  (* PROG_EMPTY_THRESH = "5" *) 
  (* PROG_FULL_THRESH = "11" *) 
  (* RD_DATA_COUNT_WIDTH = "15" *) 
  (* RD_DC_WIDTH_EXT = "15" *) 
  (* RD_LATENCY = "2" *) 
  (* RD_MODE = "1" *) 
  (* RD_PNTR_WIDTH = "14" *) 
  (* READ_DATA_WIDTH = "164" *) 
  (* READ_MODE = "1" *) 
  (* RELATED_CLOCKS = "0" *) 
  (* REMOVE_WR_RD_PROT_LOGIC = "0" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* USE_ADV_FEATURES = "826617912" *) 
  (* VERSION = "0" *) 
  (* WAKEUP_TIME = "0" *) 
  (* WIDTH_RATIO = "1" *) 
  (* WRITE_DATA_WIDTH = "164" *) 
  (* WR_DATA_COUNT_WIDTH = "15" *) 
  (* WR_DC_WIDTH_EXT = "15" *) 
  (* WR_DEPTH_LOG = "14" *) 
  (* WR_PNTR_WIDTH = "14" *) 
  (* WR_RD_RATIO = "0" *) 
  (* WR_WIDTH_LOG = "8" *) 
  (* XPM_MODULE = "TRUE" *) 
  (* both_stages_valid = "3" *) 
  (* invalid = "0" *) 
  (* stage1_valid = "2" *) 
  (* stage2_valid = "1" *) 
  axis_data_fifo_0_xpm_fifo_base xpm_fifo_base_inst
       (.almost_empty(almost_empty_axis),
        .almost_full(almost_full_axis),
        .data_valid(data_valid_axis),
        .dbiterr(NLW_xpm_fifo_base_inst_dbiterr_UNCONNECTED),
        .din({s_axis_tlast,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,s_axis_tdata}),
        .dout({m_axis_tlast,NLW_xpm_fifo_base_inst_dout_UNCONNECTED[162:128],m_axis_tdata}),
        .empty(NLW_xpm_fifo_base_inst_empty_UNCONNECTED),
        .full(NLW_xpm_fifo_base_inst_full_UNCONNECTED),
        .full_n(s_axis_tready),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .overflow(NLW_xpm_fifo_base_inst_overflow_UNCONNECTED),
        .prog_empty(prog_empty_axis),
        .prog_full(NLW_xpm_fifo_base_inst_prog_full_UNCONNECTED),
        .rd_clk(1'b0),
        .rd_data_count(rd_data_count_axis),
        .rd_en(axis_rd_eop1),
        .rd_rst_busy(NLW_xpm_fifo_base_inst_rd_rst_busy_UNCONNECTED),
        .rst(rst_axis),
        .sbiterr(NLW_xpm_fifo_base_inst_sbiterr_UNCONNECTED),
        .sleep(1'b0),
        .underflow(NLW_xpm_fifo_base_inst_underflow_UNCONNECTED),
        .wr_ack(NLW_xpm_fifo_base_inst_wr_ack_UNCONNECTED),
        .wr_clk(s_aclk),
        .wr_data_count(NLW_xpm_fifo_base_inst_wr_data_count_UNCONNECTED[14:0]),
        .wr_en(s_axis_tvalid),
        .wr_rst_busy(NLW_xpm_fifo_base_inst_wr_rst_busy_UNCONNECTED));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'h80)) 
    xpm_fifo_base_inst_i_1
       (.I0(axis_pkt_read),
        .I1(data_valid_axis),
        .I2(m_axis_tready),
        .O(axis_rd_eop1));
endmodule

(* CASCADE_HEIGHT = "0" *) (* CDC_DEST_SYNC_FF = "3" *) (* COMMON_CLOCK = "1" *) 
(* DOUT_RESET_VALUE = "" *) (* ECC_MODE = "0" *) (* ENABLE_ECC = "0" *) 
(* EN_ADV_FEATURE = "16'b0001111000001000" *) (* EN_AE = "1'b1" *) (* EN_AF = "1'b1" *) 
(* EN_DVLD = "1'b1" *) (* EN_OF = "1'b0" *) (* EN_PE = "1'b1" *) 
(* EN_PF = "1'b0" *) (* EN_RDC = "1'b1" *) (* EN_UF = "1'b0" *) 
(* EN_WACK = "1'b0" *) (* EN_WDC = "1'b0" *) (* FG_EQ_ASYM_DOUT = "1'b0" *) 
(* FIFO_MEMORY_TYPE = "3" *) (* FIFO_MEM_TYPE = "3" *) (* FIFO_READ_DEPTH = "16384" *) 
(* FIFO_READ_LATENCY = "0" *) (* FIFO_SIZE = "2686976" *) (* FIFO_WRITE_DEPTH = "16384" *) 
(* FULL_RESET_VALUE = "1" *) (* FULL_RST_VAL = "1'b1" *) (* ORIG_REF_NAME = "xpm_fifo_base" *) 
(* PE_THRESH_ADJ = "3" *) (* PE_THRESH_MAX = "16379" *) (* PE_THRESH_MIN = "5" *) 
(* PF_THRESH_ADJ = "9" *) (* PF_THRESH_MAX = "16379" *) (* PF_THRESH_MIN = "5" *) 
(* PROG_EMPTY_THRESH = "5" *) (* PROG_FULL_THRESH = "11" *) (* RD_DATA_COUNT_WIDTH = "15" *) 
(* RD_DC_WIDTH_EXT = "15" *) (* RD_LATENCY = "2" *) (* RD_MODE = "1" *) 
(* RD_PNTR_WIDTH = "14" *) (* READ_DATA_WIDTH = "164" *) (* READ_MODE = "1" *) 
(* RELATED_CLOCKS = "0" *) (* REMOVE_WR_RD_PROT_LOGIC = "0" *) (* SIM_ASSERT_CHK = "0" *) 
(* USE_ADV_FEATURES = "826617912" *) (* VERSION = "0" *) (* WAKEUP_TIME = "0" *) 
(* WIDTH_RATIO = "1" *) (* WRITE_DATA_WIDTH = "164" *) (* WR_DATA_COUNT_WIDTH = "15" *) 
(* WR_DC_WIDTH_EXT = "15" *) (* WR_DEPTH_LOG = "14" *) (* WR_PNTR_WIDTH = "14" *) 
(* WR_RD_RATIO = "0" *) (* WR_WIDTH_LOG = "8" *) (* XPM_MODULE = "TRUE" *) 
(* both_stages_valid = "3" *) (* invalid = "0" *) (* stage1_valid = "2" *) 
(* stage2_valid = "1" *) 
module axis_data_fifo_0_xpm_fifo_base
   (sleep,
    rst,
    wr_clk,
    wr_en,
    din,
    full,
    full_n,
    prog_full,
    wr_data_count,
    overflow,
    wr_rst_busy,
    almost_full,
    wr_ack,
    rd_clk,
    rd_en,
    dout,
    empty,
    prog_empty,
    rd_data_count,
    underflow,
    rd_rst_busy,
    almost_empty,
    data_valid,
    injectsbiterr,
    injectdbiterr,
    sbiterr,
    dbiterr);
  input sleep;
  input rst;
  input wr_clk;
  input wr_en;
  input [163:0]din;
  output full;
  output full_n;
  output prog_full;
  output [14:0]wr_data_count;
  output overflow;
  output wr_rst_busy;
  output almost_full;
  output wr_ack;
  input rd_clk;
  input rd_en;
  output [163:0]dout;
  output empty;
  output prog_empty;
  output [14:0]rd_data_count;
  output underflow;
  output rd_rst_busy;
  output almost_empty;
  output data_valid;
  input injectsbiterr;
  input injectdbiterr;
  output sbiterr;
  output dbiterr;

  wire \<const0> ;
  wire aempty_fwft_i0;
  wire almost_empty;
  wire almost_full;
  wire clr_full;
  wire [1:1]count_value_i;
  wire [1:0]curr_fwft_state;
  wire data_valid;
  wire data_valid_fwft1;
  wire [13:0]diff_pntr_pe;
  wire [163:0]din;
  wire [163:0]\^dout ;
  wire full_n;
  wire \gen_fwft.count_rst ;
  wire \gen_fwft.empty_fwft_i_reg_n_0 ;
  wire \gen_fwft.gdvld_fwft.data_valid_fwft_i_1_n_0 ;
  wire \gen_fwft.ram_regout_en ;
  wire \gen_fwft.rdpp1_inst_n_1 ;
  wire \gen_fwft.rdpp1_inst_n_2 ;
  wire \gen_fwft.rdpp1_inst_n_3 ;
  wire \gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_reg_n_0 ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[0] ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[10] ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[11] ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[12] ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[13] ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[1] ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[2] ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[3] ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[4] ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[5] ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[6] ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[7] ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[8] ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[9] ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.prog_empty_i_i_3_n_0 ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.prog_empty_i_i_4_n_0 ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.prog_empty_i_i_5_n_0 ;
  wire [14:0]\grdc.diff_wr_rd_pntr_rdc ;
  wire \grdc.rd_data_count_i0 ;
  wire leaving_empty0;
  wire [1:0]next_fwft_state__0;
  wire p_1_in__0;
  wire prog_empty;
  wire prog_empty_i1;
  wire ram_empty_i;
  wire ram_empty_i0;
  wire ram_wr_en_i;
  wire [14:0]rd_data_count;
  wire rd_en;
  wire [13:0]rd_pntr_ext;
  wire rdp_inst_n_0;
  wire rdp_inst_n_1;
  wire rdp_inst_n_18;
  wire rdp_inst_n_19;
  wire rdp_inst_n_2;
  wire rdp_inst_n_20;
  wire rdp_inst_n_21;
  wire rdp_inst_n_22;
  wire rdp_inst_n_23;
  wire rdp_inst_n_24;
  wire rdp_inst_n_25;
  wire rdp_inst_n_26;
  wire rdp_inst_n_27;
  wire rdp_inst_n_28;
  wire rdp_inst_n_29;
  wire rdp_inst_n_30;
  wire rdp_inst_n_31;
  wire rdp_inst_n_32;
  wire rdp_inst_n_33;
  wire rdp_inst_n_34;
  wire rdp_inst_n_35;
  wire rdp_inst_n_36;
  wire rdp_inst_n_37;
  wire rdp_inst_n_38;
  wire rdp_inst_n_39;
  wire rdp_inst_n_40;
  wire rdp_inst_n_41;
  wire rdp_inst_n_42;
  wire rdp_inst_n_43;
  wire rdp_inst_n_44;
  wire rdpp1_inst_n_0;
  wire rdpp1_inst_n_1;
  wire rdpp1_inst_n_10;
  wire rdpp1_inst_n_11;
  wire rdpp1_inst_n_12;
  wire rdpp1_inst_n_13;
  wire rdpp1_inst_n_2;
  wire rdpp1_inst_n_3;
  wire rdpp1_inst_n_4;
  wire rdpp1_inst_n_5;
  wire rdpp1_inst_n_6;
  wire rdpp1_inst_n_7;
  wire rdpp1_inst_n_8;
  wire rdpp1_inst_n_9;
  wire read_only;
  wire read_only_q;
  wire rst;
  wire rst_d1;
  wire sleep;
  wire wr_clk;
  wire wr_en;
  wire [13:0]wr_pntr_ext;
  wire write_only;
  wire write_only_q;
  wire wrp_inst_n_0;
  wire wrpp1_inst_n_0;
  wire wrpp1_inst_n_1;
  wire wrpp1_inst_n_10;
  wire wrpp1_inst_n_11;
  wire wrpp1_inst_n_12;
  wire wrpp1_inst_n_13;
  wire wrpp1_inst_n_2;
  wire wrpp1_inst_n_3;
  wire wrpp1_inst_n_4;
  wire wrpp1_inst_n_5;
  wire wrpp1_inst_n_6;
  wire wrpp1_inst_n_7;
  wire wrpp1_inst_n_8;
  wire wrpp1_inst_n_9;
  wire wrpp2_inst_n_0;
  wire wrpp2_inst_n_1;
  wire wrpp2_inst_n_10;
  wire wrpp2_inst_n_11;
  wire wrpp2_inst_n_12;
  wire wrpp2_inst_n_13;
  wire wrpp2_inst_n_2;
  wire wrpp2_inst_n_3;
  wire wrpp2_inst_n_4;
  wire wrpp2_inst_n_5;
  wire wrpp2_inst_n_6;
  wire wrpp2_inst_n_7;
  wire wrpp2_inst_n_8;
  wire wrpp2_inst_n_9;
  wire xpm_fifo_rst_inst_n_1;
  wire xpm_fifo_rst_inst_n_3;
  wire xpm_fifo_rst_inst_n_5;
  wire \NLW_gen_sdpram.xpm_memory_base_inst_dbiterra_UNCONNECTED ;
  wire \NLW_gen_sdpram.xpm_memory_base_inst_dbiterrb_UNCONNECTED ;
  wire \NLW_gen_sdpram.xpm_memory_base_inst_sbiterra_UNCONNECTED ;
  wire \NLW_gen_sdpram.xpm_memory_base_inst_sbiterrb_UNCONNECTED ;
  wire [163:0]\NLW_gen_sdpram.xpm_memory_base_inst_douta_UNCONNECTED ;
  wire [162:128]\NLW_gen_sdpram.xpm_memory_base_inst_doutb_UNCONNECTED ;

  assign dbiterr = \<const0> ;
  assign dout[163] = \^dout [163];
  assign dout[162] = \<const0> ;
  assign dout[161] = \<const0> ;
  assign dout[160] = \<const0> ;
  assign dout[159] = \<const0> ;
  assign dout[158] = \<const0> ;
  assign dout[157] = \<const0> ;
  assign dout[156] = \<const0> ;
  assign dout[155] = \<const0> ;
  assign dout[154] = \<const0> ;
  assign dout[153] = \<const0> ;
  assign dout[152] = \<const0> ;
  assign dout[151] = \<const0> ;
  assign dout[150] = \<const0> ;
  assign dout[149] = \<const0> ;
  assign dout[148] = \<const0> ;
  assign dout[147] = \<const0> ;
  assign dout[146] = \<const0> ;
  assign dout[145] = \<const0> ;
  assign dout[144] = \<const0> ;
  assign dout[143] = \<const0> ;
  assign dout[142] = \<const0> ;
  assign dout[141] = \<const0> ;
  assign dout[140] = \<const0> ;
  assign dout[139] = \<const0> ;
  assign dout[138] = \<const0> ;
  assign dout[137] = \<const0> ;
  assign dout[136] = \<const0> ;
  assign dout[135] = \<const0> ;
  assign dout[134] = \<const0> ;
  assign dout[133] = \<const0> ;
  assign dout[132] = \<const0> ;
  assign dout[131] = \<const0> ;
  assign dout[130] = \<const0> ;
  assign dout[129] = \<const0> ;
  assign dout[128] = \<const0> ;
  assign dout[127:0] = \^dout [127:0];
  assign empty = \<const0> ;
  assign full = \<const0> ;
  assign overflow = \<const0> ;
  assign prog_full = \<const0> ;
  assign rd_rst_busy = \<const0> ;
  assign sbiterr = \<const0> ;
  assign underflow = \<const0> ;
  assign wr_ack = \<const0> ;
  assign wr_data_count[14] = \<const0> ;
  assign wr_data_count[13] = \<const0> ;
  assign wr_data_count[12] = \<const0> ;
  assign wr_data_count[11] = \<const0> ;
  assign wr_data_count[10] = \<const0> ;
  assign wr_data_count[9] = \<const0> ;
  assign wr_data_count[8] = \<const0> ;
  assign wr_data_count[7] = \<const0> ;
  assign wr_data_count[6] = \<const0> ;
  assign wr_data_count[5] = \<const0> ;
  assign wr_data_count[4] = \<const0> ;
  assign wr_data_count[3] = \<const0> ;
  assign wr_data_count[2] = \<const0> ;
  assign wr_data_count[1] = \<const0> ;
  assign wr_data_count[0] = \<const0> ;
  assign wr_rst_busy = \<const0> ;
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'h6A85)) 
    \FSM_sequential_gen_fwft.curr_fwft_state[0]_i_1 
       (.I0(curr_fwft_state[0]),
        .I1(rd_en),
        .I2(curr_fwft_state[1]),
        .I3(ram_empty_i),
        .O(next_fwft_state__0[0]));
  LUT3 #(
    .INIT(8'h7C)) 
    \FSM_sequential_gen_fwft.curr_fwft_state[1]_i_1 
       (.I0(rd_en),
        .I1(curr_fwft_state[1]),
        .I2(curr_fwft_state[0]),
        .O(next_fwft_state__0[1]));
  (* FSM_ENCODED_STATES = "invalid:00,stage1_valid:01,both_stages_valid:10,stage2_valid:11" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_gen_fwft.curr_fwft_state_reg[0] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(next_fwft_state__0[0]),
        .Q(curr_fwft_state[0]),
        .R(xpm_fifo_rst_inst_n_1));
  (* FSM_ENCODED_STATES = "invalid:00,stage1_valid:01,both_stages_valid:10,stage2_valid:11" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_gen_fwft.curr_fwft_state_reg[1] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(next_fwft_state__0[1]),
        .Q(curr_fwft_state[1]),
        .R(xpm_fifo_rst_inst_n_1));
  GND GND
       (.G(\<const0> ));
  LUT4 #(
    .INIT(16'hF380)) 
    \gen_fwft.empty_fwft_i_i_1 
       (.I0(rd_en),
        .I1(curr_fwft_state[0]),
        .I2(curr_fwft_state[1]),
        .I3(\gen_fwft.empty_fwft_i_reg_n_0 ),
        .O(data_valid_fwft1));
  FDSE #(
    .INIT(1'b1)) 
    \gen_fwft.empty_fwft_i_reg 
       (.C(wr_clk),
        .CE(1'b1),
        .D(data_valid_fwft1),
        .Q(\gen_fwft.empty_fwft_i_reg_n_0 ),
        .S(xpm_fifo_rst_inst_n_1));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT5 #(
    .INIT(32'hFDDD4000)) 
    \gen_fwft.gae_fwft.aempty_fwft_i_i_1 
       (.I0(curr_fwft_state[0]),
        .I1(ram_empty_i),
        .I2(curr_fwft_state[1]),
        .I3(rd_en),
        .I4(almost_empty),
        .O(aempty_fwft_i0));
  FDSE #(
    .INIT(1'b1)) 
    \gen_fwft.gae_fwft.aempty_fwft_i_reg 
       (.C(wr_clk),
        .CE(1'b1),
        .D(aempty_fwft_i0),
        .Q(almost_empty),
        .S(xpm_fifo_rst_inst_n_1));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'h3575)) 
    \gen_fwft.gdvld_fwft.data_valid_fwft_i_1 
       (.I0(\gen_fwft.empty_fwft_i_reg_n_0 ),
        .I1(curr_fwft_state[1]),
        .I2(curr_fwft_state[0]),
        .I3(rd_en),
        .O(\gen_fwft.gdvld_fwft.data_valid_fwft_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \gen_fwft.gdvld_fwft.data_valid_fwft_reg 
       (.C(wr_clk),
        .CE(1'b1),
        .D(\gen_fwft.gdvld_fwft.data_valid_fwft_i_1_n_0 ),
        .Q(data_valid),
        .R(xpm_fifo_rst_inst_n_1));
  axis_data_fifo_0_xpm_counter_updn__parameterized1 \gen_fwft.rdpp1_inst 
       (.DI(\gen_fwft.rdpp1_inst_n_3 ),
        .Q(count_value_i),
        .S({\gen_fwft.rdpp1_inst_n_1 ,\gen_fwft.rdpp1_inst_n_2 }),
        .SR(\gen_fwft.count_rst ),
        .\count_value_i_reg[0]_0 (curr_fwft_state),
        .\grdc.rd_data_count_i_reg[7] (rd_pntr_ext[1:0]),
        .\grdc.rd_data_count_i_reg[7]_0 (wr_pntr_ext[1:0]),
        .ram_empty_i(ram_empty_i),
        .rd_en(rd_en),
        .wr_clk(wr_clk));
  FDSE #(
    .INIT(1'b1)) 
    \gen_pntr_flags_cc.gaf_cc.ram_afull_i_reg 
       (.C(wr_clk),
        .CE(1'b1),
        .D(rdp_inst_n_0),
        .Q(almost_full),
        .S(xpm_fifo_rst_inst_n_1));
  FDSE #(
    .INIT(1'b1)) 
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_reg 
       (.C(wr_clk),
        .CE(1'b1),
        .D(rdp_inst_n_44),
        .Q(\gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_reg_n_0 ),
        .S(xpm_fifo_rst_inst_n_1));
  FDRE #(
    .INIT(1'b0)) 
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_reg 
       (.C(wr_clk),
        .CE(1'b1),
        .D(rdp_inst_n_30),
        .Q(full_n),
        .R(xpm_fifo_rst_inst_n_1));
  FDSE #(
    .INIT(1'b1)) 
    \gen_pntr_flags_cc.ram_empty_i_reg 
       (.C(wr_clk),
        .CE(1'b1),
        .D(ram_empty_i0),
        .Q(ram_empty_i),
        .S(xpm_fifo_rst_inst_n_1));
  FDRE #(
    .INIT(1'b0)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[0] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(diff_pntr_pe[0]),
        .Q(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[0] ),
        .R(xpm_fifo_rst_inst_n_1));
  FDRE #(
    .INIT(1'b0)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[10] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(diff_pntr_pe[10]),
        .Q(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[10] ),
        .R(xpm_fifo_rst_inst_n_1));
  FDRE #(
    .INIT(1'b0)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[11] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(diff_pntr_pe[11]),
        .Q(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[11] ),
        .R(xpm_fifo_rst_inst_n_1));
  FDRE #(
    .INIT(1'b0)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[12] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(diff_pntr_pe[12]),
        .Q(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[12] ),
        .R(xpm_fifo_rst_inst_n_1));
  FDRE #(
    .INIT(1'b0)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(diff_pntr_pe[13]),
        .Q(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[13] ),
        .R(xpm_fifo_rst_inst_n_1));
  FDRE #(
    .INIT(1'b0)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[1] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(diff_pntr_pe[1]),
        .Q(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[1] ),
        .R(xpm_fifo_rst_inst_n_1));
  FDRE #(
    .INIT(1'b0)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[2] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(diff_pntr_pe[2]),
        .Q(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[2] ),
        .R(xpm_fifo_rst_inst_n_1));
  FDRE #(
    .INIT(1'b0)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[3] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(diff_pntr_pe[3]),
        .Q(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[3] ),
        .R(xpm_fifo_rst_inst_n_1));
  FDRE #(
    .INIT(1'b0)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[4] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(diff_pntr_pe[4]),
        .Q(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[4] ),
        .R(xpm_fifo_rst_inst_n_1));
  FDRE #(
    .INIT(1'b0)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[5] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(diff_pntr_pe[5]),
        .Q(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[5] ),
        .R(xpm_fifo_rst_inst_n_1));
  FDRE #(
    .INIT(1'b0)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[6] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(diff_pntr_pe[6]),
        .Q(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[6] ),
        .R(xpm_fifo_rst_inst_n_1));
  FDRE #(
    .INIT(1'b0)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(diff_pntr_pe[7]),
        .Q(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[7] ),
        .R(xpm_fifo_rst_inst_n_1));
  FDRE #(
    .INIT(1'b0)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[8] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(diff_pntr_pe[8]),
        .Q(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[8] ),
        .R(xpm_fifo_rst_inst_n_1));
  FDRE #(
    .INIT(1'b0)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[9] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(diff_pntr_pe[9]),
        .Q(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[9] ),
        .R(xpm_fifo_rst_inst_n_1));
  LUT6 #(
    .INIT(64'h0001000000000000)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.prog_empty_i_i_2 
       (.I0(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.prog_empty_i_i_3_n_0 ),
        .I1(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[13] ),
        .I2(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[11] ),
        .I3(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[12] ),
        .I4(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.prog_empty_i_i_4_n_0 ),
        .I5(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.prog_empty_i_i_5_n_0 ),
        .O(prog_empty_i1));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.prog_empty_i_i_3 
       (.I0(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[8] ),
        .I1(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[7] ),
        .I2(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[10] ),
        .I3(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[9] ),
        .O(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.prog_empty_i_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h01)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.prog_empty_i_i_4 
       (.I0(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[5] ),
        .I1(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[4] ),
        .I2(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[6] ),
        .O(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.prog_empty_i_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h1000)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.prog_empty_i_i_5 
       (.I0(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[3] ),
        .I1(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[2] ),
        .I2(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[1] ),
        .I3(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg_n_0_[0] ),
        .O(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.prog_empty_i_i_5_n_0 ));
  FDRE #(
    .INIT(1'b1)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.prog_empty_i_reg 
       (.C(wr_clk),
        .CE(1'b1),
        .D(xpm_fifo_rst_inst_n_3),
        .Q(prog_empty),
        .R(1'b0));
  FDRE \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.read_only_q_reg 
       (.C(wr_clk),
        .CE(1'b1),
        .D(read_only),
        .Q(read_only_q),
        .R(xpm_fifo_rst_inst_n_1));
  FDRE \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg 
       (.C(wr_clk),
        .CE(1'b1),
        .D(write_only),
        .Q(write_only_q),
        .R(xpm_fifo_rst_inst_n_1));
  (* ADDR_WIDTH_A = "14" *) 
  (* ADDR_WIDTH_B = "14" *) 
  (* AUTO_SLEEP_TIME = "0" *) 
  (* BYTE_WRITE_WIDTH_A = "164" *) 
  (* BYTE_WRITE_WIDTH_B = "164" *) 
  (* CASCADE_HEIGHT = "0" *) 
  (* CLOCKING_MODE = "0" *) 
  (* ECC_MODE = "0" *) 
  (* MAX_NUM_CHAR = "0" *) 
  (* MEMORY_INIT_FILE = "none" *) 
  (* MEMORY_INIT_PARAM = "" *) 
  (* MEMORY_OPTIMIZATION = "true" *) 
  (* MEMORY_PRIMITIVE = "3" *) 
  (* MEMORY_SIZE = "2686976" *) 
  (* MEMORY_TYPE = "1" *) 
  (* MESSAGE_CONTROL = "0" *) 
  (* NUM_CHAR_LOC = "0" *) 
  (* P_ECC_MODE = "no_ecc" *) 
  (* P_ENABLE_BYTE_WRITE_A = "0" *) 
  (* P_ENABLE_BYTE_WRITE_B = "0" *) 
  (* P_MAX_DEPTH_DATA = "16384" *) 
  (* P_MEMORY_OPT = "yes" *) 
  (* P_MEMORY_PRIMITIVE = "ultra" *) 
  (* P_MIN_WIDTH_DATA = "164" *) 
  (* P_MIN_WIDTH_DATA_A = "164" *) 
  (* P_MIN_WIDTH_DATA_B = "164" *) 
  (* P_MIN_WIDTH_DATA_ECC = "164" *) 
  (* P_MIN_WIDTH_DATA_LDW = "4" *) 
  (* P_MIN_WIDTH_DATA_SHFT = "164" *) 
  (* P_NUM_COLS_WRITE_A = "1" *) 
  (* P_NUM_COLS_WRITE_B = "1" *) 
  (* P_NUM_ROWS_READ_A = "1" *) 
  (* P_NUM_ROWS_READ_B = "1" *) 
  (* P_NUM_ROWS_WRITE_A = "1" *) 
  (* P_NUM_ROWS_WRITE_B = "1" *) 
  (* P_SDP_WRITE_MODE = "yes" *) 
  (* P_WIDTH_ADDR_LSB_READ_A = "0" *) 
  (* P_WIDTH_ADDR_LSB_READ_B = "0" *) 
  (* P_WIDTH_ADDR_LSB_WRITE_A = "0" *) 
  (* P_WIDTH_ADDR_LSB_WRITE_B = "0" *) 
  (* P_WIDTH_ADDR_READ_A = "14" *) 
  (* P_WIDTH_ADDR_READ_B = "14" *) 
  (* P_WIDTH_ADDR_WRITE_A = "14" *) 
  (* P_WIDTH_ADDR_WRITE_B = "14" *) 
  (* P_WIDTH_COL_WRITE_A = "164" *) 
  (* P_WIDTH_COL_WRITE_B = "164" *) 
  (* READ_DATA_WIDTH_A = "164" *) 
  (* READ_DATA_WIDTH_B = "164" *) 
  (* READ_LATENCY_A = "2" *) 
  (* READ_LATENCY_B = "2" *) 
  (* READ_RESET_VALUE_A = "0" *) 
  (* READ_RESET_VALUE_B = "" *) 
  (* RST_MODE_A = "SYNC" *) 
  (* RST_MODE_B = "SYNC" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* USE_EMBEDDED_CONSTRAINT = "0" *) 
  (* USE_MEM_INIT = "0" *) 
  (* VERSION = "0" *) 
  (* WAKEUP_TIME = "0" *) 
  (* WRITE_DATA_WIDTH_A = "164" *) 
  (* WRITE_DATA_WIDTH_B = "164" *) 
  (* WRITE_MODE_A = "2" *) 
  (* WRITE_MODE_B = "1" *) 
  (* XPM_MODULE = "TRUE" *) 
  (* rsta_loop_iter = "164" *) 
  (* rstb_loop_iter = "164" *) 
  axis_data_fifo_0_xpm_memory_base \gen_sdpram.xpm_memory_base_inst 
       (.addra(wr_pntr_ext),
        .addrb(rd_pntr_ext),
        .clka(wr_clk),
        .clkb(1'b0),
        .dbiterra(\NLW_gen_sdpram.xpm_memory_base_inst_dbiterra_UNCONNECTED ),
        .dbiterrb(\NLW_gen_sdpram.xpm_memory_base_inst_dbiterrb_UNCONNECTED ),
        .dina({din[163],1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,din[127:0]}),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(\NLW_gen_sdpram.xpm_memory_base_inst_douta_UNCONNECTED [163:0]),
        .doutb(\^dout ),
        .ena(1'b0),
        .enb(rdp_inst_n_1),
        .injectdbiterra(1'b0),
        .injectdbiterrb(1'b0),
        .injectsbiterra(1'b0),
        .injectsbiterrb(1'b0),
        .regcea(1'b0),
        .regceb(\gen_fwft.ram_regout_en ),
        .rsta(1'b0),
        .rstb(xpm_fifo_rst_inst_n_1),
        .sbiterra(\NLW_gen_sdpram.xpm_memory_base_inst_sbiterra_UNCONNECTED ),
        .sbiterrb(\NLW_gen_sdpram.xpm_memory_base_inst_sbiterrb_UNCONNECTED ),
        .sleep(sleep),
        .wea(ram_wr_en_i),
        .web(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h62)) 
    \gen_sdpram.xpm_memory_base_inst_i_3 
       (.I0(curr_fwft_state[0]),
        .I1(curr_fwft_state[1]),
        .I2(rd_en),
        .O(\gen_fwft.ram_regout_en ));
  FDRE \grdc.rd_data_count_i_reg[0] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(\grdc.diff_wr_rd_pntr_rdc [0]),
        .Q(rd_data_count[0]),
        .R(\grdc.rd_data_count_i0 ));
  FDRE \grdc.rd_data_count_i_reg[10] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(\grdc.diff_wr_rd_pntr_rdc [10]),
        .Q(rd_data_count[10]),
        .R(\grdc.rd_data_count_i0 ));
  FDRE \grdc.rd_data_count_i_reg[11] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(\grdc.diff_wr_rd_pntr_rdc [11]),
        .Q(rd_data_count[11]),
        .R(\grdc.rd_data_count_i0 ));
  FDRE \grdc.rd_data_count_i_reg[12] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(\grdc.diff_wr_rd_pntr_rdc [12]),
        .Q(rd_data_count[12]),
        .R(\grdc.rd_data_count_i0 ));
  FDRE \grdc.rd_data_count_i_reg[13] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(\grdc.diff_wr_rd_pntr_rdc [13]),
        .Q(rd_data_count[13]),
        .R(\grdc.rd_data_count_i0 ));
  FDRE \grdc.rd_data_count_i_reg[14] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(\grdc.diff_wr_rd_pntr_rdc [14]),
        .Q(rd_data_count[14]),
        .R(\grdc.rd_data_count_i0 ));
  FDRE \grdc.rd_data_count_i_reg[1] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(\grdc.diff_wr_rd_pntr_rdc [1]),
        .Q(rd_data_count[1]),
        .R(\grdc.rd_data_count_i0 ));
  FDRE \grdc.rd_data_count_i_reg[2] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(\grdc.diff_wr_rd_pntr_rdc [2]),
        .Q(rd_data_count[2]),
        .R(\grdc.rd_data_count_i0 ));
  FDRE \grdc.rd_data_count_i_reg[3] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(\grdc.diff_wr_rd_pntr_rdc [3]),
        .Q(rd_data_count[3]),
        .R(\grdc.rd_data_count_i0 ));
  FDRE \grdc.rd_data_count_i_reg[4] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(\grdc.diff_wr_rd_pntr_rdc [4]),
        .Q(rd_data_count[4]),
        .R(\grdc.rd_data_count_i0 ));
  FDRE \grdc.rd_data_count_i_reg[5] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(\grdc.diff_wr_rd_pntr_rdc [5]),
        .Q(rd_data_count[5]),
        .R(\grdc.rd_data_count_i0 ));
  FDRE \grdc.rd_data_count_i_reg[6] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(\grdc.diff_wr_rd_pntr_rdc [6]),
        .Q(rd_data_count[6]),
        .R(\grdc.rd_data_count_i0 ));
  FDRE \grdc.rd_data_count_i_reg[7] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(\grdc.diff_wr_rd_pntr_rdc [7]),
        .Q(rd_data_count[7]),
        .R(\grdc.rd_data_count_i0 ));
  FDRE \grdc.rd_data_count_i_reg[8] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(\grdc.diff_wr_rd_pntr_rdc [8]),
        .Q(rd_data_count[8]),
        .R(\grdc.rd_data_count_i0 ));
  FDRE \grdc.rd_data_count_i_reg[9] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(\grdc.diff_wr_rd_pntr_rdc [9]),
        .Q(rd_data_count[9]),
        .R(\grdc.rd_data_count_i0 ));
  axis_data_fifo_0_xpm_counter_updn__parameterized2 rdp_inst
       (.DI(rdp_inst_n_2),
        .\FSM_sequential_gen_fwft.curr_fwft_state_reg[1] (rdp_inst_n_1),
        .Q(rd_pntr_ext),
        .S({rdp_inst_n_18,rdp_inst_n_19,rdp_inst_n_20,rdp_inst_n_21,rdp_inst_n_22,rdp_inst_n_23,rdp_inst_n_24}),
        .almost_full(almost_full),
        .clr_full(clr_full),
        .\count_value_i_reg[0]_0 (curr_fwft_state),
        .\count_value_i_reg[13]_0 ({rdp_inst_n_38,rdp_inst_n_39,rdp_inst_n_40,rdp_inst_n_41,rdp_inst_n_42,rdp_inst_n_43}),
        .\count_value_i_reg[14]_0 (xpm_fifo_rst_inst_n_1),
        .\count_value_i_reg[6]_0 ({rdp_inst_n_25,rdp_inst_n_26,rdp_inst_n_27,rdp_inst_n_28,rdp_inst_n_29}),
        .\count_value_i_reg[7]_0 ({rdp_inst_n_31,rdp_inst_n_32,rdp_inst_n_33,rdp_inst_n_34,rdp_inst_n_35,rdp_inst_n_36,rdp_inst_n_37}),
        .d_out_reg(rdp_inst_n_0),
        .\gen_pntr_flags_cc.gaf_cc.ram_afull_i_i_3_0 ({wrpp2_inst_n_0,wrpp2_inst_n_1,wrpp2_inst_n_2,wrpp2_inst_n_3,wrpp2_inst_n_4,wrpp2_inst_n_5,wrpp2_inst_n_6,wrpp2_inst_n_7,wrpp2_inst_n_8,wrpp2_inst_n_9,wrpp2_inst_n_10,wrpp2_inst_n_11,wrpp2_inst_n_12,wrpp2_inst_n_13}),
        .\gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_reg (rdp_inst_n_30),
        .\gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_reg_0 (rdp_inst_n_44),
        .\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_4_0 ({wrpp1_inst_n_0,wrpp1_inst_n_1,wrpp1_inst_n_2,wrpp1_inst_n_3,wrpp1_inst_n_4,wrpp1_inst_n_5,wrpp1_inst_n_6,wrpp1_inst_n_7,wrpp1_inst_n_8,wrpp1_inst_n_9,wrpp1_inst_n_10,wrpp1_inst_n_11,wrpp1_inst_n_12,wrpp1_inst_n_13}),
        .\gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_reg (\gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_reg_n_0 ),
        .\grdc.rd_data_count_i_reg[14] ({wrp_inst_n_0,wr_pntr_ext}),
        .\grdc.rd_data_count_i_reg[7] (count_value_i),
        .leaving_empty0(leaving_empty0),
        .ram_empty_i(ram_empty_i),
        .ram_wr_en_i(ram_wr_en_i),
        .rd_en(rd_en),
        .rst(rst),
        .rst_d1(rst_d1),
        .wr_clk(wr_clk));
  axis_data_fifo_0_xpm_counter_updn__parameterized3 rdpp1_inst
       (.Q({rdpp1_inst_n_0,rdpp1_inst_n_1,rdpp1_inst_n_2,rdpp1_inst_n_3,rdpp1_inst_n_4,rdpp1_inst_n_5,rdpp1_inst_n_6,rdpp1_inst_n_7,rdpp1_inst_n_8,rdpp1_inst_n_9,rdpp1_inst_n_10,rdpp1_inst_n_11,rdpp1_inst_n_12,rdpp1_inst_n_13}),
        .\count_value_i_reg[0]_0 (rdp_inst_n_1),
        .\count_value_i_reg[1]_0 (curr_fwft_state),
        .\count_value_i_reg[1]_1 (xpm_fifo_rst_inst_n_1),
        .ram_empty_i(ram_empty_i),
        .rd_en(rd_en),
        .wr_clk(wr_clk));
  axis_data_fifo_0_xpm_fifo_reg_bit rst_d1_inst
       (.DI(p_1_in__0),
        .Q(xpm_fifo_rst_inst_n_1),
        .clr_full(clr_full),
        .\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg (\gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_reg_n_0 ),
        .\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg_0 (rdp_inst_n_1),
        .\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg_1 (\gen_fwft.empty_fwft_i_reg_n_0 ),
        .read_only(read_only),
        .rst(rst),
        .rst_d1(rst_d1),
        .wr_clk(wr_clk),
        .wr_en(wr_en),
        .write_only(write_only));
  axis_data_fifo_0_xpm_counter_updn__parameterized2_0 wrp_inst
       (.D(diff_pntr_pe),
        .DI(p_1_in__0),
        .Q({wrp_inst_n_0,wr_pntr_ext}),
        .S({rdp_inst_n_31,rdp_inst_n_32,rdp_inst_n_33,rdp_inst_n_34,rdp_inst_n_35,rdp_inst_n_36,rdp_inst_n_37,xpm_fifo_rst_inst_n_5}),
        .\count_value_i_reg[0]_0 (\grdc.diff_wr_rd_pntr_rdc ),
        .\count_value_i_reg[0]_1 (xpm_fifo_rst_inst_n_1),
        .\count_value_i_reg[5]_0 (\gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_reg_n_0 ),
        .\gen_pntr_flags_cc.ram_empty_i_i_2_0 ({rdpp1_inst_n_0,rdpp1_inst_n_1,rdpp1_inst_n_2,rdpp1_inst_n_3,rdpp1_inst_n_4,rdpp1_inst_n_5,rdpp1_inst_n_6,rdpp1_inst_n_7,rdpp1_inst_n_8,rdpp1_inst_n_9,rdpp1_inst_n_10,rdpp1_inst_n_11,rdpp1_inst_n_12,rdpp1_inst_n_13}),
        .\gen_pntr_flags_cc.ram_empty_i_reg (rdp_inst_n_1),
        .\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[13] ({rdp_inst_n_38,rdp_inst_n_39,rdp_inst_n_40,rdp_inst_n_41,rdp_inst_n_42,rdp_inst_n_43}),
        .\grdc.rd_data_count_i_reg[14] ({rdp_inst_n_18,rdp_inst_n_19,rdp_inst_n_20,rdp_inst_n_21,rdp_inst_n_22,rdp_inst_n_23,rdp_inst_n_24}),
        .\grdc.rd_data_count_i_reg[14]_0 (rd_pntr_ext[12:1]),
        .\grdc.rd_data_count_i_reg[7] ({rdp_inst_n_2,\gen_fwft.rdpp1_inst_n_3 }),
        .\grdc.rd_data_count_i_reg[7]_0 ({rdp_inst_n_25,rdp_inst_n_26,rdp_inst_n_27,rdp_inst_n_28,rdp_inst_n_29,\gen_fwft.rdpp1_inst_n_1 ,\gen_fwft.rdpp1_inst_n_2 }),
        .\grdc.rd_data_count_i_reg[7]_1 (count_value_i),
        .leaving_empty0(leaving_empty0),
        .ram_empty_i(ram_empty_i),
        .ram_empty_i0(ram_empty_i0),
        .ram_wr_en_i(ram_wr_en_i),
        .rst_d1(rst_d1),
        .wr_clk(wr_clk),
        .wr_en(wr_en));
  axis_data_fifo_0_xpm_counter_updn__parameterized3_1 wrpp1_inst
       (.Q({wrpp1_inst_n_0,wrpp1_inst_n_1,wrpp1_inst_n_2,wrpp1_inst_n_3,wrpp1_inst_n_4,wrpp1_inst_n_5,wrpp1_inst_n_6,wrpp1_inst_n_7,wrpp1_inst_n_8,wrpp1_inst_n_9,wrpp1_inst_n_10,wrpp1_inst_n_11,wrpp1_inst_n_12,wrpp1_inst_n_13}),
        .\count_value_i_reg[1]_0 (xpm_fifo_rst_inst_n_1),
        .\count_value_i_reg[5]_0 (\gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_reg_n_0 ),
        .ram_wr_en_i(ram_wr_en_i),
        .rst_d1(rst_d1),
        .wr_clk(wr_clk),
        .wr_en(wr_en));
  axis_data_fifo_0_xpm_counter_updn__parameterized0 wrpp2_inst
       (.Q({wrpp2_inst_n_0,wrpp2_inst_n_1,wrpp2_inst_n_2,wrpp2_inst_n_3,wrpp2_inst_n_4,wrpp2_inst_n_5,wrpp2_inst_n_6,wrpp2_inst_n_7,wrpp2_inst_n_8,wrpp2_inst_n_9,wrpp2_inst_n_10,wrpp2_inst_n_11,wrpp2_inst_n_12,wrpp2_inst_n_13}),
        .\count_value_i_reg[0]_0 (xpm_fifo_rst_inst_n_1),
        .\count_value_i_reg[5]_0 (\gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_reg_n_0 ),
        .ram_wr_en_i(ram_wr_en_i),
        .rst_d1(rst_d1),
        .wr_clk(wr_clk),
        .wr_en(wr_en));
  axis_data_fifo_0_xpm_fifo_rst xpm_fifo_rst_inst
       (.Q(xpm_fifo_rst_inst_n_1),
        .S(xpm_fifo_rst_inst_n_5),
        .SR(\grdc.rd_data_count_i0 ),
        .\count_value_i_reg[13] (\gen_pntr_flags_cc.gen_full_rst_val.ram_full_i_reg_n_0 ),
        .\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7] (rdp_inst_n_1),
        .\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_0 (\gen_fwft.empty_fwft_i_reg_n_0 ),
        .\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_1 (rd_pntr_ext[0]),
        .\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg (xpm_fifo_rst_inst_n_3),
        .\gen_rst_cc.fifo_wr_rst_cc_reg[2]_0 (\gen_fwft.count_rst ),
        .\grdc.rd_data_count_i_reg[0] (curr_fwft_state),
        .prog_empty(prog_empty),
        .prog_empty_i1(prog_empty_i1),
        .ram_empty_i(ram_empty_i),
        .ram_wr_en_i(ram_wr_en_i),
        .read_only_q(read_only_q),
        .rst(rst),
        .rst_d1(rst_d1),
        .wr_clk(wr_clk),
        .wr_en(wr_en),
        .write_only_q(write_only_q));
endmodule

(* ORIG_REF_NAME = "xpm_fifo_reg_bit" *) 
module axis_data_fifo_0_xpm_fifo_reg_bit
   (rst_d1,
    DI,
    clr_full,
    write_only,
    read_only,
    Q,
    wr_clk,
    wr_en,
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg ,
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg_0 ,
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg_1 ,
    rst);
  output rst_d1;
  output [0:0]DI;
  output clr_full;
  output write_only;
  output read_only;
  input [0:0]Q;
  input wr_clk;
  input wr_en;
  input \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg ;
  input \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg_0 ;
  input \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg_1 ;
  input rst;

  wire [0:0]DI;
  wire [0:0]Q;
  wire clr_full;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg_0 ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg_1 ;
  wire read_only;
  wire rst;
  wire rst_d1;
  wire wr_clk;
  wire wr_en;
  wire write_only;

  FDRE #(
    .INIT(1'b0)) 
    d_out_reg
       (.C(wr_clk),
        .CE(1'b1),
        .D(Q),
        .Q(rst_d1),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h04)) 
    \gen_pntr_flags_cc.gen_full_rst_val.ram_full_n_i_2 
       (.I0(rst),
        .I1(rst_d1),
        .I2(Q),
        .O(clr_full));
  LUT6 #(
    .INIT(64'hFFFFFFFF0010FFFF)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe[7]_i_2 
       (.I0(rst_d1),
        .I1(Q),
        .I2(wr_en),
        .I3(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg ),
        .I4(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg_0 ),
        .I5(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg_1 ),
        .O(DI));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h44444044)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.read_only_q_i_1 
       (.I0(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg_1 ),
        .I1(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg_0 ),
        .I2(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg ),
        .I3(wr_en),
        .I4(rst_d1),
        .O(read_only));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h04000404)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_i_1 
       (.I0(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg ),
        .I1(wr_en),
        .I2(rst_d1),
        .I3(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg_1 ),
        .I4(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg_0 ),
        .O(write_only));
endmodule

(* ORIG_REF_NAME = "xpm_fifo_rst" *) 
module axis_data_fifo_0_xpm_fifo_rst
   (ram_wr_en_i,
    Q,
    SR,
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg ,
    \gen_rst_cc.fifo_wr_rst_cc_reg[2]_0 ,
    S,
    rst,
    wr_en,
    \count_value_i_reg[13] ,
    rst_d1,
    \grdc.rd_data_count_i_reg[0] ,
    write_only_q,
    prog_empty,
    prog_empty_i1,
    read_only_q,
    ram_empty_i,
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7] ,
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_0 ,
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_1 ,
    wr_clk);
  output ram_wr_en_i;
  output [0:0]Q;
  output [0:0]SR;
  output \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg ;
  output [0:0]\gen_rst_cc.fifo_wr_rst_cc_reg[2]_0 ;
  output [0:0]S;
  input rst;
  input wr_en;
  input \count_value_i_reg[13] ;
  input rst_d1;
  input [1:0]\grdc.rd_data_count_i_reg[0] ;
  input write_only_q;
  input prog_empty;
  input prog_empty_i1;
  input read_only_q;
  input ram_empty_i;
  input \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7] ;
  input \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_0 ;
  input [0:0]\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_1 ;
  input wr_clk;

  wire [0:0]Q;
  wire [0:0]S;
  wire [0:0]SR;
  wire \count_value_i_reg[13] ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7] ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_0 ;
  wire [0:0]\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_1 ;
  wire \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg ;
  wire [1:0]\gen_rst_cc.fifo_wr_rst_cc ;
  wire [0:0]\gen_rst_cc.fifo_wr_rst_cc_reg[2]_0 ;
  wire [1:0]\grdc.rd_data_count_i_reg[0] ;
  wire p_0_in;
  wire \power_on_rst_reg_n_0_[0] ;
  wire prog_empty;
  wire prog_empty_i1;
  wire ram_empty_i;
  wire ram_wr_en_i;
  wire read_only_q;
  wire rst;
  wire rst_d1;
  wire rst_i;
  wire wr_clk;
  wire wr_en;
  wire write_only_q;

  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'hAAAE)) 
    \count_value_i[1]_i_1__4 
       (.I0(Q),
        .I1(ram_empty_i),
        .I2(\grdc.rd_data_count_i_reg[0] [1]),
        .I3(\grdc.rd_data_count_i_reg[0] [0]),
        .O(\gen_rst_cc.fifo_wr_rst_cc_reg[2]_0 ));
  LUT5 #(
    .INIT(32'hFF2F00D0)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe[7]_i_10 
       (.I0(ram_wr_en_i),
        .I1(\count_value_i_reg[13] ),
        .I2(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7] ),
        .I3(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_0 ),
        .I4(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.diff_pntr_pe_reg[7]_1 ),
        .O(S));
  LUT5 #(
    .INIT(32'hFFFFFC4C)) 
    \gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.prog_empty_i_i_1 
       (.I0(write_only_q),
        .I1(prog_empty),
        .I2(prog_empty_i1),
        .I3(read_only_q),
        .I4(Q),
        .O(\gen_pntr_flags_cc.wrp_eq_rdp_pf_cc.gpe_cc_sym.write_only_q_reg ));
  LUT2 #(
    .INIT(4'hE)) 
    \gen_rst_cc.fifo_wr_rst_cc[2]_i_1 
       (.I0(p_0_in),
        .I1(rst),
        .O(rst_i));
  FDSE #(
    .INIT(1'b0)) 
    \gen_rst_cc.fifo_wr_rst_cc_reg[0] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(1'b0),
        .Q(\gen_rst_cc.fifo_wr_rst_cc [0]),
        .S(rst_i));
  FDSE #(
    .INIT(1'b0)) 
    \gen_rst_cc.fifo_wr_rst_cc_reg[1] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(\gen_rst_cc.fifo_wr_rst_cc [0]),
        .Q(\gen_rst_cc.fifo_wr_rst_cc [1]),
        .S(rst_i));
  FDSE #(
    .INIT(1'b0)) 
    \gen_rst_cc.fifo_wr_rst_cc_reg[2] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(\gen_rst_cc.fifo_wr_rst_cc [1]),
        .Q(Q),
        .S(rst_i));
  LUT4 #(
    .INIT(16'h0002)) 
    \gen_sdpram.xpm_memory_base_inst_i_1 
       (.I0(wr_en),
        .I1(\count_value_i_reg[13] ),
        .I2(Q),
        .I3(rst_d1),
        .O(ram_wr_en_i));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hAB)) 
    \grdc.rd_data_count_i[14]_i_1 
       (.I0(Q),
        .I1(\grdc.rd_data_count_i_reg[0] [0]),
        .I2(\grdc.rd_data_count_i_reg[0] [1]),
        .O(SR));
  FDRE #(
    .INIT(1'b1)) 
    \power_on_rst_reg[0] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(1'b0),
        .Q(\power_on_rst_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b1)) 
    \power_on_rst_reg[1] 
       (.C(wr_clk),
        .CE(1'b1),
        .D(\power_on_rst_reg_n_0_[0] ),
        .Q(p_0_in),
        .R(1'b0));
endmodule

(* ADDR_WIDTH_A = "14" *) (* ADDR_WIDTH_B = "14" *) (* AUTO_SLEEP_TIME = "0" *) 
(* BYTE_WRITE_WIDTH_A = "164" *) (* BYTE_WRITE_WIDTH_B = "164" *) (* CASCADE_HEIGHT = "0" *) 
(* CLOCKING_MODE = "0" *) (* ECC_MODE = "0" *) (* MAX_NUM_CHAR = "0" *) 
(* MEMORY_INIT_FILE = "none" *) (* MEMORY_INIT_PARAM = "" *) (* MEMORY_OPTIMIZATION = "true" *) 
(* MEMORY_PRIMITIVE = "3" *) (* MEMORY_SIZE = "2686976" *) (* MEMORY_TYPE = "1" *) 
(* MESSAGE_CONTROL = "0" *) (* NUM_CHAR_LOC = "0" *) (* ORIG_REF_NAME = "xpm_memory_base" *) 
(* P_ECC_MODE = "no_ecc" *) (* P_ENABLE_BYTE_WRITE_A = "0" *) (* P_ENABLE_BYTE_WRITE_B = "0" *) 
(* P_MAX_DEPTH_DATA = "16384" *) (* P_MEMORY_OPT = "yes" *) (* P_MEMORY_PRIMITIVE = "ultra" *) 
(* P_MIN_WIDTH_DATA = "164" *) (* P_MIN_WIDTH_DATA_A = "164" *) (* P_MIN_WIDTH_DATA_B = "164" *) 
(* P_MIN_WIDTH_DATA_ECC = "164" *) (* P_MIN_WIDTH_DATA_LDW = "4" *) (* P_MIN_WIDTH_DATA_SHFT = "164" *) 
(* P_NUM_COLS_WRITE_A = "1" *) (* P_NUM_COLS_WRITE_B = "1" *) (* P_NUM_ROWS_READ_A = "1" *) 
(* P_NUM_ROWS_READ_B = "1" *) (* P_NUM_ROWS_WRITE_A = "1" *) (* P_NUM_ROWS_WRITE_B = "1" *) 
(* P_SDP_WRITE_MODE = "yes" *) (* P_WIDTH_ADDR_LSB_READ_A = "0" *) (* P_WIDTH_ADDR_LSB_READ_B = "0" *) 
(* P_WIDTH_ADDR_LSB_WRITE_A = "0" *) (* P_WIDTH_ADDR_LSB_WRITE_B = "0" *) (* P_WIDTH_ADDR_READ_A = "14" *) 
(* P_WIDTH_ADDR_READ_B = "14" *) (* P_WIDTH_ADDR_WRITE_A = "14" *) (* P_WIDTH_ADDR_WRITE_B = "14" *) 
(* P_WIDTH_COL_WRITE_A = "164" *) (* P_WIDTH_COL_WRITE_B = "164" *) (* READ_DATA_WIDTH_A = "164" *) 
(* READ_DATA_WIDTH_B = "164" *) (* READ_LATENCY_A = "2" *) (* READ_LATENCY_B = "2" *) 
(* READ_RESET_VALUE_A = "0" *) (* READ_RESET_VALUE_B = "" *) (* RST_MODE_A = "SYNC" *) 
(* RST_MODE_B = "SYNC" *) (* SIM_ASSERT_CHK = "0" *) (* USE_EMBEDDED_CONSTRAINT = "0" *) 
(* USE_MEM_INIT = "0" *) (* VERSION = "0" *) (* WAKEUP_TIME = "0" *) 
(* WRITE_DATA_WIDTH_A = "164" *) (* WRITE_DATA_WIDTH_B = "164" *) (* WRITE_MODE_A = "2" *) 
(* WRITE_MODE_B = "1" *) (* XPM_MODULE = "TRUE" *) (* rsta_loop_iter = "164" *) 
(* rstb_loop_iter = "164" *) 
module axis_data_fifo_0_xpm_memory_base
   (sleep,
    clka,
    rsta,
    ena,
    regcea,
    wea,
    addra,
    dina,
    injectsbiterra,
    injectdbiterra,
    douta,
    sbiterra,
    dbiterra,
    clkb,
    rstb,
    enb,
    regceb,
    web,
    addrb,
    dinb,
    injectsbiterrb,
    injectdbiterrb,
    doutb,
    sbiterrb,
    dbiterrb);
  input sleep;
  input clka;
  input rsta;
  input ena;
  input regcea;
  input [0:0]wea;
  input [13:0]addra;
  input [163:0]dina;
  input injectsbiterra;
  input injectdbiterra;
  output [163:0]douta;
  output sbiterra;
  output dbiterra;
  input clkb;
  input rstb;
  input enb;
  input regceb;
  input [0:0]web;
  input [13:0]addrb;
  input [163:0]dinb;
  input injectsbiterrb;
  input injectdbiterrb;
  output [163:0]doutb;
  output sbiterrb;
  output dbiterrb;

  wire \<const0> ;
  wire [13:0]addra;
  wire [13:0]addrb;
  wire clka;
  wire [163:0]dina;
  wire [163:0]\^doutb ;
  wire enb;
  wire [163:0]\gen_rd_b.doutb_reg ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_0 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_1 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_100 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_101 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_102 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_103 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_104 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_105 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_106 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_107 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_108 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_109 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_110 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_111 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_112 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_113 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_114 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_115 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_116 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_117 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_118 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_119 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_120 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_121 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_122 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_123 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_124 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_125 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_126 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_127 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_128 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_129 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_130 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_131 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_132 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_133 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_134 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_135 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_136 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_137 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_138 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_139 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_140 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_141 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_142 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_143 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_144 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_145 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_146 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_147 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_148 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_149 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_150 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_151 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_152 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_153 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_154 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_155 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_156 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_157 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_158 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_159 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_16 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_160 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_161 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_162 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_163 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_164 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_165 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_166 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_167 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_168 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_169 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_17 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_170 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_171 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_172 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_173 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_174 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_175 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_176 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_177 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_178 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_179 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_18 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_180 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_181 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_182 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_183 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_184 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_185 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_186 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_187 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_188 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_189 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_19 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_190 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_191 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_192 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_193 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_194 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_195 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_196 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_197 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_198 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_199 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_2 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_20 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_200 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_201 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_202 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_203 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_204 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_205 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_206 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_207 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_208 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_209 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_21 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_210 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_211 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_212 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_213 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_214 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_215 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_216 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_217 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_218 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_219 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_22 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_220 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_221 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_222 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_223 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_224 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_225 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_226 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_227 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_228 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_229 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_23 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_230 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_231 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_232 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_233 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_234 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_235 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_236 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_237 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_238 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_239 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_24 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_240 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_241 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_242 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_243 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_244 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_245 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_246 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_247 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_248 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_249 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_25 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_250 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_251 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_252 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_253 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_254 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_255 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_256 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_257 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_258 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_259 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_26 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_260 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_261 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_262 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_263 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_264 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_265 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_266 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_267 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_268 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_269 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_27 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_270 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_271 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_272 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_273 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_274 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_275 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_276 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_277 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_278 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_279 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_28 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_280 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_281 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_282 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_283 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_284 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_285 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_286 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_287 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_288 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_289 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_29 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_290 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_291 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_292 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_293 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_294 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_295 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_296 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_297 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_298 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_299 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_3 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_30 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_300 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_301 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_302 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_303 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_304 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_305 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_306 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_307 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_308 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_309 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_31 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_310 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_311 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_312 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_313 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_314 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_315 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_316 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_317 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_318 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_319 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_32 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_320 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_321 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_322 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_323 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_324 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_325 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_326 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_327 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_328 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_329 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_33 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_330 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_331 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_332 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_333 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_334 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_335 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_336 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_337 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_338 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_339 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_34 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_340 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_341 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_342 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_343 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_344 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_345 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_346 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_347 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_348 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_349 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_35 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_36 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_37 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_38 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_39 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_4 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_40 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_41 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_42 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_43 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_44 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_45 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_46 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_47 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_48 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_49 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_494 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_495 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_496 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_497 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_498 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_499 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_5 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_50 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_500 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_501 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_502 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_503 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_504 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_505 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_506 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_507 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_508 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_509 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_51 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_510 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_511 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_52 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_53 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_54 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_55 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_56 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_57 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_58 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_59 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_6 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_60 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_61 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_62 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_63 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_64 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_65 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_66 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_67 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_68 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_69 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_7 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_70 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_71 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_72 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_73 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_74 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_75 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_76 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_77 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_78 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_79 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_8 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_80 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_81 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_82 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_83 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_84 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_85 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_86 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_87 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_88 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_89 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_9 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_90 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_91 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_92 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_93 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_94 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_95 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_96 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_97 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_98 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_99 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_0 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_1 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_100 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_101 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_102 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_103 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_104 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_105 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_106 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_107 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_108 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_109 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_110 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_111 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_112 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_113 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_114 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_115 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_116 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_117 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_118 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_119 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_120 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_121 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_122 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_123 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_124 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_125 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_126 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_127 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_128 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_129 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_130 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_131 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_132 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_133 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_134 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_135 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_136 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_137 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_138 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_139 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_140 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_141 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_142 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_143 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_144 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_145 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_146 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_147 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_148 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_149 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_150 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_151 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_152 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_153 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_154 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_155 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_156 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_157 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_158 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_159 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_16 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_160 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_161 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_162 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_163 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_164 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_165 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_166 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_167 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_168 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_169 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_17 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_170 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_171 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_172 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_173 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_174 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_175 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_176 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_177 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_178 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_179 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_18 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_180 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_181 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_182 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_183 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_184 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_185 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_186 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_187 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_188 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_189 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_19 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_190 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_191 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_192 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_193 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_194 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_195 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_196 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_197 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_198 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_199 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_2 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_20 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_200 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_201 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_202 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_203 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_204 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_205 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_206 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_207 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_208 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_209 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_21 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_210 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_211 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_212 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_213 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_214 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_215 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_216 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_217 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_218 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_219 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_22 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_220 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_221 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_222 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_223 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_224 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_225 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_226 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_227 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_228 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_229 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_23 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_230 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_231 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_232 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_233 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_234 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_235 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_236 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_237 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_238 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_239 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_24 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_240 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_241 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_242 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_243 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_244 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_245 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_246 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_247 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_248 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_249 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_25 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_250 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_251 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_252 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_253 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_254 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_255 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_256 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_257 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_258 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_259 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_26 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_260 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_261 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_262 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_263 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_264 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_265 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_266 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_267 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_268 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_269 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_27 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_270 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_271 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_272 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_273 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_274 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_275 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_276 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_277 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_278 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_279 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_28 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_280 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_281 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_282 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_283 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_284 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_285 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_286 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_287 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_288 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_289 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_29 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_290 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_291 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_292 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_293 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_294 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_295 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_296 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_297 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_298 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_299 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_3 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_30 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_300 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_301 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_302 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_303 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_304 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_305 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_306 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_307 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_308 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_309 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_31 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_310 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_311 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_312 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_313 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_314 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_315 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_316 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_317 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_318 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_319 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_32 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_320 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_321 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_322 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_323 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_324 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_325 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_326 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_327 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_328 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_329 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_33 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_330 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_331 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_332 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_333 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_334 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_335 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_336 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_337 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_338 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_339 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_34 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_340 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_341 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_342 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_343 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_344 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_345 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_346 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_347 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_348 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_349 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_35 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_36 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_37 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_38 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_39 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_4 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_40 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_41 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_42 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_43 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_44 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_45 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_46 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_47 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_48 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_49 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_494 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_495 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_496 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_497 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_498 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_499 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_5 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_50 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_500 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_501 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_502 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_503 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_504 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_505 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_506 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_507 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_508 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_509 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_51 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_510 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_511 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_52 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_53 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_54 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_55 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_56 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_57 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_58 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_59 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_6 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_60 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_61 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_62 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_63 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_64 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_65 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_66 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_67 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_68 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_69 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_7 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_70 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_71 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_72 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_73 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_74 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_75 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_76 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_77 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_78 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_79 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_8 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_80 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_81 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_82 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_83 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_84 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_85 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_86 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_87 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_88 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_89 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_9 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_90 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_91 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_92 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_93 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_94 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_95 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_96 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_97 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_98 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_99 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_0 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_1 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_100 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_101 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_102 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_103 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_104 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_105 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_106 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_107 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_108 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_109 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_110 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_111 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_112 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_113 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_114 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_115 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_116 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_117 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_118 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_119 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_120 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_121 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_122 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_123 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_124 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_125 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_126 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_127 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_128 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_129 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_130 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_131 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_132 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_133 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_134 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_135 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_136 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_137 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_138 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_139 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_140 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_141 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_142 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_143 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_144 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_145 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_146 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_147 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_148 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_149 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_150 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_151 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_152 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_153 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_154 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_155 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_156 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_157 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_158 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_159 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_16 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_160 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_161 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_162 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_163 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_164 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_165 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_166 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_167 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_168 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_169 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_17 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_170 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_171 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_172 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_173 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_174 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_175 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_176 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_177 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_178 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_179 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_18 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_180 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_181 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_182 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_183 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_184 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_185 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_186 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_187 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_188 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_189 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_19 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_190 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_191 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_192 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_193 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_194 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_195 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_196 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_197 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_198 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_199 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_2 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_20 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_200 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_201 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_202 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_203 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_204 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_205 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_206 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_207 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_208 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_209 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_21 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_210 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_211 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_212 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_213 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_214 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_215 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_216 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_217 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_218 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_219 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_22 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_220 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_221 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_222 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_223 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_224 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_225 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_226 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_227 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_228 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_229 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_23 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_230 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_231 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_232 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_233 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_234 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_235 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_236 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_237 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_238 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_239 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_24 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_240 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_241 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_242 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_243 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_244 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_245 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_246 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_247 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_248 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_249 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_25 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_250 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_251 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_252 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_253 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_254 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_255 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_256 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_257 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_258 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_259 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_26 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_260 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_261 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_262 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_263 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_264 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_265 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_266 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_267 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_268 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_269 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_27 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_270 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_271 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_272 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_273 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_274 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_275 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_276 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_277 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_278 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_279 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_28 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_280 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_281 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_282 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_283 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_284 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_285 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_286 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_287 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_288 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_289 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_29 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_290 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_291 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_292 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_293 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_294 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_295 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_296 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_297 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_298 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_299 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_3 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_30 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_300 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_301 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_302 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_303 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_304 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_305 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_306 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_307 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_308 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_309 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_31 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_310 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_311 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_312 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_313 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_314 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_315 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_316 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_317 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_318 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_319 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_32 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_320 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_321 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_322 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_323 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_324 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_325 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_326 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_327 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_328 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_329 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_33 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_330 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_331 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_332 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_333 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_334 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_335 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_336 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_337 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_338 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_339 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_34 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_340 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_341 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_342 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_343 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_344 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_345 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_346 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_347 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_348 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_349 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_35 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_36 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_37 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_38 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_39 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_4 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_40 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_41 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_42 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_43 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_44 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_45 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_46 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_47 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_48 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_49 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_494 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_495 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_496 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_497 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_498 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_499 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_5 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_50 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_500 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_501 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_502 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_503 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_504 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_505 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_506 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_507 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_508 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_509 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_51 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_510 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_511 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_52 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_53 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_54 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_55 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_56 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_57 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_58 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_59 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_6 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_60 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_61 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_62 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_63 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_64 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_65 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_66 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_67 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_68 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_69 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_7 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_70 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_71 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_72 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_73 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_74 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_75 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_76 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_77 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_78 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_79 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_8 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_80 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_81 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_82 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_83 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_84 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_85 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_86 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_87 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_88 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_89 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_9 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_90 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_91 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_92 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_93 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_94 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_95 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_96 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_97 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_98 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_99 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_0 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_1 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_100 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_101 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_102 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_103 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_104 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_105 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_106 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_107 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_108 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_109 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_110 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_111 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_112 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_113 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_114 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_115 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_116 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_117 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_118 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_119 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_120 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_121 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_122 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_123 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_124 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_125 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_126 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_127 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_128 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_129 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_130 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_131 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_132 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_133 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_134 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_135 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_136 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_137 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_138 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_139 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_140 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_141 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_142 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_143 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_144 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_145 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_146 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_147 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_148 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_149 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_150 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_151 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_152 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_153 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_154 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_155 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_156 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_157 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_158 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_159 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_16 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_160 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_161 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_162 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_163 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_164 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_165 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_166 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_167 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_168 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_169 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_17 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_170 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_171 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_172 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_173 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_174 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_175 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_176 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_177 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_178 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_179 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_18 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_180 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_181 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_182 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_183 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_184 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_185 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_186 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_187 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_188 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_189 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_19 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_190 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_191 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_192 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_193 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_194 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_195 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_196 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_197 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_198 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_199 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_2 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_20 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_200 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_201 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_202 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_203 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_204 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_205 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_206 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_207 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_208 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_209 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_21 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_210 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_211 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_212 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_213 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_214 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_215 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_216 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_217 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_218 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_219 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_22 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_220 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_221 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_222 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_223 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_224 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_225 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_226 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_227 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_228 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_229 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_23 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_230 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_231 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_232 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_233 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_234 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_235 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_236 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_237 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_238 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_239 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_24 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_240 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_241 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_242 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_243 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_244 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_245 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_246 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_247 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_248 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_249 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_25 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_250 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_251 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_252 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_253 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_254 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_255 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_256 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_257 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_258 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_259 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_26 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_260 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_261 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_262 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_263 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_264 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_265 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_266 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_267 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_268 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_269 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_27 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_270 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_271 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_272 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_273 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_274 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_275 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_276 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_277 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_278 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_279 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_28 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_280 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_281 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_282 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_283 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_284 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_285 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_286 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_287 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_288 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_289 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_29 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_290 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_291 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_292 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_293 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_294 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_295 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_296 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_297 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_298 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_299 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_3 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_30 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_300 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_301 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_302 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_303 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_304 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_305 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_306 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_307 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_308 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_309 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_31 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_310 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_311 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_312 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_313 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_314 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_315 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_316 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_317 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_318 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_319 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_32 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_320 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_321 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_322 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_323 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_324 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_325 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_326 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_327 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_328 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_329 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_33 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_330 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_331 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_332 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_333 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_334 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_335 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_336 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_337 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_338 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_339 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_34 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_340 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_341 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_342 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_343 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_344 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_345 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_346 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_347 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_348 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_349 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_35 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_36 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_37 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_38 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_39 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_4 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_40 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_41 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_42 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_43 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_44 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_45 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_46 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_47 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_48 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_49 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_494 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_495 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_496 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_497 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_498 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_499 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_5 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_50 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_500 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_501 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_502 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_503 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_504 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_505 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_506 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_507 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_508 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_509 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_51 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_510 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_511 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_52 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_53 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_54 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_55 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_56 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_57 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_58 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_59 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_6 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_60 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_61 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_62 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_63 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_64 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_65 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_66 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_67 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_68 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_69 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_7 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_70 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_71 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_72 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_73 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_74 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_75 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_76 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_77 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_78 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_79 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_8 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_80 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_81 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_82 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_83 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_84 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_85 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_86 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_87 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_88 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_89 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_9 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_90 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_91 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_92 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_93 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_94 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_95 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_96 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_97 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_98 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_99 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_0 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_1 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_100 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_101 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_102 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_103 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_104 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_105 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_106 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_107 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_108 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_109 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_110 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_111 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_112 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_113 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_114 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_115 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_116 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_117 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_118 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_119 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_120 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_121 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_122 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_123 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_124 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_125 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_126 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_127 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_128 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_129 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_130 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_131 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_132 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_133 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_134 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_135 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_136 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_137 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_138 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_139 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_140 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_141 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_142 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_143 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_144 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_145 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_146 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_147 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_148 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_149 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_150 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_151 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_152 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_153 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_154 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_155 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_156 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_157 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_158 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_159 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_16 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_160 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_161 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_162 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_163 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_164 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_165 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_166 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_167 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_168 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_169 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_17 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_170 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_171 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_172 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_173 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_174 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_175 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_176 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_177 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_178 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_179 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_18 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_180 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_181 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_182 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_183 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_184 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_185 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_186 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_187 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_188 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_189 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_19 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_190 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_191 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_192 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_193 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_194 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_195 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_196 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_197 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_198 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_199 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_2 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_20 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_200 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_201 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_202 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_203 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_204 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_205 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_206 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_207 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_208 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_209 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_21 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_210 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_211 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_212 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_213 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_214 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_215 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_216 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_217 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_218 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_219 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_22 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_220 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_221 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_222 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_223 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_224 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_225 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_226 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_227 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_228 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_229 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_23 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_230 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_231 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_232 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_233 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_234 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_235 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_236 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_237 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_238 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_239 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_24 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_240 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_241 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_242 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_243 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_244 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_245 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_246 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_247 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_248 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_249 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_25 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_250 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_251 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_252 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_253 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_254 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_255 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_256 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_257 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_258 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_259 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_26 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_260 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_261 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_262 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_263 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_264 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_265 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_266 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_267 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_268 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_269 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_27 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_270 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_271 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_272 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_273 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_274 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_275 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_276 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_277 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_278 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_279 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_28 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_280 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_281 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_282 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_283 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_284 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_285 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_286 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_287 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_288 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_289 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_29 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_290 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_291 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_292 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_293 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_294 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_295 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_296 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_297 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_298 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_299 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_3 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_30 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_300 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_301 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_302 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_303 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_304 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_305 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_306 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_307 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_308 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_309 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_31 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_310 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_311 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_312 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_313 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_314 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_315 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_316 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_317 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_318 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_319 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_32 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_320 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_321 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_322 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_323 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_324 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_325 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_326 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_327 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_328 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_329 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_33 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_330 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_331 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_332 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_333 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_334 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_335 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_336 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_337 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_338 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_339 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_34 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_340 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_341 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_342 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_343 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_344 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_345 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_346 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_347 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_348 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_349 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_35 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_36 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_37 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_38 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_39 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_4 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_40 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_41 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_42 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_43 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_44 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_45 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_46 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_47 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_48 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_49 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_494 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_495 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_496 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_497 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_498 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_499 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_5 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_50 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_500 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_501 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_502 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_503 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_504 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_505 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_506 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_507 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_508 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_509 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_51 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_510 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_511 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_52 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_53 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_54 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_55 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_56 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_57 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_58 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_59 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_6 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_60 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_61 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_62 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_63 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_64 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_65 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_66 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_67 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_68 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_69 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_7 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_70 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_71 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_72 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_73 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_74 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_75 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_76 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_77 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_78 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_79 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_8 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_80 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_81 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_82 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_83 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_84 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_85 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_86 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_87 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_88 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_89 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_9 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_90 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_91 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_92 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_93 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_94 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_95 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_96 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_97 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_98 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_99 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_0 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_1 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_100 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_101 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_102 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_103 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_104 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_105 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_106 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_107 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_108 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_109 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_110 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_111 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_112 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_113 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_114 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_115 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_116 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_117 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_118 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_119 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_120 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_121 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_122 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_123 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_124 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_125 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_126 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_127 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_128 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_129 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_130 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_131 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_132 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_133 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_134 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_135 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_136 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_137 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_138 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_139 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_140 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_141 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_142 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_143 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_144 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_145 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_146 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_147 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_148 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_149 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_150 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_151 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_152 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_153 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_154 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_155 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_156 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_157 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_158 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_159 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_16 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_160 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_161 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_162 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_163 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_164 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_165 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_166 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_167 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_168 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_169 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_17 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_170 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_171 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_172 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_173 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_174 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_175 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_176 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_177 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_178 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_179 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_18 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_180 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_181 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_182 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_183 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_184 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_185 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_186 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_187 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_188 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_189 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_19 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_190 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_191 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_192 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_193 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_194 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_195 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_196 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_197 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_198 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_199 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_2 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_20 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_200 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_201 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_202 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_203 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_204 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_205 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_206 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_207 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_208 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_209 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_21 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_210 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_211 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_212 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_213 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_214 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_215 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_216 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_217 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_218 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_219 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_22 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_220 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_221 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_222 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_223 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_224 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_225 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_226 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_227 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_228 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_229 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_23 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_230 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_231 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_232 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_233 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_234 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_235 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_236 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_237 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_238 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_239 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_24 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_240 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_241 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_242 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_243 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_244 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_245 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_246 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_247 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_248 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_249 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_25 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_250 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_251 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_252 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_253 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_254 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_255 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_256 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_257 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_258 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_259 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_26 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_260 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_261 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_262 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_263 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_264 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_265 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_266 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_267 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_268 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_269 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_27 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_270 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_271 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_272 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_273 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_274 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_275 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_276 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_277 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_278 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_279 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_28 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_280 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_281 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_282 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_283 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_284 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_285 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_286 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_287 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_288 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_289 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_29 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_290 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_291 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_292 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_293 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_294 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_295 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_296 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_297 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_298 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_299 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_3 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_30 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_300 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_301 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_302 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_303 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_304 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_305 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_306 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_307 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_308 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_309 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_31 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_310 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_311 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_312 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_313 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_314 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_315 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_316 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_317 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_318 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_319 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_32 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_320 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_321 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_322 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_323 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_324 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_325 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_326 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_327 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_328 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_329 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_33 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_330 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_331 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_332 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_333 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_334 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_335 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_336 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_337 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_338 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_339 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_34 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_340 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_341 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_342 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_343 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_344 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_345 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_346 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_347 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_348 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_349 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_35 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_36 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_37 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_38 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_39 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_4 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_40 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_41 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_42 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_43 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_44 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_45 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_46 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_47 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_48 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_49 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_494 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_495 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_496 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_497 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_498 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_499 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_5 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_50 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_500 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_501 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_502 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_503 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_504 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_505 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_506 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_507 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_508 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_509 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_51 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_510 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_511 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_52 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_53 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_54 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_55 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_56 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_57 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_58 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_59 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_6 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_60 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_61 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_62 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_63 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_64 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_65 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_66 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_67 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_68 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_69 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_7 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_70 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_71 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_72 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_73 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_74 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_75 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_76 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_77 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_78 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_79 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_8 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_80 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_81 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_82 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_83 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_84 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_85 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_86 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_87 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_88 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_89 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_9 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_90 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_91 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_92 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_93 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_94 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_95 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_96 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_97 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_98 ;
  wire \gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_99 ;
  wire regceb;
  wire rstb;
  wire sleep;
  wire [0:0]wea;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_0_DBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_0_DBITERR_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_0_RDACCESS_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_0_RDACCESS_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_0_SBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_0_SBITERR_B_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_0_DOUT_A_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_0_DOUT_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_DBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_DBITERR_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_RDACCESS_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_RDACCESS_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_SBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_SBITERR_B_UNCONNECTED ;
  wire [22:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_ADDR_A_UNCONNECTED ;
  wire [22:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_ADDR_B_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_DIN_A_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_DIN_B_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_DOUT_A_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_DOUT_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_DBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_DBITERR_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_RDACCESS_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_RDACCESS_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_SBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_SBITERR_B_UNCONNECTED ;
  wire [22:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_ADDR_A_UNCONNECTED ;
  wire [22:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_ADDR_B_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_DIN_A_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_DIN_B_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_DOUT_A_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_DOUT_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_DBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_DBITERR_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_EN_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_EN_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_RDACCESS_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_RDACCESS_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_RDB_WR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_RDB_WR_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_SBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_SBITERR_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_DBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_DBITERR_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_RDACCESS_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_RDACCESS_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_SBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_SBITERR_B_UNCONNECTED ;
  wire [22:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_ADDR_A_UNCONNECTED ;
  wire [22:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_ADDR_B_UNCONNECTED ;
  wire [22:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_ADDR_A_UNCONNECTED ;
  wire [22:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_ADDR_B_UNCONNECTED ;
  wire [8:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_BWE_A_UNCONNECTED ;
  wire [8:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_BWE_B_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_DIN_A_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_DIN_B_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_DOUT_A_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_DOUT_B_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_DIN_A_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_DIN_B_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_DOUT_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_4_DBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_4_DBITERR_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_4_RDACCESS_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_4_RDACCESS_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_4_SBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_4_SBITERR_B_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_4_DOUT_A_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_4_DOUT_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_DBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_DBITERR_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_RDACCESS_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_RDACCESS_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_SBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_SBITERR_B_UNCONNECTED ;
  wire [22:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_ADDR_A_UNCONNECTED ;
  wire [22:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_ADDR_B_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_DIN_A_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_DIN_B_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_DOUT_A_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_DOUT_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_DBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_DBITERR_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_RDACCESS_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_RDACCESS_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_SBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_SBITERR_B_UNCONNECTED ;
  wire [22:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_ADDR_A_UNCONNECTED ;
  wire [22:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_ADDR_B_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_DIN_A_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_DIN_B_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_DOUT_A_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_DOUT_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_DBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_DBITERR_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_EN_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_EN_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_RDACCESS_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_RDACCESS_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_RDB_WR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_RDB_WR_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_SBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_SBITERR_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_DBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_DBITERR_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_RDACCESS_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_RDACCESS_B_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_SBITERR_A_UNCONNECTED ;
  wire \NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_SBITERR_B_UNCONNECTED ;
  wire [22:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_ADDR_A_UNCONNECTED ;
  wire [22:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_ADDR_B_UNCONNECTED ;
  wire [22:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_ADDR_A_UNCONNECTED ;
  wire [22:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_ADDR_B_UNCONNECTED ;
  wire [8:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_BWE_A_UNCONNECTED ;
  wire [8:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_BWE_B_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_DIN_A_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_DIN_B_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_DOUT_A_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_DOUT_B_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_DIN_A_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_DIN_B_UNCONNECTED ;
  wire [71:57]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_DOUT_A_UNCONNECTED ;
  wire [71:0]\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_DOUT_B_UNCONNECTED ;

  assign dbiterra = \<const0> ;
  assign dbiterrb = \<const0> ;
  assign douta[163] = \<const0> ;
  assign douta[162] = \<const0> ;
  assign douta[161] = \<const0> ;
  assign douta[160] = \<const0> ;
  assign douta[159] = \<const0> ;
  assign douta[158] = \<const0> ;
  assign douta[157] = \<const0> ;
  assign douta[156] = \<const0> ;
  assign douta[155] = \<const0> ;
  assign douta[154] = \<const0> ;
  assign douta[153] = \<const0> ;
  assign douta[152] = \<const0> ;
  assign douta[151] = \<const0> ;
  assign douta[150] = \<const0> ;
  assign douta[149] = \<const0> ;
  assign douta[148] = \<const0> ;
  assign douta[147] = \<const0> ;
  assign douta[146] = \<const0> ;
  assign douta[145] = \<const0> ;
  assign douta[144] = \<const0> ;
  assign douta[143] = \<const0> ;
  assign douta[142] = \<const0> ;
  assign douta[141] = \<const0> ;
  assign douta[140] = \<const0> ;
  assign douta[139] = \<const0> ;
  assign douta[138] = \<const0> ;
  assign douta[137] = \<const0> ;
  assign douta[136] = \<const0> ;
  assign douta[135] = \<const0> ;
  assign douta[134] = \<const0> ;
  assign douta[133] = \<const0> ;
  assign douta[132] = \<const0> ;
  assign douta[131] = \<const0> ;
  assign douta[130] = \<const0> ;
  assign douta[129] = \<const0> ;
  assign douta[128] = \<const0> ;
  assign douta[127] = \<const0> ;
  assign douta[126] = \<const0> ;
  assign douta[125] = \<const0> ;
  assign douta[124] = \<const0> ;
  assign douta[123] = \<const0> ;
  assign douta[122] = \<const0> ;
  assign douta[121] = \<const0> ;
  assign douta[120] = \<const0> ;
  assign douta[119] = \<const0> ;
  assign douta[118] = \<const0> ;
  assign douta[117] = \<const0> ;
  assign douta[116] = \<const0> ;
  assign douta[115] = \<const0> ;
  assign douta[114] = \<const0> ;
  assign douta[113] = \<const0> ;
  assign douta[112] = \<const0> ;
  assign douta[111] = \<const0> ;
  assign douta[110] = \<const0> ;
  assign douta[109] = \<const0> ;
  assign douta[108] = \<const0> ;
  assign douta[107] = \<const0> ;
  assign douta[106] = \<const0> ;
  assign douta[105] = \<const0> ;
  assign douta[104] = \<const0> ;
  assign douta[103] = \<const0> ;
  assign douta[102] = \<const0> ;
  assign douta[101] = \<const0> ;
  assign douta[100] = \<const0> ;
  assign douta[99] = \<const0> ;
  assign douta[98] = \<const0> ;
  assign douta[97] = \<const0> ;
  assign douta[96] = \<const0> ;
  assign douta[95] = \<const0> ;
  assign douta[94] = \<const0> ;
  assign douta[93] = \<const0> ;
  assign douta[92] = \<const0> ;
  assign douta[91] = \<const0> ;
  assign douta[90] = \<const0> ;
  assign douta[89] = \<const0> ;
  assign douta[88] = \<const0> ;
  assign douta[87] = \<const0> ;
  assign douta[86] = \<const0> ;
  assign douta[85] = \<const0> ;
  assign douta[84] = \<const0> ;
  assign douta[83] = \<const0> ;
  assign douta[82] = \<const0> ;
  assign douta[81] = \<const0> ;
  assign douta[80] = \<const0> ;
  assign douta[79] = \<const0> ;
  assign douta[78] = \<const0> ;
  assign douta[77] = \<const0> ;
  assign douta[76] = \<const0> ;
  assign douta[75] = \<const0> ;
  assign douta[74] = \<const0> ;
  assign douta[73] = \<const0> ;
  assign douta[72] = \<const0> ;
  assign douta[71] = \<const0> ;
  assign douta[70] = \<const0> ;
  assign douta[69] = \<const0> ;
  assign douta[68] = \<const0> ;
  assign douta[67] = \<const0> ;
  assign douta[66] = \<const0> ;
  assign douta[65] = \<const0> ;
  assign douta[64] = \<const0> ;
  assign douta[63] = \<const0> ;
  assign douta[62] = \<const0> ;
  assign douta[61] = \<const0> ;
  assign douta[60] = \<const0> ;
  assign douta[59] = \<const0> ;
  assign douta[58] = \<const0> ;
  assign douta[57] = \<const0> ;
  assign douta[56] = \<const0> ;
  assign douta[55] = \<const0> ;
  assign douta[54] = \<const0> ;
  assign douta[53] = \<const0> ;
  assign douta[52] = \<const0> ;
  assign douta[51] = \<const0> ;
  assign douta[50] = \<const0> ;
  assign douta[49] = \<const0> ;
  assign douta[48] = \<const0> ;
  assign douta[47] = \<const0> ;
  assign douta[46] = \<const0> ;
  assign douta[45] = \<const0> ;
  assign douta[44] = \<const0> ;
  assign douta[43] = \<const0> ;
  assign douta[42] = \<const0> ;
  assign douta[41] = \<const0> ;
  assign douta[40] = \<const0> ;
  assign douta[39] = \<const0> ;
  assign douta[38] = \<const0> ;
  assign douta[37] = \<const0> ;
  assign douta[36] = \<const0> ;
  assign douta[35] = \<const0> ;
  assign douta[34] = \<const0> ;
  assign douta[33] = \<const0> ;
  assign douta[32] = \<const0> ;
  assign douta[31] = \<const0> ;
  assign douta[30] = \<const0> ;
  assign douta[29] = \<const0> ;
  assign douta[28] = \<const0> ;
  assign douta[27] = \<const0> ;
  assign douta[26] = \<const0> ;
  assign douta[25] = \<const0> ;
  assign douta[24] = \<const0> ;
  assign douta[23] = \<const0> ;
  assign douta[22] = \<const0> ;
  assign douta[21] = \<const0> ;
  assign douta[20] = \<const0> ;
  assign douta[19] = \<const0> ;
  assign douta[18] = \<const0> ;
  assign douta[17] = \<const0> ;
  assign douta[16] = \<const0> ;
  assign douta[15] = \<const0> ;
  assign douta[14] = \<const0> ;
  assign douta[13] = \<const0> ;
  assign douta[12] = \<const0> ;
  assign douta[11] = \<const0> ;
  assign douta[10] = \<const0> ;
  assign douta[9] = \<const0> ;
  assign douta[8] = \<const0> ;
  assign douta[7] = \<const0> ;
  assign douta[6] = \<const0> ;
  assign douta[5] = \<const0> ;
  assign douta[4] = \<const0> ;
  assign douta[3] = \<const0> ;
  assign douta[2] = \<const0> ;
  assign douta[1] = \<const0> ;
  assign douta[0] = \<const0> ;
  assign doutb[163] = \^doutb [163];
  assign doutb[162] = \<const0> ;
  assign doutb[161] = \<const0> ;
  assign doutb[160] = \<const0> ;
  assign doutb[159] = \<const0> ;
  assign doutb[158] = \<const0> ;
  assign doutb[157] = \<const0> ;
  assign doutb[156] = \<const0> ;
  assign doutb[155] = \<const0> ;
  assign doutb[154] = \<const0> ;
  assign doutb[153] = \<const0> ;
  assign doutb[152] = \<const0> ;
  assign doutb[151] = \<const0> ;
  assign doutb[150] = \<const0> ;
  assign doutb[149] = \<const0> ;
  assign doutb[148] = \<const0> ;
  assign doutb[147] = \<const0> ;
  assign doutb[146] = \<const0> ;
  assign doutb[145] = \<const0> ;
  assign doutb[144] = \<const0> ;
  assign doutb[143] = \<const0> ;
  assign doutb[142] = \<const0> ;
  assign doutb[141] = \<const0> ;
  assign doutb[140] = \<const0> ;
  assign doutb[139] = \<const0> ;
  assign doutb[138] = \<const0> ;
  assign doutb[137] = \<const0> ;
  assign doutb[136] = \<const0> ;
  assign doutb[135] = \<const0> ;
  assign doutb[134] = \<const0> ;
  assign doutb[133] = \<const0> ;
  assign doutb[132] = \<const0> ;
  assign doutb[131] = \<const0> ;
  assign doutb[130] = \<const0> ;
  assign doutb[129] = \<const0> ;
  assign doutb[128] = \<const0> ;
  assign doutb[127:0] = \^doutb [127:0];
  assign sbiterra = \<const0> ;
  assign sbiterrb = \<const0> ;
  GND GND
       (.G(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][0] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [0]),
        .Q(\^doutb [0]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][100] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [100]),
        .Q(\^doutb [100]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][101] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [101]),
        .Q(\^doutb [101]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][102] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [102]),
        .Q(\^doutb [102]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][103] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [103]),
        .Q(\^doutb [103]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][104] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [104]),
        .Q(\^doutb [104]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][105] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [105]),
        .Q(\^doutb [105]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][106] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [106]),
        .Q(\^doutb [106]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][107] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [107]),
        .Q(\^doutb [107]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][108] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [108]),
        .Q(\^doutb [108]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][109] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [109]),
        .Q(\^doutb [109]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][10] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [10]),
        .Q(\^doutb [10]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][110] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [110]),
        .Q(\^doutb [110]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][111] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [111]),
        .Q(\^doutb [111]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][112] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [112]),
        .Q(\^doutb [112]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][113] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [113]),
        .Q(\^doutb [113]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][114] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [114]),
        .Q(\^doutb [114]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][115] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [115]),
        .Q(\^doutb [115]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][116] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [116]),
        .Q(\^doutb [116]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][117] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [117]),
        .Q(\^doutb [117]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][118] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [118]),
        .Q(\^doutb [118]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][119] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [119]),
        .Q(\^doutb [119]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][11] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [11]),
        .Q(\^doutb [11]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][120] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [120]),
        .Q(\^doutb [120]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][121] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [121]),
        .Q(\^doutb [121]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][122] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [122]),
        .Q(\^doutb [122]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][123] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [123]),
        .Q(\^doutb [123]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][124] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [124]),
        .Q(\^doutb [124]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][125] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [125]),
        .Q(\^doutb [125]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][126] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [126]),
        .Q(\^doutb [126]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][127] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [127]),
        .Q(\^doutb [127]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][12] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [12]),
        .Q(\^doutb [12]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][13] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [13]),
        .Q(\^doutb [13]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][14] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [14]),
        .Q(\^doutb [14]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][15] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [15]),
        .Q(\^doutb [15]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][163] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [163]),
        .Q(\^doutb [163]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][16] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [16]),
        .Q(\^doutb [16]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][17] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [17]),
        .Q(\^doutb [17]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][18] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [18]),
        .Q(\^doutb [18]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][19] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [19]),
        .Q(\^doutb [19]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][1] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [1]),
        .Q(\^doutb [1]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][20] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [20]),
        .Q(\^doutb [20]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][21] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [21]),
        .Q(\^doutb [21]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][22] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [22]),
        .Q(\^doutb [22]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][23] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [23]),
        .Q(\^doutb [23]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][24] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [24]),
        .Q(\^doutb [24]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][25] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [25]),
        .Q(\^doutb [25]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][26] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [26]),
        .Q(\^doutb [26]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][27] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [27]),
        .Q(\^doutb [27]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][28] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [28]),
        .Q(\^doutb [28]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][29] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [29]),
        .Q(\^doutb [29]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][2] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [2]),
        .Q(\^doutb [2]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][30] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [30]),
        .Q(\^doutb [30]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][31] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [31]),
        .Q(\^doutb [31]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][32] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [32]),
        .Q(\^doutb [32]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][33] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [33]),
        .Q(\^doutb [33]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][34] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [34]),
        .Q(\^doutb [34]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][35] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [35]),
        .Q(\^doutb [35]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][36] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [36]),
        .Q(\^doutb [36]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][37] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [37]),
        .Q(\^doutb [37]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][38] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [38]),
        .Q(\^doutb [38]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][39] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [39]),
        .Q(\^doutb [39]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][3] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [3]),
        .Q(\^doutb [3]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][40] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [40]),
        .Q(\^doutb [40]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][41] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [41]),
        .Q(\^doutb [41]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][42] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [42]),
        .Q(\^doutb [42]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][43] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [43]),
        .Q(\^doutb [43]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][44] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [44]),
        .Q(\^doutb [44]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][45] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [45]),
        .Q(\^doutb [45]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][46] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [46]),
        .Q(\^doutb [46]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][47] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [47]),
        .Q(\^doutb [47]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][48] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [48]),
        .Q(\^doutb [48]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][49] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [49]),
        .Q(\^doutb [49]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][4] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [4]),
        .Q(\^doutb [4]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][50] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [50]),
        .Q(\^doutb [50]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][51] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [51]),
        .Q(\^doutb [51]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][52] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [52]),
        .Q(\^doutb [52]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][53] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [53]),
        .Q(\^doutb [53]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][54] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [54]),
        .Q(\^doutb [54]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][55] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [55]),
        .Q(\^doutb [55]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][56] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [56]),
        .Q(\^doutb [56]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][57] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [57]),
        .Q(\^doutb [57]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][58] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [58]),
        .Q(\^doutb [58]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][59] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [59]),
        .Q(\^doutb [59]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][5] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [5]),
        .Q(\^doutb [5]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][60] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [60]),
        .Q(\^doutb [60]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][61] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [61]),
        .Q(\^doutb [61]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][62] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [62]),
        .Q(\^doutb [62]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][63] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [63]),
        .Q(\^doutb [63]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][64] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [64]),
        .Q(\^doutb [64]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][65] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [65]),
        .Q(\^doutb [65]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][66] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [66]),
        .Q(\^doutb [66]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][67] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [67]),
        .Q(\^doutb [67]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][68] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [68]),
        .Q(\^doutb [68]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][69] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [69]),
        .Q(\^doutb [69]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][6] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [6]),
        .Q(\^doutb [6]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][70] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [70]),
        .Q(\^doutb [70]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][71] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [71]),
        .Q(\^doutb [71]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][72] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [72]),
        .Q(\^doutb [72]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][73] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [73]),
        .Q(\^doutb [73]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][74] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [74]),
        .Q(\^doutb [74]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][75] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [75]),
        .Q(\^doutb [75]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][76] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [76]),
        .Q(\^doutb [76]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][77] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [77]),
        .Q(\^doutb [77]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][78] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [78]),
        .Q(\^doutb [78]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][79] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [79]),
        .Q(\^doutb [79]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][7] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [7]),
        .Q(\^doutb [7]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][80] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [80]),
        .Q(\^doutb [80]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][81] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [81]),
        .Q(\^doutb [81]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][82] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [82]),
        .Q(\^doutb [82]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][83] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [83]),
        .Q(\^doutb [83]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][84] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [84]),
        .Q(\^doutb [84]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][85] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [85]),
        .Q(\^doutb [85]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][86] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [86]),
        .Q(\^doutb [86]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][87] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [87]),
        .Q(\^doutb [87]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][88] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [88]),
        .Q(\^doutb [88]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][89] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [89]),
        .Q(\^doutb [89]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][8] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [8]),
        .Q(\^doutb [8]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][90] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [90]),
        .Q(\^doutb [90]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][91] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [91]),
        .Q(\^doutb [91]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][92] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [92]),
        .Q(\^doutb [92]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][93] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [93]),
        .Q(\^doutb [93]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][94] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [94]),
        .Q(\^doutb [94]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][95] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [95]),
        .Q(\^doutb [95]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][96] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [96]),
        .Q(\^doutb [96]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][97] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [97]),
        .Q(\^doutb [97]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][98] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [98]),
        .Q(\^doutb [98]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][99] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [99]),
        .Q(\^doutb [99]),
        .R(rstb));
  FDRE #(
    .INIT(1'b0)) 
    \gen_rd_b.gen_doutb_pipe.doutb_pipe_reg[0][9] 
       (.C(clka),
        .CE(regceb),
        .D(\gen_rd_b.doutb_reg [9]),
        .Q(\^doutb [9]),
        .R(rstb));
  (* \MEM.PORTA.ADDRESS_BEGIN  = "0" *) 
  (* \MEM.PORTA.ADDRESS_END  = "4095" *) 
  (* \MEM.PORTA.DATA_LSB  = "0" *) 
  (* \MEM.PORTA.DATA_MSB  = "71" *) 
  (* \MEM.PORTB.ADDRESS_BEGIN  = "0" *) 
  (* \MEM.PORTB.ADDRESS_END  = "4095" *) 
  (* \MEM.PORTB.DATA_LSB  = "0" *) 
  (* \MEM.PORTB.DATA_MSB  = "71" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2686976" *) 
  (* RTL_RAM_NAME = "gen_wr_a.gen_word_narrow.mem" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "4095" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "71" *) 
  URAM288 #(
    .AVG_CONS_INACTIVE_CYCLES(10),
    .BWE_MODE_A("PARITY_INDEPENDENT"),
    .BWE_MODE_B("PARITY_INDEPENDENT"),
    .CASCADE_ORDER_A("FIRST"),
    .CASCADE_ORDER_B("FIRST"),
    .EN_ECC_RD_A("FALSE"),
    .EN_ECC_RD_B("FALSE"),
    .EN_ECC_WR_A("FALSE"),
    .EN_ECC_WR_B("FALSE"),
    .IREG_PRE_A("FALSE"),
    .IREG_PRE_B("FALSE"),
    .IS_CLK_INVERTED(1'b0),
    .IS_EN_A_INVERTED(1'b0),
    .IS_EN_B_INVERTED(1'b0),
    .IS_RDB_WR_A_INVERTED(1'b0),
    .IS_RDB_WR_B_INVERTED(1'b0),
    .IS_RST_A_INVERTED(1'b0),
    .IS_RST_B_INVERTED(1'b0),
    .MATRIX_ID("gen_wr_a.gen_word_narrow.mem_reg_B4_M0"),
    .NUM_UNIQUE_SELF_ADDR_A(4),
    .NUM_UNIQUE_SELF_ADDR_B(4),
    .NUM_URAM_IN_MATRIX(4),
    .OREG_A("FALSE"),
    .OREG_B("FALSE"),
    .OREG_ECC_A("FALSE"),
    .OREG_ECC_B("FALSE"),
    .REG_CAS_A("FALSE"),
    .REG_CAS_B("FALSE"),
    .RST_MODE_A("SYNC"),
    .RST_MODE_B("SYNC"),
    .SELF_ADDR_A(11'h000),
    .SELF_ADDR_B(11'h000),
    .SELF_MASK_A(11'h7FC),
    .SELF_MASK_B(11'h7FC),
    .USE_EXT_CE_A("FALSE"),
    .USE_EXT_CE_B("FALSE")) 
    \gen_wr_a.gen_word_narrow.mem_reg_uram_0 
       (.ADDR_A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addrb}),
        .ADDR_B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addra}),
        .BWE_A({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .BWE_B({wea,wea,wea,wea,wea,wea,wea,wea,wea}),
        .CAS_IN_ADDR_A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CAS_IN_ADDR_B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CAS_IN_BWE_A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CAS_IN_BWE_B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CAS_IN_DBITERR_A(1'b0),
        .CAS_IN_DBITERR_B(1'b0),
        .CAS_IN_DIN_A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CAS_IN_DIN_B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CAS_IN_DOUT_A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CAS_IN_DOUT_B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CAS_IN_EN_A(1'b0),
        .CAS_IN_EN_B(1'b0),
        .CAS_IN_RDACCESS_A(1'b0),
        .CAS_IN_RDACCESS_B(1'b0),
        .CAS_IN_RDB_WR_A(1'b0),
        .CAS_IN_RDB_WR_B(1'b0),
        .CAS_IN_SBITERR_A(1'b0),
        .CAS_IN_SBITERR_B(1'b0),
        .CAS_OUT_ADDR_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_16 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_17 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_18 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_19 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_20 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_21 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_22 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_23 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_24 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_25 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_26 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_27 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_28 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_29 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_30 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_31 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_32 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_33 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_34 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_35 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_36 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_37 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_38 }),
        .CAS_OUT_ADDR_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_39 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_40 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_41 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_42 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_43 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_44 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_45 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_46 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_47 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_48 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_49 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_50 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_51 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_52 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_53 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_54 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_55 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_56 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_57 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_58 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_59 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_60 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_61 }),
        .CAS_OUT_BWE_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_494 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_495 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_496 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_497 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_498 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_499 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_500 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_501 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_502 }),
        .CAS_OUT_BWE_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_503 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_504 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_505 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_506 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_507 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_508 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_509 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_510 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_511 }),
        .CAS_OUT_DBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_0 ),
        .CAS_OUT_DBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_1 ),
        .CAS_OUT_DIN_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_62 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_63 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_64 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_65 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_66 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_67 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_68 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_69 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_70 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_71 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_72 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_73 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_74 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_75 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_76 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_77 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_78 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_79 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_80 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_81 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_82 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_83 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_84 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_85 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_86 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_87 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_88 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_89 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_90 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_91 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_92 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_93 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_94 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_95 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_96 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_97 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_98 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_99 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_100 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_101 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_102 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_103 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_104 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_105 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_106 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_107 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_108 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_109 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_110 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_111 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_112 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_113 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_114 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_115 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_116 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_117 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_118 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_119 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_120 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_121 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_122 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_123 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_124 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_125 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_126 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_127 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_128 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_129 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_130 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_131 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_132 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_133 }),
        .CAS_OUT_DIN_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_134 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_135 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_136 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_137 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_138 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_139 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_140 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_141 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_142 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_143 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_144 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_145 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_146 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_147 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_148 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_149 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_150 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_151 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_152 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_153 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_154 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_155 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_156 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_157 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_158 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_159 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_160 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_161 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_162 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_163 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_164 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_165 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_166 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_167 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_168 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_169 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_170 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_171 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_172 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_173 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_174 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_175 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_176 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_177 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_178 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_179 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_180 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_181 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_182 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_183 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_184 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_185 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_186 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_187 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_188 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_189 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_190 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_191 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_192 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_193 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_194 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_195 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_196 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_197 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_198 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_199 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_200 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_201 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_202 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_203 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_204 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_205 }),
        .CAS_OUT_DOUT_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_206 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_207 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_208 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_209 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_210 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_211 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_212 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_213 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_214 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_215 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_216 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_217 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_218 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_219 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_220 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_221 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_222 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_223 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_224 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_225 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_226 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_227 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_228 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_229 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_230 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_231 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_232 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_233 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_234 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_235 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_236 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_237 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_238 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_239 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_240 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_241 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_242 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_243 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_244 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_245 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_246 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_247 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_248 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_249 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_250 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_251 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_252 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_253 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_254 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_255 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_256 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_257 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_258 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_259 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_260 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_261 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_262 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_263 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_264 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_265 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_266 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_267 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_268 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_269 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_270 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_271 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_272 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_273 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_274 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_275 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_276 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_277 }),
        .CAS_OUT_DOUT_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_278 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_279 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_280 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_281 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_282 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_283 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_284 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_285 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_286 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_287 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_288 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_289 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_290 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_291 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_292 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_293 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_294 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_295 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_296 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_297 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_298 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_299 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_300 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_301 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_302 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_303 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_304 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_305 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_306 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_307 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_308 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_309 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_310 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_311 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_312 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_313 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_314 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_315 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_316 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_317 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_318 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_319 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_320 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_321 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_322 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_323 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_324 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_325 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_326 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_327 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_328 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_329 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_330 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_331 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_332 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_333 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_334 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_335 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_336 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_337 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_338 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_339 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_340 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_341 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_342 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_343 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_344 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_345 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_346 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_347 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_348 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_349 }),
        .CAS_OUT_EN_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_2 ),
        .CAS_OUT_EN_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_3 ),
        .CAS_OUT_RDACCESS_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_4 ),
        .CAS_OUT_RDACCESS_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_5 ),
        .CAS_OUT_RDB_WR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_6 ),
        .CAS_OUT_RDB_WR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_7 ),
        .CAS_OUT_SBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_8 ),
        .CAS_OUT_SBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_9 ),
        .CLK(clka),
        .DBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_0_DBITERR_A_UNCONNECTED ),
        .DBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_0_DBITERR_B_UNCONNECTED ),
        .DIN_A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIN_B(dina[71:0]),
        .DOUT_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_0_DOUT_A_UNCONNECTED [71:0]),
        .DOUT_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_0_DOUT_B_UNCONNECTED [71:0]),
        .EN_A(enb),
        .EN_B(1'b1),
        .INJECT_DBITERR_A(1'b0),
        .INJECT_DBITERR_B(1'b0),
        .INJECT_SBITERR_A(1'b0),
        .INJECT_SBITERR_B(1'b0),
        .OREG_CE_A(1'b1),
        .OREG_CE_B(1'b1),
        .OREG_ECC_CE_A(1'b1),
        .OREG_ECC_CE_B(1'b1),
        .RDACCESS_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_0_RDACCESS_A_UNCONNECTED ),
        .RDACCESS_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_0_RDACCESS_B_UNCONNECTED ),
        .RDB_WR_A(1'b0),
        .RDB_WR_B(1'b1),
        .RST_A(1'b0),
        .RST_B(1'b0),
        .SBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_0_SBITERR_A_UNCONNECTED ),
        .SBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_0_SBITERR_B_UNCONNECTED ),
        .SLEEP(1'b0));
  (* \MEM.PORTA.ADDRESS_BEGIN  = "4096" *) 
  (* \MEM.PORTA.ADDRESS_END  = "8191" *) 
  (* \MEM.PORTA.DATA_LSB  = "0" *) 
  (* \MEM.PORTA.DATA_MSB  = "71" *) 
  (* \MEM.PORTB.ADDRESS_BEGIN  = "4096" *) 
  (* \MEM.PORTB.ADDRESS_END  = "8191" *) 
  (* \MEM.PORTB.DATA_LSB  = "0" *) 
  (* \MEM.PORTB.DATA_MSB  = "71" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2686976" *) 
  (* RTL_RAM_NAME = "gen_wr_a.gen_word_narrow.mem" *) 
  (* ram_addr_begin = "4096" *) 
  (* ram_addr_end = "8191" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "71" *) 
  URAM288 #(
    .AVG_CONS_INACTIVE_CYCLES(10),
    .BWE_MODE_A("PARITY_INDEPENDENT"),
    .BWE_MODE_B("PARITY_INDEPENDENT"),
    .CASCADE_ORDER_A("MIDDLE"),
    .CASCADE_ORDER_B("MIDDLE"),
    .EN_ECC_RD_A("FALSE"),
    .EN_ECC_RD_B("FALSE"),
    .EN_ECC_WR_A("FALSE"),
    .EN_ECC_WR_B("FALSE"),
    .IREG_PRE_A("FALSE"),
    .IREG_PRE_B("FALSE"),
    .IS_CLK_INVERTED(1'b0),
    .IS_EN_A_INVERTED(1'b0),
    .IS_EN_B_INVERTED(1'b0),
    .IS_RDB_WR_A_INVERTED(1'b0),
    .IS_RDB_WR_B_INVERTED(1'b0),
    .IS_RST_A_INVERTED(1'b0),
    .IS_RST_B_INVERTED(1'b0),
    .MATRIX_ID("gen_wr_a.gen_word_narrow.mem_reg_B4_M0"),
    .NUM_UNIQUE_SELF_ADDR_A(4),
    .NUM_UNIQUE_SELF_ADDR_B(4),
    .NUM_URAM_IN_MATRIX(4),
    .OREG_A("FALSE"),
    .OREG_B("FALSE"),
    .OREG_ECC_A("FALSE"),
    .OREG_ECC_B("FALSE"),
    .REG_CAS_A("FALSE"),
    .REG_CAS_B("FALSE"),
    .RST_MODE_A("SYNC"),
    .RST_MODE_B("SYNC"),
    .SELF_ADDR_A(11'h001),
    .SELF_ADDR_B(11'h001),
    .SELF_MASK_A(11'h7FC),
    .SELF_MASK_B(11'h7FC),
    .USE_EXT_CE_A("FALSE"),
    .USE_EXT_CE_B("FALSE")) 
    \gen_wr_a.gen_word_narrow.mem_reg_uram_1 
       (.ADDR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_ADDR_A_UNCONNECTED [22:0]),
        .ADDR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_ADDR_B_UNCONNECTED [22:0]),
        .BWE_A({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .BWE_B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CAS_IN_ADDR_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_16 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_17 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_18 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_19 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_20 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_21 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_22 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_23 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_24 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_25 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_26 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_27 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_28 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_29 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_30 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_31 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_32 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_33 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_34 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_35 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_36 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_37 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_38 }),
        .CAS_IN_ADDR_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_39 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_40 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_41 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_42 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_43 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_44 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_45 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_46 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_47 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_48 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_49 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_50 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_51 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_52 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_53 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_54 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_55 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_56 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_57 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_58 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_59 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_60 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_61 }),
        .CAS_IN_BWE_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_494 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_495 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_496 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_497 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_498 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_499 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_500 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_501 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_502 }),
        .CAS_IN_BWE_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_503 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_504 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_505 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_506 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_507 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_508 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_509 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_510 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_511 }),
        .CAS_IN_DBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_0 ),
        .CAS_IN_DBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_1 ),
        .CAS_IN_DIN_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_62 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_63 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_64 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_65 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_66 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_67 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_68 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_69 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_70 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_71 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_72 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_73 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_74 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_75 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_76 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_77 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_78 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_79 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_80 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_81 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_82 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_83 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_84 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_85 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_86 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_87 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_88 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_89 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_90 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_91 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_92 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_93 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_94 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_95 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_96 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_97 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_98 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_99 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_100 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_101 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_102 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_103 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_104 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_105 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_106 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_107 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_108 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_109 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_110 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_111 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_112 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_113 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_114 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_115 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_116 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_117 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_118 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_119 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_120 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_121 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_122 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_123 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_124 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_125 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_126 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_127 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_128 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_129 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_130 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_131 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_132 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_133 }),
        .CAS_IN_DIN_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_134 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_135 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_136 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_137 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_138 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_139 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_140 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_141 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_142 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_143 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_144 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_145 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_146 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_147 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_148 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_149 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_150 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_151 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_152 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_153 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_154 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_155 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_156 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_157 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_158 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_159 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_160 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_161 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_162 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_163 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_164 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_165 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_166 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_167 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_168 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_169 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_170 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_171 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_172 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_173 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_174 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_175 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_176 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_177 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_178 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_179 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_180 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_181 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_182 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_183 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_184 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_185 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_186 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_187 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_188 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_189 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_190 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_191 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_192 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_193 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_194 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_195 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_196 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_197 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_198 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_199 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_200 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_201 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_202 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_203 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_204 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_205 }),
        .CAS_IN_DOUT_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_206 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_207 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_208 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_209 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_210 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_211 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_212 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_213 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_214 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_215 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_216 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_217 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_218 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_219 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_220 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_221 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_222 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_223 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_224 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_225 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_226 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_227 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_228 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_229 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_230 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_231 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_232 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_233 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_234 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_235 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_236 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_237 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_238 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_239 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_240 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_241 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_242 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_243 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_244 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_245 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_246 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_247 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_248 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_249 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_250 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_251 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_252 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_253 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_254 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_255 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_256 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_257 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_258 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_259 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_260 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_261 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_262 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_263 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_264 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_265 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_266 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_267 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_268 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_269 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_270 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_271 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_272 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_273 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_274 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_275 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_276 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_277 }),
        .CAS_IN_DOUT_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_278 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_279 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_280 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_281 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_282 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_283 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_284 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_285 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_286 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_287 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_288 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_289 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_290 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_291 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_292 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_293 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_294 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_295 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_296 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_297 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_298 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_299 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_300 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_301 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_302 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_303 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_304 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_305 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_306 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_307 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_308 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_309 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_310 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_311 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_312 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_313 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_314 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_315 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_316 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_317 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_318 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_319 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_320 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_321 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_322 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_323 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_324 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_325 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_326 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_327 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_328 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_329 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_330 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_331 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_332 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_333 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_334 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_335 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_336 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_337 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_338 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_339 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_340 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_341 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_342 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_343 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_344 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_345 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_346 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_347 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_348 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_349 }),
        .CAS_IN_EN_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_2 ),
        .CAS_IN_EN_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_3 ),
        .CAS_IN_RDACCESS_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_4 ),
        .CAS_IN_RDACCESS_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_5 ),
        .CAS_IN_RDB_WR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_6 ),
        .CAS_IN_RDB_WR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_7 ),
        .CAS_IN_SBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_8 ),
        .CAS_IN_SBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_0_n_9 ),
        .CAS_OUT_ADDR_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_16 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_17 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_18 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_19 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_20 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_21 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_22 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_23 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_24 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_25 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_26 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_27 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_28 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_29 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_30 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_31 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_32 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_33 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_34 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_35 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_36 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_37 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_38 }),
        .CAS_OUT_ADDR_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_39 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_40 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_41 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_42 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_43 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_44 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_45 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_46 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_47 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_48 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_49 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_50 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_51 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_52 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_53 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_54 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_55 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_56 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_57 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_58 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_59 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_60 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_61 }),
        .CAS_OUT_BWE_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_494 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_495 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_496 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_497 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_498 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_499 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_500 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_501 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_502 }),
        .CAS_OUT_BWE_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_503 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_504 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_505 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_506 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_507 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_508 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_509 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_510 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_511 }),
        .CAS_OUT_DBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_0 ),
        .CAS_OUT_DBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_1 ),
        .CAS_OUT_DIN_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_62 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_63 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_64 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_65 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_66 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_67 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_68 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_69 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_70 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_71 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_72 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_73 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_74 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_75 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_76 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_77 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_78 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_79 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_80 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_81 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_82 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_83 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_84 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_85 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_86 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_87 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_88 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_89 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_90 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_91 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_92 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_93 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_94 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_95 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_96 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_97 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_98 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_99 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_100 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_101 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_102 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_103 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_104 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_105 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_106 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_107 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_108 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_109 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_110 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_111 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_112 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_113 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_114 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_115 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_116 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_117 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_118 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_119 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_120 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_121 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_122 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_123 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_124 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_125 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_126 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_127 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_128 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_129 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_130 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_131 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_132 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_133 }),
        .CAS_OUT_DIN_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_134 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_135 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_136 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_137 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_138 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_139 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_140 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_141 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_142 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_143 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_144 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_145 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_146 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_147 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_148 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_149 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_150 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_151 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_152 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_153 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_154 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_155 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_156 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_157 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_158 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_159 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_160 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_161 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_162 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_163 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_164 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_165 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_166 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_167 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_168 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_169 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_170 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_171 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_172 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_173 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_174 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_175 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_176 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_177 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_178 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_179 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_180 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_181 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_182 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_183 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_184 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_185 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_186 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_187 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_188 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_189 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_190 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_191 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_192 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_193 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_194 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_195 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_196 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_197 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_198 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_199 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_200 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_201 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_202 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_203 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_204 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_205 }),
        .CAS_OUT_DOUT_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_206 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_207 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_208 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_209 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_210 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_211 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_212 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_213 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_214 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_215 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_216 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_217 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_218 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_219 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_220 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_221 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_222 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_223 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_224 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_225 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_226 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_227 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_228 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_229 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_230 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_231 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_232 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_233 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_234 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_235 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_236 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_237 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_238 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_239 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_240 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_241 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_242 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_243 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_244 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_245 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_246 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_247 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_248 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_249 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_250 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_251 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_252 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_253 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_254 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_255 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_256 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_257 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_258 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_259 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_260 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_261 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_262 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_263 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_264 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_265 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_266 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_267 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_268 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_269 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_270 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_271 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_272 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_273 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_274 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_275 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_276 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_277 }),
        .CAS_OUT_DOUT_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_278 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_279 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_280 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_281 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_282 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_283 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_284 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_285 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_286 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_287 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_288 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_289 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_290 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_291 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_292 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_293 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_294 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_295 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_296 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_297 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_298 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_299 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_300 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_301 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_302 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_303 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_304 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_305 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_306 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_307 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_308 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_309 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_310 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_311 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_312 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_313 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_314 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_315 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_316 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_317 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_318 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_319 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_320 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_321 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_322 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_323 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_324 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_325 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_326 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_327 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_328 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_329 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_330 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_331 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_332 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_333 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_334 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_335 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_336 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_337 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_338 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_339 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_340 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_341 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_342 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_343 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_344 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_345 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_346 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_347 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_348 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_349 }),
        .CAS_OUT_EN_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_2 ),
        .CAS_OUT_EN_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_3 ),
        .CAS_OUT_RDACCESS_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_4 ),
        .CAS_OUT_RDACCESS_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_5 ),
        .CAS_OUT_RDB_WR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_6 ),
        .CAS_OUT_RDB_WR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_7 ),
        .CAS_OUT_SBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_8 ),
        .CAS_OUT_SBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_9 ),
        .CLK(clka),
        .DBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_DBITERR_A_UNCONNECTED ),
        .DBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_DBITERR_B_UNCONNECTED ),
        .DIN_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_DIN_A_UNCONNECTED [71:0]),
        .DIN_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_DIN_B_UNCONNECTED [71:0]),
        .DOUT_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_DOUT_A_UNCONNECTED [71:0]),
        .DOUT_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_DOUT_B_UNCONNECTED [71:0]),
        .EN_A(1'b1),
        .EN_B(1'b1),
        .INJECT_DBITERR_A(1'b0),
        .INJECT_DBITERR_B(1'b0),
        .INJECT_SBITERR_A(1'b0),
        .INJECT_SBITERR_B(1'b0),
        .OREG_CE_A(1'b1),
        .OREG_CE_B(1'b1),
        .OREG_ECC_CE_A(1'b1),
        .OREG_ECC_CE_B(1'b1),
        .RDACCESS_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_RDACCESS_A_UNCONNECTED ),
        .RDACCESS_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_RDACCESS_B_UNCONNECTED ),
        .RDB_WR_A(1'b1),
        .RDB_WR_B(1'b1),
        .RST_A(1'b0),
        .RST_B(1'b0),
        .SBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_SBITERR_A_UNCONNECTED ),
        .SBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_1_SBITERR_B_UNCONNECTED ),
        .SLEEP(1'b0));
  (* \MEM.PORTA.ADDRESS_BEGIN  = "8192" *) 
  (* \MEM.PORTA.ADDRESS_END  = "12287" *) 
  (* \MEM.PORTA.DATA_LSB  = "0" *) 
  (* \MEM.PORTA.DATA_MSB  = "71" *) 
  (* \MEM.PORTB.ADDRESS_BEGIN  = "8192" *) 
  (* \MEM.PORTB.ADDRESS_END  = "12287" *) 
  (* \MEM.PORTB.DATA_LSB  = "0" *) 
  (* \MEM.PORTB.DATA_MSB  = "71" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2686976" *) 
  (* RTL_RAM_NAME = "gen_wr_a.gen_word_narrow.mem" *) 
  (* ram_addr_begin = "8192" *) 
  (* ram_addr_end = "12287" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "71" *) 
  URAM288 #(
    .AVG_CONS_INACTIVE_CYCLES(10),
    .BWE_MODE_A("PARITY_INDEPENDENT"),
    .BWE_MODE_B("PARITY_INDEPENDENT"),
    .CASCADE_ORDER_A("MIDDLE"),
    .CASCADE_ORDER_B("MIDDLE"),
    .EN_ECC_RD_A("FALSE"),
    .EN_ECC_RD_B("FALSE"),
    .EN_ECC_WR_A("FALSE"),
    .EN_ECC_WR_B("FALSE"),
    .IREG_PRE_A("FALSE"),
    .IREG_PRE_B("FALSE"),
    .IS_CLK_INVERTED(1'b0),
    .IS_EN_A_INVERTED(1'b0),
    .IS_EN_B_INVERTED(1'b0),
    .IS_RDB_WR_A_INVERTED(1'b0),
    .IS_RDB_WR_B_INVERTED(1'b0),
    .IS_RST_A_INVERTED(1'b0),
    .IS_RST_B_INVERTED(1'b0),
    .MATRIX_ID("gen_wr_a.gen_word_narrow.mem_reg_B4_M0"),
    .NUM_UNIQUE_SELF_ADDR_A(4),
    .NUM_UNIQUE_SELF_ADDR_B(4),
    .NUM_URAM_IN_MATRIX(4),
    .OREG_A("FALSE"),
    .OREG_B("FALSE"),
    .OREG_ECC_A("FALSE"),
    .OREG_ECC_B("FALSE"),
    .REG_CAS_A("FALSE"),
    .REG_CAS_B("FALSE"),
    .RST_MODE_A("SYNC"),
    .RST_MODE_B("SYNC"),
    .SELF_ADDR_A(11'h002),
    .SELF_ADDR_B(11'h002),
    .SELF_MASK_A(11'h7FC),
    .SELF_MASK_B(11'h7FC),
    .USE_EXT_CE_A("FALSE"),
    .USE_EXT_CE_B("FALSE")) 
    \gen_wr_a.gen_word_narrow.mem_reg_uram_2 
       (.ADDR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_ADDR_A_UNCONNECTED [22:0]),
        .ADDR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_ADDR_B_UNCONNECTED [22:0]),
        .BWE_A({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .BWE_B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CAS_IN_ADDR_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_16 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_17 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_18 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_19 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_20 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_21 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_22 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_23 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_24 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_25 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_26 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_27 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_28 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_29 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_30 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_31 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_32 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_33 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_34 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_35 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_36 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_37 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_38 }),
        .CAS_IN_ADDR_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_39 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_40 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_41 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_42 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_43 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_44 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_45 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_46 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_47 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_48 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_49 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_50 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_51 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_52 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_53 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_54 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_55 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_56 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_57 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_58 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_59 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_60 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_61 }),
        .CAS_IN_BWE_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_494 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_495 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_496 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_497 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_498 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_499 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_500 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_501 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_502 }),
        .CAS_IN_BWE_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_503 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_504 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_505 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_506 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_507 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_508 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_509 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_510 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_511 }),
        .CAS_IN_DBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_0 ),
        .CAS_IN_DBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_1 ),
        .CAS_IN_DIN_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_62 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_63 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_64 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_65 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_66 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_67 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_68 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_69 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_70 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_71 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_72 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_73 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_74 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_75 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_76 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_77 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_78 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_79 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_80 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_81 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_82 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_83 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_84 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_85 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_86 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_87 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_88 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_89 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_90 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_91 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_92 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_93 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_94 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_95 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_96 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_97 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_98 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_99 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_100 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_101 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_102 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_103 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_104 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_105 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_106 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_107 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_108 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_109 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_110 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_111 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_112 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_113 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_114 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_115 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_116 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_117 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_118 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_119 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_120 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_121 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_122 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_123 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_124 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_125 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_126 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_127 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_128 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_129 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_130 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_131 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_132 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_133 }),
        .CAS_IN_DIN_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_134 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_135 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_136 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_137 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_138 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_139 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_140 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_141 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_142 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_143 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_144 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_145 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_146 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_147 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_148 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_149 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_150 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_151 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_152 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_153 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_154 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_155 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_156 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_157 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_158 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_159 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_160 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_161 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_162 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_163 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_164 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_165 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_166 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_167 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_168 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_169 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_170 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_171 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_172 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_173 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_174 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_175 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_176 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_177 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_178 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_179 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_180 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_181 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_182 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_183 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_184 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_185 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_186 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_187 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_188 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_189 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_190 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_191 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_192 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_193 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_194 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_195 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_196 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_197 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_198 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_199 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_200 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_201 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_202 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_203 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_204 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_205 }),
        .CAS_IN_DOUT_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_206 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_207 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_208 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_209 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_210 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_211 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_212 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_213 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_214 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_215 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_216 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_217 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_218 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_219 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_220 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_221 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_222 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_223 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_224 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_225 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_226 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_227 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_228 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_229 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_230 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_231 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_232 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_233 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_234 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_235 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_236 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_237 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_238 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_239 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_240 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_241 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_242 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_243 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_244 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_245 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_246 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_247 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_248 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_249 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_250 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_251 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_252 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_253 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_254 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_255 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_256 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_257 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_258 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_259 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_260 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_261 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_262 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_263 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_264 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_265 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_266 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_267 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_268 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_269 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_270 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_271 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_272 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_273 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_274 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_275 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_276 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_277 }),
        .CAS_IN_DOUT_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_278 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_279 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_280 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_281 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_282 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_283 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_284 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_285 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_286 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_287 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_288 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_289 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_290 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_291 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_292 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_293 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_294 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_295 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_296 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_297 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_298 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_299 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_300 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_301 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_302 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_303 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_304 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_305 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_306 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_307 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_308 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_309 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_310 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_311 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_312 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_313 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_314 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_315 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_316 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_317 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_318 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_319 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_320 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_321 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_322 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_323 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_324 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_325 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_326 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_327 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_328 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_329 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_330 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_331 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_332 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_333 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_334 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_335 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_336 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_337 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_338 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_339 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_340 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_341 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_342 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_343 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_344 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_345 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_346 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_347 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_348 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_349 }),
        .CAS_IN_EN_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_2 ),
        .CAS_IN_EN_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_3 ),
        .CAS_IN_RDACCESS_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_4 ),
        .CAS_IN_RDACCESS_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_5 ),
        .CAS_IN_RDB_WR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_6 ),
        .CAS_IN_RDB_WR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_7 ),
        .CAS_IN_SBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_8 ),
        .CAS_IN_SBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_1_n_9 ),
        .CAS_OUT_ADDR_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_16 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_17 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_18 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_19 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_20 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_21 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_22 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_23 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_24 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_25 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_26 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_27 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_28 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_29 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_30 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_31 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_32 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_33 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_34 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_35 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_36 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_37 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_38 }),
        .CAS_OUT_ADDR_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_39 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_40 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_41 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_42 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_43 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_44 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_45 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_46 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_47 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_48 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_49 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_50 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_51 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_52 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_53 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_54 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_55 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_56 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_57 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_58 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_59 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_60 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_61 }),
        .CAS_OUT_BWE_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_494 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_495 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_496 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_497 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_498 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_499 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_500 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_501 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_502 }),
        .CAS_OUT_BWE_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_503 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_504 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_505 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_506 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_507 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_508 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_509 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_510 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_511 }),
        .CAS_OUT_DBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_0 ),
        .CAS_OUT_DBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_1 ),
        .CAS_OUT_DIN_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_62 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_63 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_64 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_65 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_66 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_67 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_68 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_69 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_70 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_71 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_72 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_73 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_74 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_75 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_76 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_77 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_78 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_79 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_80 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_81 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_82 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_83 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_84 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_85 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_86 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_87 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_88 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_89 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_90 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_91 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_92 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_93 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_94 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_95 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_96 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_97 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_98 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_99 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_100 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_101 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_102 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_103 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_104 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_105 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_106 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_107 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_108 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_109 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_110 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_111 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_112 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_113 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_114 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_115 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_116 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_117 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_118 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_119 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_120 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_121 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_122 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_123 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_124 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_125 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_126 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_127 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_128 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_129 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_130 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_131 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_132 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_133 }),
        .CAS_OUT_DIN_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_134 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_135 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_136 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_137 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_138 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_139 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_140 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_141 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_142 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_143 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_144 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_145 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_146 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_147 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_148 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_149 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_150 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_151 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_152 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_153 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_154 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_155 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_156 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_157 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_158 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_159 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_160 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_161 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_162 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_163 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_164 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_165 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_166 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_167 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_168 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_169 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_170 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_171 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_172 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_173 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_174 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_175 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_176 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_177 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_178 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_179 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_180 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_181 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_182 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_183 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_184 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_185 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_186 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_187 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_188 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_189 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_190 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_191 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_192 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_193 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_194 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_195 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_196 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_197 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_198 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_199 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_200 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_201 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_202 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_203 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_204 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_205 }),
        .CAS_OUT_DOUT_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_206 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_207 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_208 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_209 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_210 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_211 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_212 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_213 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_214 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_215 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_216 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_217 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_218 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_219 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_220 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_221 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_222 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_223 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_224 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_225 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_226 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_227 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_228 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_229 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_230 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_231 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_232 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_233 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_234 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_235 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_236 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_237 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_238 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_239 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_240 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_241 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_242 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_243 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_244 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_245 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_246 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_247 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_248 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_249 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_250 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_251 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_252 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_253 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_254 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_255 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_256 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_257 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_258 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_259 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_260 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_261 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_262 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_263 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_264 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_265 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_266 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_267 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_268 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_269 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_270 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_271 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_272 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_273 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_274 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_275 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_276 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_277 }),
        .CAS_OUT_DOUT_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_278 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_279 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_280 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_281 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_282 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_283 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_284 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_285 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_286 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_287 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_288 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_289 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_290 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_291 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_292 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_293 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_294 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_295 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_296 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_297 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_298 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_299 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_300 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_301 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_302 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_303 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_304 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_305 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_306 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_307 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_308 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_309 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_310 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_311 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_312 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_313 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_314 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_315 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_316 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_317 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_318 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_319 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_320 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_321 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_322 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_323 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_324 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_325 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_326 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_327 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_328 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_329 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_330 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_331 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_332 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_333 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_334 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_335 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_336 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_337 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_338 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_339 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_340 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_341 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_342 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_343 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_344 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_345 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_346 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_347 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_348 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_349 }),
        .CAS_OUT_EN_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_2 ),
        .CAS_OUT_EN_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_3 ),
        .CAS_OUT_RDACCESS_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_4 ),
        .CAS_OUT_RDACCESS_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_5 ),
        .CAS_OUT_RDB_WR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_6 ),
        .CAS_OUT_RDB_WR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_7 ),
        .CAS_OUT_SBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_8 ),
        .CAS_OUT_SBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_9 ),
        .CLK(clka),
        .DBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_DBITERR_A_UNCONNECTED ),
        .DBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_DBITERR_B_UNCONNECTED ),
        .DIN_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_DIN_A_UNCONNECTED [71:0]),
        .DIN_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_DIN_B_UNCONNECTED [71:0]),
        .DOUT_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_DOUT_A_UNCONNECTED [71:0]),
        .DOUT_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_DOUT_B_UNCONNECTED [71:0]),
        .EN_A(1'b1),
        .EN_B(1'b1),
        .INJECT_DBITERR_A(1'b0),
        .INJECT_DBITERR_B(1'b0),
        .INJECT_SBITERR_A(1'b0),
        .INJECT_SBITERR_B(1'b0),
        .OREG_CE_A(1'b1),
        .OREG_CE_B(1'b1),
        .OREG_ECC_CE_A(1'b1),
        .OREG_ECC_CE_B(1'b1),
        .RDACCESS_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_RDACCESS_A_UNCONNECTED ),
        .RDACCESS_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_RDACCESS_B_UNCONNECTED ),
        .RDB_WR_A(1'b1),
        .RDB_WR_B(1'b1),
        .RST_A(1'b0),
        .RST_B(1'b0),
        .SBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_SBITERR_A_UNCONNECTED ),
        .SBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_2_SBITERR_B_UNCONNECTED ),
        .SLEEP(1'b0));
  (* \MEM.PORTA.ADDRESS_BEGIN  = "12288" *) 
  (* \MEM.PORTA.ADDRESS_END  = "16383" *) 
  (* \MEM.PORTA.DATA_LSB  = "0" *) 
  (* \MEM.PORTA.DATA_MSB  = "71" *) 
  (* \MEM.PORTB.ADDRESS_BEGIN  = "12288" *) 
  (* \MEM.PORTB.ADDRESS_END  = "16383" *) 
  (* \MEM.PORTB.DATA_LSB  = "0" *) 
  (* \MEM.PORTB.DATA_MSB  = "71" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2686976" *) 
  (* RTL_RAM_NAME = "gen_wr_a.gen_word_narrow.mem" *) 
  (* ram_addr_begin = "12288" *) 
  (* ram_addr_end = "16383" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "71" *) 
  URAM288 #(
    .AVG_CONS_INACTIVE_CYCLES(10),
    .BWE_MODE_A("PARITY_INDEPENDENT"),
    .BWE_MODE_B("PARITY_INDEPENDENT"),
    .CASCADE_ORDER_A("LAST"),
    .CASCADE_ORDER_B("LAST"),
    .EN_ECC_RD_A("FALSE"),
    .EN_ECC_RD_B("FALSE"),
    .EN_ECC_WR_A("FALSE"),
    .EN_ECC_WR_B("FALSE"),
    .IREG_PRE_A("FALSE"),
    .IREG_PRE_B("FALSE"),
    .IS_CLK_INVERTED(1'b0),
    .IS_EN_A_INVERTED(1'b0),
    .IS_EN_B_INVERTED(1'b0),
    .IS_RDB_WR_A_INVERTED(1'b0),
    .IS_RDB_WR_B_INVERTED(1'b0),
    .IS_RST_A_INVERTED(1'b0),
    .IS_RST_B_INVERTED(1'b0),
    .MATRIX_ID("gen_wr_a.gen_word_narrow.mem_reg_B4_M0"),
    .NUM_UNIQUE_SELF_ADDR_A(4),
    .NUM_UNIQUE_SELF_ADDR_B(4),
    .NUM_URAM_IN_MATRIX(4),
    .OREG_A("FALSE"),
    .OREG_B("FALSE"),
    .OREG_ECC_A("FALSE"),
    .OREG_ECC_B("FALSE"),
    .REG_CAS_A("FALSE"),
    .REG_CAS_B("FALSE"),
    .RST_MODE_A("SYNC"),
    .RST_MODE_B("SYNC"),
    .SELF_ADDR_A(11'h003),
    .SELF_ADDR_B(11'h003),
    .SELF_MASK_A(11'h7FC),
    .SELF_MASK_B(11'h7FC),
    .USE_EXT_CE_A("FALSE"),
    .USE_EXT_CE_B("FALSE")) 
    \gen_wr_a.gen_word_narrow.mem_reg_uram_3 
       (.ADDR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_ADDR_A_UNCONNECTED [22:0]),
        .ADDR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_ADDR_B_UNCONNECTED [22:0]),
        .BWE_A({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .BWE_B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CAS_IN_ADDR_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_16 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_17 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_18 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_19 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_20 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_21 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_22 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_23 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_24 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_25 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_26 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_27 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_28 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_29 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_30 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_31 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_32 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_33 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_34 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_35 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_36 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_37 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_38 }),
        .CAS_IN_ADDR_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_39 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_40 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_41 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_42 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_43 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_44 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_45 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_46 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_47 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_48 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_49 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_50 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_51 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_52 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_53 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_54 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_55 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_56 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_57 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_58 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_59 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_60 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_61 }),
        .CAS_IN_BWE_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_494 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_495 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_496 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_497 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_498 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_499 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_500 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_501 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_502 }),
        .CAS_IN_BWE_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_503 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_504 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_505 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_506 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_507 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_508 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_509 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_510 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_511 }),
        .CAS_IN_DBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_0 ),
        .CAS_IN_DBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_1 ),
        .CAS_IN_DIN_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_62 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_63 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_64 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_65 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_66 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_67 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_68 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_69 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_70 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_71 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_72 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_73 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_74 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_75 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_76 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_77 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_78 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_79 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_80 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_81 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_82 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_83 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_84 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_85 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_86 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_87 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_88 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_89 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_90 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_91 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_92 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_93 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_94 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_95 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_96 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_97 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_98 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_99 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_100 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_101 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_102 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_103 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_104 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_105 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_106 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_107 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_108 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_109 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_110 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_111 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_112 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_113 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_114 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_115 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_116 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_117 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_118 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_119 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_120 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_121 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_122 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_123 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_124 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_125 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_126 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_127 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_128 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_129 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_130 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_131 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_132 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_133 }),
        .CAS_IN_DIN_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_134 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_135 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_136 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_137 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_138 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_139 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_140 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_141 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_142 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_143 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_144 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_145 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_146 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_147 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_148 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_149 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_150 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_151 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_152 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_153 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_154 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_155 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_156 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_157 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_158 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_159 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_160 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_161 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_162 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_163 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_164 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_165 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_166 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_167 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_168 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_169 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_170 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_171 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_172 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_173 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_174 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_175 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_176 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_177 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_178 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_179 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_180 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_181 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_182 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_183 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_184 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_185 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_186 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_187 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_188 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_189 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_190 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_191 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_192 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_193 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_194 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_195 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_196 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_197 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_198 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_199 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_200 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_201 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_202 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_203 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_204 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_205 }),
        .CAS_IN_DOUT_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_206 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_207 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_208 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_209 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_210 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_211 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_212 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_213 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_214 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_215 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_216 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_217 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_218 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_219 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_220 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_221 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_222 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_223 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_224 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_225 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_226 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_227 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_228 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_229 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_230 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_231 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_232 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_233 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_234 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_235 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_236 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_237 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_238 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_239 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_240 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_241 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_242 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_243 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_244 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_245 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_246 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_247 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_248 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_249 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_250 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_251 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_252 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_253 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_254 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_255 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_256 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_257 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_258 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_259 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_260 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_261 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_262 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_263 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_264 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_265 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_266 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_267 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_268 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_269 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_270 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_271 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_272 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_273 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_274 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_275 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_276 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_277 }),
        .CAS_IN_DOUT_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_278 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_279 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_280 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_281 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_282 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_283 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_284 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_285 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_286 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_287 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_288 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_289 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_290 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_291 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_292 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_293 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_294 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_295 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_296 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_297 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_298 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_299 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_300 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_301 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_302 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_303 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_304 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_305 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_306 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_307 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_308 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_309 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_310 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_311 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_312 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_313 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_314 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_315 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_316 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_317 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_318 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_319 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_320 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_321 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_322 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_323 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_324 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_325 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_326 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_327 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_328 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_329 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_330 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_331 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_332 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_333 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_334 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_335 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_336 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_337 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_338 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_339 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_340 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_341 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_342 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_343 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_344 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_345 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_346 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_347 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_348 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_349 }),
        .CAS_IN_EN_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_2 ),
        .CAS_IN_EN_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_3 ),
        .CAS_IN_RDACCESS_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_4 ),
        .CAS_IN_RDACCESS_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_5 ),
        .CAS_IN_RDB_WR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_6 ),
        .CAS_IN_RDB_WR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_7 ),
        .CAS_IN_SBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_8 ),
        .CAS_IN_SBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_2_n_9 ),
        .CAS_OUT_ADDR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_ADDR_A_UNCONNECTED [22:0]),
        .CAS_OUT_ADDR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_ADDR_B_UNCONNECTED [22:0]),
        .CAS_OUT_BWE_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_BWE_A_UNCONNECTED [8:0]),
        .CAS_OUT_BWE_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_BWE_B_UNCONNECTED [8:0]),
        .CAS_OUT_DBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_DBITERR_A_UNCONNECTED ),
        .CAS_OUT_DBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_DBITERR_B_UNCONNECTED ),
        .CAS_OUT_DIN_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_DIN_A_UNCONNECTED [71:0]),
        .CAS_OUT_DIN_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_DIN_B_UNCONNECTED [71:0]),
        .CAS_OUT_DOUT_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_DOUT_A_UNCONNECTED [71:0]),
        .CAS_OUT_DOUT_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_DOUT_B_UNCONNECTED [71:0]),
        .CAS_OUT_EN_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_EN_A_UNCONNECTED ),
        .CAS_OUT_EN_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_EN_B_UNCONNECTED ),
        .CAS_OUT_RDACCESS_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_RDACCESS_A_UNCONNECTED ),
        .CAS_OUT_RDACCESS_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_RDACCESS_B_UNCONNECTED ),
        .CAS_OUT_RDB_WR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_RDB_WR_A_UNCONNECTED ),
        .CAS_OUT_RDB_WR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_RDB_WR_B_UNCONNECTED ),
        .CAS_OUT_SBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_SBITERR_A_UNCONNECTED ),
        .CAS_OUT_SBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_CAS_OUT_SBITERR_B_UNCONNECTED ),
        .CLK(clka),
        .DBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_DBITERR_A_UNCONNECTED ),
        .DBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_DBITERR_B_UNCONNECTED ),
        .DIN_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_DIN_A_UNCONNECTED [71:0]),
        .DIN_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_DIN_B_UNCONNECTED [71:0]),
        .DOUT_A(\gen_rd_b.doutb_reg [71:0]),
        .DOUT_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_DOUT_B_UNCONNECTED [71:0]),
        .EN_A(1'b1),
        .EN_B(1'b1),
        .INJECT_DBITERR_A(1'b0),
        .INJECT_DBITERR_B(1'b0),
        .INJECT_SBITERR_A(1'b0),
        .INJECT_SBITERR_B(1'b0),
        .OREG_CE_A(1'b1),
        .OREG_CE_B(1'b1),
        .OREG_ECC_CE_A(1'b1),
        .OREG_ECC_CE_B(1'b1),
        .RDACCESS_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_RDACCESS_A_UNCONNECTED ),
        .RDACCESS_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_RDACCESS_B_UNCONNECTED ),
        .RDB_WR_A(1'b1),
        .RDB_WR_B(1'b1),
        .RST_A(1'b0),
        .RST_B(1'b0),
        .SBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_SBITERR_A_UNCONNECTED ),
        .SBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_3_SBITERR_B_UNCONNECTED ),
        .SLEEP(1'b0));
  (* \MEM.PORTA.ADDRESS_BEGIN  = "0" *) 
  (* \MEM.PORTA.ADDRESS_END  = "4095" *) 
  (* \MEM.PORTA.DATA_LSB  = "72" *) 
  (* \MEM.PORTA.DATA_MSB  = "128" *) 
  (* \MEM.PORTB.ADDRESS_BEGIN  = "0" *) 
  (* \MEM.PORTB.ADDRESS_END  = "4095" *) 
  (* \MEM.PORTB.DATA_LSB  = "72" *) 
  (* \MEM.PORTB.DATA_MSB  = "128" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2686976" *) 
  (* RTL_RAM_NAME = "gen_wr_a.gen_word_narrow.mem" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "4095" *) 
  (* ram_slice_begin = "72" *) 
  (* ram_slice_end = "128" *) 
  URAM288 #(
    .AVG_CONS_INACTIVE_CYCLES(10),
    .BWE_MODE_A("PARITY_INTERLEAVED"),
    .BWE_MODE_B("PARITY_INTERLEAVED"),
    .CASCADE_ORDER_A("FIRST"),
    .CASCADE_ORDER_B("FIRST"),
    .EN_ECC_RD_A("FALSE"),
    .EN_ECC_RD_B("FALSE"),
    .EN_ECC_WR_A("FALSE"),
    .EN_ECC_WR_B("FALSE"),
    .IREG_PRE_A("FALSE"),
    .IREG_PRE_B("FALSE"),
    .IS_CLK_INVERTED(1'b0),
    .IS_EN_A_INVERTED(1'b0),
    .IS_EN_B_INVERTED(1'b0),
    .IS_RDB_WR_A_INVERTED(1'b0),
    .IS_RDB_WR_B_INVERTED(1'b0),
    .IS_RST_A_INVERTED(1'b0),
    .IS_RST_B_INVERTED(1'b0),
    .MATRIX_ID("gen_wr_a.gen_word_narrow.mem_reg_B4_M1"),
    .NUM_UNIQUE_SELF_ADDR_A(4),
    .NUM_UNIQUE_SELF_ADDR_B(4),
    .NUM_URAM_IN_MATRIX(4),
    .OREG_A("FALSE"),
    .OREG_B("FALSE"),
    .OREG_ECC_A("FALSE"),
    .OREG_ECC_B("FALSE"),
    .REG_CAS_A("FALSE"),
    .REG_CAS_B("FALSE"),
    .RST_MODE_A("SYNC"),
    .RST_MODE_B("SYNC"),
    .SELF_ADDR_A(11'h000),
    .SELF_ADDR_B(11'h000),
    .SELF_MASK_A(11'h7FC),
    .SELF_MASK_B(11'h7FC),
    .USE_EXT_CE_A("FALSE"),
    .USE_EXT_CE_B("FALSE")) 
    \gen_wr_a.gen_word_narrow.mem_reg_uram_4 
       (.ADDR_A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addrb}),
        .ADDR_B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addra}),
        .BWE_A({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .BWE_B({1'b1,wea,wea,wea,wea,wea,wea,wea,wea}),
        .CAS_IN_ADDR_A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CAS_IN_ADDR_B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CAS_IN_BWE_A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CAS_IN_BWE_B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CAS_IN_DBITERR_A(1'b0),
        .CAS_IN_DBITERR_B(1'b0),
        .CAS_IN_DIN_A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CAS_IN_DIN_B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CAS_IN_DOUT_A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CAS_IN_DOUT_B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CAS_IN_EN_A(1'b0),
        .CAS_IN_EN_B(1'b0),
        .CAS_IN_RDACCESS_A(1'b0),
        .CAS_IN_RDACCESS_B(1'b0),
        .CAS_IN_RDB_WR_A(1'b0),
        .CAS_IN_RDB_WR_B(1'b0),
        .CAS_IN_SBITERR_A(1'b0),
        .CAS_IN_SBITERR_B(1'b0),
        .CAS_OUT_ADDR_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_16 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_17 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_18 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_19 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_20 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_21 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_22 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_23 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_24 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_25 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_26 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_27 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_28 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_29 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_30 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_31 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_32 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_33 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_34 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_35 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_36 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_37 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_38 }),
        .CAS_OUT_ADDR_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_39 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_40 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_41 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_42 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_43 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_44 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_45 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_46 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_47 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_48 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_49 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_50 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_51 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_52 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_53 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_54 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_55 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_56 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_57 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_58 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_59 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_60 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_61 }),
        .CAS_OUT_BWE_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_494 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_495 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_496 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_497 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_498 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_499 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_500 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_501 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_502 }),
        .CAS_OUT_BWE_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_503 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_504 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_505 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_506 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_507 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_508 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_509 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_510 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_511 }),
        .CAS_OUT_DBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_0 ),
        .CAS_OUT_DBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_1 ),
        .CAS_OUT_DIN_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_62 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_63 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_64 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_65 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_66 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_67 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_68 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_69 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_70 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_71 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_72 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_73 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_74 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_75 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_76 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_77 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_78 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_79 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_80 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_81 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_82 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_83 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_84 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_85 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_86 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_87 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_88 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_89 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_90 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_91 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_92 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_93 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_94 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_95 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_96 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_97 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_98 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_99 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_100 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_101 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_102 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_103 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_104 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_105 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_106 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_107 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_108 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_109 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_110 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_111 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_112 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_113 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_114 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_115 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_116 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_117 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_118 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_119 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_120 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_121 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_122 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_123 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_124 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_125 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_126 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_127 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_128 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_129 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_130 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_131 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_132 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_133 }),
        .CAS_OUT_DIN_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_134 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_135 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_136 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_137 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_138 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_139 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_140 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_141 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_142 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_143 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_144 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_145 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_146 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_147 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_148 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_149 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_150 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_151 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_152 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_153 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_154 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_155 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_156 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_157 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_158 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_159 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_160 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_161 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_162 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_163 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_164 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_165 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_166 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_167 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_168 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_169 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_170 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_171 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_172 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_173 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_174 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_175 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_176 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_177 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_178 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_179 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_180 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_181 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_182 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_183 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_184 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_185 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_186 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_187 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_188 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_189 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_190 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_191 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_192 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_193 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_194 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_195 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_196 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_197 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_198 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_199 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_200 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_201 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_202 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_203 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_204 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_205 }),
        .CAS_OUT_DOUT_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_206 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_207 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_208 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_209 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_210 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_211 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_212 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_213 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_214 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_215 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_216 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_217 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_218 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_219 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_220 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_221 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_222 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_223 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_224 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_225 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_226 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_227 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_228 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_229 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_230 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_231 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_232 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_233 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_234 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_235 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_236 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_237 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_238 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_239 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_240 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_241 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_242 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_243 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_244 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_245 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_246 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_247 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_248 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_249 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_250 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_251 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_252 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_253 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_254 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_255 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_256 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_257 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_258 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_259 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_260 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_261 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_262 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_263 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_264 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_265 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_266 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_267 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_268 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_269 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_270 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_271 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_272 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_273 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_274 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_275 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_276 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_277 }),
        .CAS_OUT_DOUT_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_278 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_279 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_280 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_281 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_282 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_283 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_284 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_285 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_286 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_287 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_288 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_289 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_290 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_291 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_292 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_293 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_294 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_295 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_296 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_297 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_298 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_299 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_300 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_301 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_302 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_303 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_304 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_305 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_306 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_307 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_308 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_309 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_310 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_311 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_312 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_313 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_314 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_315 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_316 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_317 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_318 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_319 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_320 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_321 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_322 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_323 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_324 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_325 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_326 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_327 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_328 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_329 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_330 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_331 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_332 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_333 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_334 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_335 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_336 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_337 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_338 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_339 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_340 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_341 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_342 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_343 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_344 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_345 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_346 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_347 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_348 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_349 }),
        .CAS_OUT_EN_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_2 ),
        .CAS_OUT_EN_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_3 ),
        .CAS_OUT_RDACCESS_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_4 ),
        .CAS_OUT_RDACCESS_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_5 ),
        .CAS_OUT_RDB_WR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_6 ),
        .CAS_OUT_RDB_WR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_7 ),
        .CAS_OUT_SBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_8 ),
        .CAS_OUT_SBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_9 ),
        .CLK(clka),
        .DBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_4_DBITERR_A_UNCONNECTED ),
        .DBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_4_DBITERR_B_UNCONNECTED ),
        .DIN_A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIN_B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,dina[163],dina[127:72]}),
        .DOUT_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_4_DOUT_A_UNCONNECTED [71:0]),
        .DOUT_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_4_DOUT_B_UNCONNECTED [71:0]),
        .EN_A(enb),
        .EN_B(1'b1),
        .INJECT_DBITERR_A(1'b0),
        .INJECT_DBITERR_B(1'b0),
        .INJECT_SBITERR_A(1'b0),
        .INJECT_SBITERR_B(1'b0),
        .OREG_CE_A(1'b1),
        .OREG_CE_B(1'b1),
        .OREG_ECC_CE_A(1'b1),
        .OREG_ECC_CE_B(1'b1),
        .RDACCESS_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_4_RDACCESS_A_UNCONNECTED ),
        .RDACCESS_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_4_RDACCESS_B_UNCONNECTED ),
        .RDB_WR_A(1'b0),
        .RDB_WR_B(1'b1),
        .RST_A(1'b0),
        .RST_B(1'b0),
        .SBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_4_SBITERR_A_UNCONNECTED ),
        .SBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_4_SBITERR_B_UNCONNECTED ),
        .SLEEP(1'b0));
  (* \MEM.PORTA.ADDRESS_BEGIN  = "4096" *) 
  (* \MEM.PORTA.ADDRESS_END  = "8191" *) 
  (* \MEM.PORTA.DATA_LSB  = "72" *) 
  (* \MEM.PORTA.DATA_MSB  = "128" *) 
  (* \MEM.PORTB.ADDRESS_BEGIN  = "4096" *) 
  (* \MEM.PORTB.ADDRESS_END  = "8191" *) 
  (* \MEM.PORTB.DATA_LSB  = "72" *) 
  (* \MEM.PORTB.DATA_MSB  = "128" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2686976" *) 
  (* RTL_RAM_NAME = "gen_wr_a.gen_word_narrow.mem" *) 
  (* ram_addr_begin = "4096" *) 
  (* ram_addr_end = "8191" *) 
  (* ram_slice_begin = "72" *) 
  (* ram_slice_end = "128" *) 
  URAM288 #(
    .AVG_CONS_INACTIVE_CYCLES(10),
    .BWE_MODE_A("PARITY_INTERLEAVED"),
    .BWE_MODE_B("PARITY_INTERLEAVED"),
    .CASCADE_ORDER_A("MIDDLE"),
    .CASCADE_ORDER_B("MIDDLE"),
    .EN_ECC_RD_A("FALSE"),
    .EN_ECC_RD_B("FALSE"),
    .EN_ECC_WR_A("FALSE"),
    .EN_ECC_WR_B("FALSE"),
    .IREG_PRE_A("FALSE"),
    .IREG_PRE_B("FALSE"),
    .IS_CLK_INVERTED(1'b0),
    .IS_EN_A_INVERTED(1'b0),
    .IS_EN_B_INVERTED(1'b0),
    .IS_RDB_WR_A_INVERTED(1'b0),
    .IS_RDB_WR_B_INVERTED(1'b0),
    .IS_RST_A_INVERTED(1'b0),
    .IS_RST_B_INVERTED(1'b0),
    .MATRIX_ID("gen_wr_a.gen_word_narrow.mem_reg_B4_M1"),
    .NUM_UNIQUE_SELF_ADDR_A(4),
    .NUM_UNIQUE_SELF_ADDR_B(4),
    .NUM_URAM_IN_MATRIX(4),
    .OREG_A("FALSE"),
    .OREG_B("FALSE"),
    .OREG_ECC_A("FALSE"),
    .OREG_ECC_B("FALSE"),
    .REG_CAS_A("FALSE"),
    .REG_CAS_B("FALSE"),
    .RST_MODE_A("SYNC"),
    .RST_MODE_B("SYNC"),
    .SELF_ADDR_A(11'h001),
    .SELF_ADDR_B(11'h001),
    .SELF_MASK_A(11'h7FC),
    .SELF_MASK_B(11'h7FC),
    .USE_EXT_CE_A("FALSE"),
    .USE_EXT_CE_B("FALSE")) 
    \gen_wr_a.gen_word_narrow.mem_reg_uram_5 
       (.ADDR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_ADDR_A_UNCONNECTED [22:0]),
        .ADDR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_ADDR_B_UNCONNECTED [22:0]),
        .BWE_A({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .BWE_B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CAS_IN_ADDR_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_16 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_17 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_18 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_19 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_20 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_21 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_22 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_23 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_24 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_25 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_26 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_27 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_28 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_29 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_30 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_31 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_32 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_33 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_34 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_35 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_36 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_37 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_38 }),
        .CAS_IN_ADDR_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_39 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_40 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_41 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_42 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_43 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_44 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_45 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_46 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_47 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_48 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_49 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_50 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_51 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_52 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_53 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_54 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_55 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_56 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_57 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_58 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_59 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_60 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_61 }),
        .CAS_IN_BWE_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_494 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_495 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_496 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_497 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_498 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_499 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_500 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_501 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_502 }),
        .CAS_IN_BWE_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_503 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_504 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_505 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_506 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_507 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_508 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_509 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_510 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_511 }),
        .CAS_IN_DBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_0 ),
        .CAS_IN_DBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_1 ),
        .CAS_IN_DIN_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_62 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_63 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_64 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_65 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_66 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_67 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_68 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_69 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_70 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_71 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_72 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_73 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_74 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_75 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_76 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_77 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_78 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_79 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_80 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_81 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_82 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_83 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_84 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_85 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_86 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_87 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_88 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_89 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_90 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_91 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_92 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_93 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_94 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_95 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_96 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_97 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_98 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_99 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_100 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_101 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_102 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_103 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_104 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_105 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_106 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_107 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_108 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_109 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_110 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_111 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_112 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_113 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_114 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_115 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_116 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_117 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_118 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_119 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_120 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_121 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_122 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_123 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_124 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_125 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_126 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_127 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_128 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_129 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_130 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_131 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_132 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_133 }),
        .CAS_IN_DIN_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_134 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_135 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_136 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_137 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_138 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_139 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_140 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_141 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_142 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_143 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_144 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_145 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_146 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_147 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_148 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_149 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_150 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_151 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_152 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_153 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_154 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_155 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_156 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_157 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_158 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_159 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_160 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_161 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_162 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_163 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_164 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_165 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_166 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_167 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_168 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_169 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_170 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_171 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_172 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_173 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_174 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_175 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_176 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_177 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_178 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_179 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_180 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_181 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_182 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_183 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_184 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_185 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_186 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_187 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_188 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_189 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_190 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_191 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_192 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_193 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_194 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_195 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_196 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_197 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_198 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_199 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_200 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_201 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_202 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_203 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_204 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_205 }),
        .CAS_IN_DOUT_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_206 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_207 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_208 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_209 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_210 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_211 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_212 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_213 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_214 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_215 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_216 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_217 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_218 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_219 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_220 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_221 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_222 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_223 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_224 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_225 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_226 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_227 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_228 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_229 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_230 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_231 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_232 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_233 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_234 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_235 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_236 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_237 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_238 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_239 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_240 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_241 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_242 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_243 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_244 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_245 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_246 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_247 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_248 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_249 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_250 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_251 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_252 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_253 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_254 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_255 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_256 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_257 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_258 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_259 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_260 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_261 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_262 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_263 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_264 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_265 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_266 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_267 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_268 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_269 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_270 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_271 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_272 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_273 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_274 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_275 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_276 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_277 }),
        .CAS_IN_DOUT_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_278 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_279 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_280 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_281 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_282 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_283 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_284 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_285 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_286 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_287 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_288 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_289 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_290 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_291 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_292 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_293 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_294 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_295 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_296 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_297 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_298 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_299 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_300 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_301 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_302 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_303 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_304 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_305 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_306 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_307 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_308 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_309 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_310 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_311 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_312 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_313 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_314 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_315 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_316 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_317 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_318 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_319 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_320 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_321 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_322 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_323 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_324 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_325 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_326 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_327 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_328 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_329 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_330 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_331 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_332 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_333 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_334 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_335 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_336 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_337 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_338 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_339 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_340 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_341 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_342 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_343 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_344 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_345 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_346 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_347 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_348 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_349 }),
        .CAS_IN_EN_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_2 ),
        .CAS_IN_EN_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_3 ),
        .CAS_IN_RDACCESS_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_4 ),
        .CAS_IN_RDACCESS_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_5 ),
        .CAS_IN_RDB_WR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_6 ),
        .CAS_IN_RDB_WR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_7 ),
        .CAS_IN_SBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_8 ),
        .CAS_IN_SBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_4_n_9 ),
        .CAS_OUT_ADDR_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_16 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_17 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_18 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_19 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_20 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_21 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_22 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_23 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_24 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_25 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_26 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_27 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_28 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_29 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_30 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_31 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_32 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_33 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_34 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_35 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_36 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_37 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_38 }),
        .CAS_OUT_ADDR_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_39 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_40 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_41 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_42 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_43 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_44 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_45 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_46 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_47 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_48 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_49 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_50 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_51 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_52 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_53 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_54 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_55 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_56 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_57 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_58 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_59 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_60 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_61 }),
        .CAS_OUT_BWE_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_494 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_495 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_496 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_497 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_498 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_499 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_500 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_501 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_502 }),
        .CAS_OUT_BWE_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_503 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_504 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_505 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_506 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_507 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_508 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_509 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_510 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_511 }),
        .CAS_OUT_DBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_0 ),
        .CAS_OUT_DBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_1 ),
        .CAS_OUT_DIN_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_62 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_63 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_64 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_65 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_66 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_67 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_68 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_69 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_70 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_71 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_72 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_73 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_74 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_75 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_76 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_77 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_78 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_79 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_80 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_81 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_82 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_83 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_84 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_85 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_86 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_87 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_88 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_89 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_90 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_91 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_92 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_93 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_94 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_95 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_96 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_97 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_98 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_99 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_100 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_101 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_102 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_103 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_104 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_105 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_106 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_107 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_108 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_109 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_110 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_111 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_112 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_113 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_114 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_115 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_116 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_117 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_118 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_119 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_120 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_121 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_122 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_123 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_124 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_125 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_126 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_127 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_128 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_129 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_130 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_131 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_132 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_133 }),
        .CAS_OUT_DIN_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_134 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_135 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_136 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_137 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_138 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_139 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_140 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_141 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_142 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_143 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_144 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_145 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_146 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_147 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_148 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_149 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_150 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_151 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_152 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_153 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_154 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_155 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_156 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_157 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_158 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_159 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_160 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_161 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_162 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_163 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_164 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_165 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_166 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_167 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_168 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_169 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_170 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_171 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_172 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_173 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_174 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_175 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_176 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_177 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_178 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_179 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_180 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_181 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_182 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_183 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_184 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_185 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_186 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_187 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_188 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_189 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_190 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_191 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_192 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_193 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_194 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_195 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_196 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_197 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_198 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_199 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_200 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_201 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_202 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_203 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_204 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_205 }),
        .CAS_OUT_DOUT_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_206 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_207 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_208 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_209 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_210 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_211 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_212 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_213 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_214 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_215 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_216 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_217 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_218 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_219 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_220 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_221 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_222 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_223 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_224 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_225 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_226 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_227 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_228 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_229 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_230 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_231 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_232 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_233 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_234 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_235 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_236 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_237 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_238 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_239 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_240 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_241 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_242 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_243 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_244 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_245 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_246 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_247 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_248 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_249 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_250 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_251 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_252 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_253 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_254 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_255 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_256 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_257 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_258 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_259 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_260 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_261 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_262 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_263 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_264 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_265 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_266 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_267 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_268 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_269 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_270 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_271 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_272 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_273 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_274 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_275 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_276 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_277 }),
        .CAS_OUT_DOUT_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_278 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_279 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_280 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_281 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_282 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_283 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_284 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_285 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_286 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_287 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_288 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_289 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_290 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_291 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_292 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_293 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_294 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_295 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_296 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_297 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_298 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_299 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_300 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_301 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_302 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_303 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_304 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_305 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_306 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_307 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_308 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_309 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_310 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_311 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_312 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_313 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_314 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_315 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_316 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_317 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_318 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_319 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_320 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_321 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_322 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_323 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_324 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_325 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_326 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_327 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_328 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_329 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_330 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_331 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_332 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_333 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_334 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_335 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_336 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_337 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_338 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_339 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_340 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_341 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_342 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_343 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_344 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_345 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_346 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_347 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_348 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_349 }),
        .CAS_OUT_EN_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_2 ),
        .CAS_OUT_EN_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_3 ),
        .CAS_OUT_RDACCESS_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_4 ),
        .CAS_OUT_RDACCESS_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_5 ),
        .CAS_OUT_RDB_WR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_6 ),
        .CAS_OUT_RDB_WR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_7 ),
        .CAS_OUT_SBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_8 ),
        .CAS_OUT_SBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_9 ),
        .CLK(clka),
        .DBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_DBITERR_A_UNCONNECTED ),
        .DBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_DBITERR_B_UNCONNECTED ),
        .DIN_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_DIN_A_UNCONNECTED [71:0]),
        .DIN_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_DIN_B_UNCONNECTED [71:0]),
        .DOUT_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_DOUT_A_UNCONNECTED [71:0]),
        .DOUT_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_DOUT_B_UNCONNECTED [71:0]),
        .EN_A(1'b1),
        .EN_B(1'b1),
        .INJECT_DBITERR_A(1'b0),
        .INJECT_DBITERR_B(1'b0),
        .INJECT_SBITERR_A(1'b0),
        .INJECT_SBITERR_B(1'b0),
        .OREG_CE_A(1'b1),
        .OREG_CE_B(1'b1),
        .OREG_ECC_CE_A(1'b1),
        .OREG_ECC_CE_B(1'b1),
        .RDACCESS_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_RDACCESS_A_UNCONNECTED ),
        .RDACCESS_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_RDACCESS_B_UNCONNECTED ),
        .RDB_WR_A(1'b1),
        .RDB_WR_B(1'b1),
        .RST_A(1'b0),
        .RST_B(1'b0),
        .SBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_SBITERR_A_UNCONNECTED ),
        .SBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_5_SBITERR_B_UNCONNECTED ),
        .SLEEP(1'b0));
  (* \MEM.PORTA.ADDRESS_BEGIN  = "8192" *) 
  (* \MEM.PORTA.ADDRESS_END  = "12287" *) 
  (* \MEM.PORTA.DATA_LSB  = "72" *) 
  (* \MEM.PORTA.DATA_MSB  = "128" *) 
  (* \MEM.PORTB.ADDRESS_BEGIN  = "8192" *) 
  (* \MEM.PORTB.ADDRESS_END  = "12287" *) 
  (* \MEM.PORTB.DATA_LSB  = "72" *) 
  (* \MEM.PORTB.DATA_MSB  = "128" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2686976" *) 
  (* RTL_RAM_NAME = "gen_wr_a.gen_word_narrow.mem" *) 
  (* ram_addr_begin = "8192" *) 
  (* ram_addr_end = "12287" *) 
  (* ram_slice_begin = "72" *) 
  (* ram_slice_end = "128" *) 
  URAM288 #(
    .AVG_CONS_INACTIVE_CYCLES(10),
    .BWE_MODE_A("PARITY_INTERLEAVED"),
    .BWE_MODE_B("PARITY_INTERLEAVED"),
    .CASCADE_ORDER_A("MIDDLE"),
    .CASCADE_ORDER_B("MIDDLE"),
    .EN_ECC_RD_A("FALSE"),
    .EN_ECC_RD_B("FALSE"),
    .EN_ECC_WR_A("FALSE"),
    .EN_ECC_WR_B("FALSE"),
    .IREG_PRE_A("FALSE"),
    .IREG_PRE_B("FALSE"),
    .IS_CLK_INVERTED(1'b0),
    .IS_EN_A_INVERTED(1'b0),
    .IS_EN_B_INVERTED(1'b0),
    .IS_RDB_WR_A_INVERTED(1'b0),
    .IS_RDB_WR_B_INVERTED(1'b0),
    .IS_RST_A_INVERTED(1'b0),
    .IS_RST_B_INVERTED(1'b0),
    .MATRIX_ID("gen_wr_a.gen_word_narrow.mem_reg_B4_M1"),
    .NUM_UNIQUE_SELF_ADDR_A(4),
    .NUM_UNIQUE_SELF_ADDR_B(4),
    .NUM_URAM_IN_MATRIX(4),
    .OREG_A("FALSE"),
    .OREG_B("FALSE"),
    .OREG_ECC_A("FALSE"),
    .OREG_ECC_B("FALSE"),
    .REG_CAS_A("FALSE"),
    .REG_CAS_B("FALSE"),
    .RST_MODE_A("SYNC"),
    .RST_MODE_B("SYNC"),
    .SELF_ADDR_A(11'h002),
    .SELF_ADDR_B(11'h002),
    .SELF_MASK_A(11'h7FC),
    .SELF_MASK_B(11'h7FC),
    .USE_EXT_CE_A("FALSE"),
    .USE_EXT_CE_B("FALSE")) 
    \gen_wr_a.gen_word_narrow.mem_reg_uram_6 
       (.ADDR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_ADDR_A_UNCONNECTED [22:0]),
        .ADDR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_ADDR_B_UNCONNECTED [22:0]),
        .BWE_A({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .BWE_B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CAS_IN_ADDR_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_16 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_17 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_18 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_19 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_20 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_21 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_22 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_23 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_24 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_25 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_26 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_27 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_28 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_29 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_30 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_31 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_32 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_33 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_34 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_35 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_36 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_37 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_38 }),
        .CAS_IN_ADDR_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_39 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_40 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_41 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_42 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_43 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_44 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_45 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_46 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_47 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_48 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_49 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_50 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_51 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_52 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_53 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_54 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_55 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_56 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_57 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_58 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_59 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_60 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_61 }),
        .CAS_IN_BWE_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_494 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_495 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_496 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_497 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_498 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_499 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_500 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_501 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_502 }),
        .CAS_IN_BWE_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_503 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_504 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_505 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_506 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_507 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_508 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_509 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_510 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_511 }),
        .CAS_IN_DBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_0 ),
        .CAS_IN_DBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_1 ),
        .CAS_IN_DIN_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_62 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_63 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_64 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_65 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_66 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_67 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_68 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_69 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_70 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_71 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_72 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_73 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_74 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_75 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_76 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_77 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_78 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_79 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_80 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_81 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_82 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_83 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_84 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_85 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_86 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_87 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_88 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_89 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_90 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_91 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_92 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_93 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_94 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_95 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_96 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_97 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_98 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_99 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_100 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_101 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_102 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_103 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_104 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_105 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_106 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_107 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_108 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_109 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_110 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_111 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_112 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_113 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_114 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_115 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_116 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_117 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_118 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_119 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_120 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_121 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_122 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_123 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_124 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_125 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_126 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_127 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_128 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_129 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_130 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_131 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_132 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_133 }),
        .CAS_IN_DIN_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_134 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_135 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_136 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_137 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_138 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_139 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_140 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_141 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_142 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_143 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_144 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_145 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_146 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_147 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_148 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_149 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_150 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_151 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_152 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_153 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_154 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_155 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_156 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_157 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_158 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_159 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_160 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_161 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_162 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_163 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_164 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_165 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_166 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_167 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_168 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_169 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_170 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_171 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_172 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_173 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_174 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_175 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_176 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_177 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_178 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_179 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_180 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_181 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_182 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_183 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_184 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_185 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_186 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_187 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_188 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_189 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_190 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_191 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_192 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_193 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_194 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_195 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_196 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_197 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_198 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_199 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_200 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_201 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_202 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_203 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_204 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_205 }),
        .CAS_IN_DOUT_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_206 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_207 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_208 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_209 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_210 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_211 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_212 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_213 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_214 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_215 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_216 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_217 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_218 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_219 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_220 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_221 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_222 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_223 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_224 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_225 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_226 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_227 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_228 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_229 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_230 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_231 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_232 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_233 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_234 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_235 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_236 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_237 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_238 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_239 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_240 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_241 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_242 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_243 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_244 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_245 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_246 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_247 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_248 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_249 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_250 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_251 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_252 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_253 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_254 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_255 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_256 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_257 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_258 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_259 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_260 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_261 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_262 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_263 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_264 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_265 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_266 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_267 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_268 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_269 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_270 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_271 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_272 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_273 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_274 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_275 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_276 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_277 }),
        .CAS_IN_DOUT_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_278 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_279 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_280 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_281 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_282 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_283 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_284 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_285 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_286 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_287 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_288 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_289 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_290 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_291 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_292 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_293 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_294 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_295 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_296 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_297 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_298 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_299 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_300 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_301 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_302 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_303 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_304 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_305 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_306 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_307 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_308 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_309 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_310 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_311 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_312 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_313 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_314 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_315 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_316 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_317 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_318 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_319 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_320 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_321 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_322 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_323 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_324 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_325 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_326 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_327 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_328 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_329 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_330 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_331 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_332 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_333 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_334 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_335 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_336 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_337 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_338 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_339 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_340 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_341 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_342 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_343 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_344 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_345 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_346 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_347 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_348 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_349 }),
        .CAS_IN_EN_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_2 ),
        .CAS_IN_EN_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_3 ),
        .CAS_IN_RDACCESS_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_4 ),
        .CAS_IN_RDACCESS_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_5 ),
        .CAS_IN_RDB_WR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_6 ),
        .CAS_IN_RDB_WR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_7 ),
        .CAS_IN_SBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_8 ),
        .CAS_IN_SBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_5_n_9 ),
        .CAS_OUT_ADDR_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_16 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_17 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_18 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_19 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_20 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_21 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_22 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_23 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_24 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_25 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_26 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_27 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_28 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_29 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_30 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_31 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_32 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_33 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_34 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_35 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_36 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_37 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_38 }),
        .CAS_OUT_ADDR_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_39 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_40 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_41 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_42 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_43 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_44 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_45 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_46 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_47 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_48 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_49 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_50 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_51 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_52 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_53 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_54 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_55 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_56 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_57 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_58 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_59 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_60 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_61 }),
        .CAS_OUT_BWE_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_494 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_495 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_496 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_497 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_498 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_499 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_500 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_501 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_502 }),
        .CAS_OUT_BWE_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_503 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_504 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_505 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_506 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_507 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_508 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_509 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_510 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_511 }),
        .CAS_OUT_DBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_0 ),
        .CAS_OUT_DBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_1 ),
        .CAS_OUT_DIN_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_62 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_63 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_64 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_65 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_66 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_67 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_68 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_69 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_70 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_71 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_72 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_73 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_74 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_75 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_76 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_77 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_78 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_79 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_80 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_81 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_82 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_83 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_84 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_85 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_86 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_87 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_88 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_89 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_90 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_91 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_92 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_93 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_94 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_95 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_96 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_97 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_98 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_99 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_100 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_101 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_102 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_103 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_104 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_105 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_106 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_107 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_108 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_109 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_110 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_111 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_112 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_113 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_114 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_115 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_116 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_117 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_118 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_119 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_120 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_121 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_122 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_123 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_124 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_125 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_126 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_127 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_128 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_129 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_130 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_131 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_132 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_133 }),
        .CAS_OUT_DIN_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_134 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_135 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_136 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_137 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_138 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_139 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_140 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_141 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_142 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_143 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_144 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_145 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_146 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_147 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_148 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_149 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_150 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_151 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_152 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_153 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_154 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_155 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_156 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_157 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_158 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_159 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_160 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_161 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_162 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_163 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_164 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_165 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_166 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_167 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_168 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_169 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_170 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_171 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_172 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_173 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_174 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_175 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_176 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_177 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_178 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_179 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_180 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_181 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_182 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_183 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_184 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_185 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_186 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_187 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_188 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_189 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_190 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_191 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_192 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_193 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_194 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_195 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_196 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_197 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_198 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_199 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_200 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_201 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_202 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_203 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_204 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_205 }),
        .CAS_OUT_DOUT_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_206 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_207 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_208 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_209 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_210 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_211 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_212 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_213 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_214 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_215 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_216 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_217 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_218 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_219 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_220 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_221 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_222 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_223 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_224 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_225 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_226 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_227 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_228 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_229 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_230 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_231 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_232 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_233 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_234 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_235 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_236 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_237 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_238 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_239 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_240 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_241 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_242 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_243 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_244 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_245 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_246 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_247 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_248 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_249 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_250 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_251 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_252 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_253 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_254 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_255 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_256 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_257 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_258 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_259 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_260 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_261 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_262 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_263 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_264 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_265 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_266 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_267 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_268 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_269 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_270 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_271 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_272 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_273 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_274 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_275 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_276 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_277 }),
        .CAS_OUT_DOUT_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_278 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_279 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_280 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_281 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_282 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_283 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_284 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_285 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_286 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_287 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_288 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_289 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_290 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_291 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_292 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_293 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_294 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_295 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_296 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_297 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_298 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_299 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_300 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_301 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_302 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_303 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_304 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_305 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_306 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_307 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_308 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_309 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_310 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_311 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_312 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_313 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_314 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_315 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_316 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_317 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_318 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_319 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_320 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_321 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_322 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_323 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_324 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_325 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_326 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_327 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_328 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_329 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_330 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_331 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_332 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_333 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_334 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_335 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_336 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_337 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_338 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_339 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_340 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_341 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_342 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_343 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_344 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_345 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_346 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_347 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_348 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_349 }),
        .CAS_OUT_EN_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_2 ),
        .CAS_OUT_EN_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_3 ),
        .CAS_OUT_RDACCESS_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_4 ),
        .CAS_OUT_RDACCESS_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_5 ),
        .CAS_OUT_RDB_WR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_6 ),
        .CAS_OUT_RDB_WR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_7 ),
        .CAS_OUT_SBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_8 ),
        .CAS_OUT_SBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_9 ),
        .CLK(clka),
        .DBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_DBITERR_A_UNCONNECTED ),
        .DBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_DBITERR_B_UNCONNECTED ),
        .DIN_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_DIN_A_UNCONNECTED [71:0]),
        .DIN_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_DIN_B_UNCONNECTED [71:0]),
        .DOUT_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_DOUT_A_UNCONNECTED [71:0]),
        .DOUT_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_DOUT_B_UNCONNECTED [71:0]),
        .EN_A(1'b1),
        .EN_B(1'b1),
        .INJECT_DBITERR_A(1'b0),
        .INJECT_DBITERR_B(1'b0),
        .INJECT_SBITERR_A(1'b0),
        .INJECT_SBITERR_B(1'b0),
        .OREG_CE_A(1'b1),
        .OREG_CE_B(1'b1),
        .OREG_ECC_CE_A(1'b1),
        .OREG_ECC_CE_B(1'b1),
        .RDACCESS_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_RDACCESS_A_UNCONNECTED ),
        .RDACCESS_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_RDACCESS_B_UNCONNECTED ),
        .RDB_WR_A(1'b1),
        .RDB_WR_B(1'b1),
        .RST_A(1'b0),
        .RST_B(1'b0),
        .SBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_SBITERR_A_UNCONNECTED ),
        .SBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_6_SBITERR_B_UNCONNECTED ),
        .SLEEP(1'b0));
  (* \MEM.PORTA.ADDRESS_BEGIN  = "12288" *) 
  (* \MEM.PORTA.ADDRESS_END  = "16383" *) 
  (* \MEM.PORTA.DATA_LSB  = "72" *) 
  (* \MEM.PORTA.DATA_MSB  = "128" *) 
  (* \MEM.PORTB.ADDRESS_BEGIN  = "12288" *) 
  (* \MEM.PORTB.ADDRESS_END  = "16383" *) 
  (* \MEM.PORTB.DATA_LSB  = "72" *) 
  (* \MEM.PORTB.DATA_MSB  = "128" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2686976" *) 
  (* RTL_RAM_NAME = "gen_wr_a.gen_word_narrow.mem" *) 
  (* ram_addr_begin = "12288" *) 
  (* ram_addr_end = "16383" *) 
  (* ram_slice_begin = "72" *) 
  (* ram_slice_end = "128" *) 
  URAM288 #(
    .AVG_CONS_INACTIVE_CYCLES(10),
    .BWE_MODE_A("PARITY_INTERLEAVED"),
    .BWE_MODE_B("PARITY_INTERLEAVED"),
    .CASCADE_ORDER_A("LAST"),
    .CASCADE_ORDER_B("LAST"),
    .EN_ECC_RD_A("FALSE"),
    .EN_ECC_RD_B("FALSE"),
    .EN_ECC_WR_A("FALSE"),
    .EN_ECC_WR_B("FALSE"),
    .IREG_PRE_A("FALSE"),
    .IREG_PRE_B("FALSE"),
    .IS_CLK_INVERTED(1'b0),
    .IS_EN_A_INVERTED(1'b0),
    .IS_EN_B_INVERTED(1'b0),
    .IS_RDB_WR_A_INVERTED(1'b0),
    .IS_RDB_WR_B_INVERTED(1'b0),
    .IS_RST_A_INVERTED(1'b0),
    .IS_RST_B_INVERTED(1'b0),
    .MATRIX_ID("gen_wr_a.gen_word_narrow.mem_reg_B4_M1"),
    .NUM_UNIQUE_SELF_ADDR_A(4),
    .NUM_UNIQUE_SELF_ADDR_B(4),
    .NUM_URAM_IN_MATRIX(4),
    .OREG_A("FALSE"),
    .OREG_B("FALSE"),
    .OREG_ECC_A("FALSE"),
    .OREG_ECC_B("FALSE"),
    .REG_CAS_A("FALSE"),
    .REG_CAS_B("FALSE"),
    .RST_MODE_A("SYNC"),
    .RST_MODE_B("SYNC"),
    .SELF_ADDR_A(11'h003),
    .SELF_ADDR_B(11'h003),
    .SELF_MASK_A(11'h7FC),
    .SELF_MASK_B(11'h7FC),
    .USE_EXT_CE_A("FALSE"),
    .USE_EXT_CE_B("FALSE")) 
    \gen_wr_a.gen_word_narrow.mem_reg_uram_7 
       (.ADDR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_ADDR_A_UNCONNECTED [22:0]),
        .ADDR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_ADDR_B_UNCONNECTED [22:0]),
        .BWE_A({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .BWE_B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CAS_IN_ADDR_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_16 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_17 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_18 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_19 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_20 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_21 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_22 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_23 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_24 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_25 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_26 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_27 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_28 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_29 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_30 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_31 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_32 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_33 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_34 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_35 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_36 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_37 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_38 }),
        .CAS_IN_ADDR_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_39 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_40 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_41 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_42 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_43 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_44 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_45 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_46 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_47 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_48 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_49 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_50 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_51 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_52 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_53 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_54 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_55 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_56 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_57 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_58 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_59 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_60 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_61 }),
        .CAS_IN_BWE_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_494 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_495 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_496 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_497 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_498 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_499 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_500 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_501 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_502 }),
        .CAS_IN_BWE_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_503 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_504 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_505 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_506 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_507 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_508 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_509 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_510 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_511 }),
        .CAS_IN_DBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_0 ),
        .CAS_IN_DBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_1 ),
        .CAS_IN_DIN_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_62 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_63 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_64 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_65 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_66 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_67 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_68 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_69 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_70 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_71 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_72 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_73 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_74 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_75 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_76 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_77 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_78 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_79 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_80 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_81 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_82 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_83 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_84 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_85 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_86 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_87 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_88 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_89 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_90 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_91 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_92 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_93 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_94 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_95 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_96 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_97 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_98 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_99 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_100 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_101 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_102 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_103 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_104 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_105 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_106 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_107 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_108 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_109 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_110 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_111 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_112 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_113 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_114 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_115 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_116 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_117 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_118 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_119 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_120 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_121 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_122 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_123 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_124 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_125 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_126 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_127 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_128 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_129 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_130 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_131 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_132 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_133 }),
        .CAS_IN_DIN_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_134 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_135 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_136 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_137 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_138 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_139 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_140 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_141 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_142 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_143 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_144 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_145 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_146 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_147 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_148 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_149 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_150 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_151 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_152 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_153 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_154 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_155 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_156 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_157 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_158 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_159 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_160 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_161 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_162 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_163 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_164 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_165 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_166 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_167 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_168 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_169 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_170 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_171 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_172 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_173 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_174 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_175 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_176 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_177 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_178 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_179 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_180 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_181 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_182 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_183 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_184 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_185 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_186 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_187 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_188 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_189 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_190 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_191 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_192 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_193 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_194 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_195 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_196 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_197 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_198 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_199 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_200 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_201 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_202 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_203 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_204 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_205 }),
        .CAS_IN_DOUT_A({\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_206 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_207 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_208 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_209 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_210 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_211 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_212 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_213 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_214 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_215 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_216 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_217 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_218 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_219 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_220 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_221 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_222 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_223 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_224 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_225 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_226 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_227 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_228 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_229 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_230 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_231 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_232 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_233 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_234 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_235 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_236 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_237 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_238 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_239 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_240 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_241 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_242 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_243 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_244 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_245 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_246 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_247 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_248 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_249 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_250 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_251 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_252 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_253 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_254 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_255 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_256 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_257 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_258 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_259 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_260 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_261 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_262 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_263 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_264 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_265 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_266 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_267 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_268 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_269 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_270 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_271 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_272 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_273 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_274 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_275 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_276 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_277 }),
        .CAS_IN_DOUT_B({\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_278 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_279 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_280 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_281 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_282 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_283 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_284 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_285 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_286 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_287 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_288 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_289 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_290 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_291 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_292 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_293 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_294 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_295 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_296 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_297 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_298 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_299 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_300 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_301 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_302 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_303 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_304 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_305 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_306 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_307 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_308 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_309 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_310 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_311 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_312 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_313 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_314 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_315 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_316 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_317 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_318 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_319 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_320 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_321 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_322 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_323 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_324 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_325 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_326 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_327 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_328 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_329 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_330 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_331 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_332 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_333 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_334 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_335 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_336 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_337 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_338 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_339 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_340 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_341 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_342 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_343 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_344 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_345 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_346 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_347 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_348 ,\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_349 }),
        .CAS_IN_EN_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_2 ),
        .CAS_IN_EN_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_3 ),
        .CAS_IN_RDACCESS_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_4 ),
        .CAS_IN_RDACCESS_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_5 ),
        .CAS_IN_RDB_WR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_6 ),
        .CAS_IN_RDB_WR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_7 ),
        .CAS_IN_SBITERR_A(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_8 ),
        .CAS_IN_SBITERR_B(\gen_wr_a.gen_word_narrow.mem_reg_uram_6_n_9 ),
        .CAS_OUT_ADDR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_ADDR_A_UNCONNECTED [22:0]),
        .CAS_OUT_ADDR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_ADDR_B_UNCONNECTED [22:0]),
        .CAS_OUT_BWE_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_BWE_A_UNCONNECTED [8:0]),
        .CAS_OUT_BWE_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_BWE_B_UNCONNECTED [8:0]),
        .CAS_OUT_DBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_DBITERR_A_UNCONNECTED ),
        .CAS_OUT_DBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_DBITERR_B_UNCONNECTED ),
        .CAS_OUT_DIN_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_DIN_A_UNCONNECTED [71:0]),
        .CAS_OUT_DIN_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_DIN_B_UNCONNECTED [71:0]),
        .CAS_OUT_DOUT_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_DOUT_A_UNCONNECTED [71:0]),
        .CAS_OUT_DOUT_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_DOUT_B_UNCONNECTED [71:0]),
        .CAS_OUT_EN_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_EN_A_UNCONNECTED ),
        .CAS_OUT_EN_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_EN_B_UNCONNECTED ),
        .CAS_OUT_RDACCESS_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_RDACCESS_A_UNCONNECTED ),
        .CAS_OUT_RDACCESS_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_RDACCESS_B_UNCONNECTED ),
        .CAS_OUT_RDB_WR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_RDB_WR_A_UNCONNECTED ),
        .CAS_OUT_RDB_WR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_RDB_WR_B_UNCONNECTED ),
        .CAS_OUT_SBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_SBITERR_A_UNCONNECTED ),
        .CAS_OUT_SBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_CAS_OUT_SBITERR_B_UNCONNECTED ),
        .CLK(clka),
        .DBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_DBITERR_A_UNCONNECTED ),
        .DBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_DBITERR_B_UNCONNECTED ),
        .DIN_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_DIN_A_UNCONNECTED [71:0]),
        .DIN_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_DIN_B_UNCONNECTED [71:0]),
        .DOUT_A({\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_DOUT_A_UNCONNECTED [71:57],\gen_rd_b.doutb_reg [163],\gen_rd_b.doutb_reg [127:72]}),
        .DOUT_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_DOUT_B_UNCONNECTED [71:0]),
        .EN_A(1'b1),
        .EN_B(1'b1),
        .INJECT_DBITERR_A(1'b0),
        .INJECT_DBITERR_B(1'b0),
        .INJECT_SBITERR_A(1'b0),
        .INJECT_SBITERR_B(1'b0),
        .OREG_CE_A(1'b1),
        .OREG_CE_B(1'b1),
        .OREG_ECC_CE_A(1'b1),
        .OREG_ECC_CE_B(1'b1),
        .RDACCESS_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_RDACCESS_A_UNCONNECTED ),
        .RDACCESS_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_RDACCESS_B_UNCONNECTED ),
        .RDB_WR_A(1'b1),
        .RDB_WR_B(1'b1),
        .RST_A(1'b0),
        .RST_B(1'b0),
        .SBITERR_A(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_SBITERR_A_UNCONNECTED ),
        .SBITERR_B(\NLW_gen_wr_a.gen_word_narrow.mem_reg_uram_7_SBITERR_B_UNCONNECTED ),
        .SLEEP(1'b0));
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
