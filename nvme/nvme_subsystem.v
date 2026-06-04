(* keep_hierarchy="yes" *)
module nvme_subsystem(
  // System interface
  input            axi_lite_clk,
  input            axi_lite_rstn,
  input            axi_clk,
  input            axi_rstn,
  input            nvme0_clk,
  input            nvme0_srst,
  output           nvme0_irq,
  output   [95:0]  dna_val,
  output           lic_okay,
  // PCIe interface
  input            PCI0_CLK_P,
  input            PCI0_CLK_N,
  output    [3:0]  PCI0_EXP_TXP,
  output    [3:0]  PCI0_EXP_TXN,
  input     [3:0]  PCI0_EXP_RXP,
  input     [3:0]  PCI0_EXP_RXN,
  input            pci0_rst_n,
  // AXI-Lite Bus Slave interface
  input    [15:0]  axi0_lite_awaddr,
  input            axi0_lite_awvalid,
  output           axi0_lite_awready,
  input    [31:0]  axi0_lite_wdata,
  input            axi0_lite_wvalid,
  output           axi0_lite_wready,
  output    [1:0]  axi0_lite_bresp,
  output           axi0_lite_bvalid,
  input            axi0_lite_bready,
  input    [15:0]  axi0_lite_araddr,
  input            axi0_lite_arvalid,
  output           axi0_lite_arready,
  output   [31:0]  axi0_lite_rdata,
  output    [1:0]  axi0_lite_rresp,
  output           axi0_lite_rvalid,
  input            axi0_lite_rready,
  // AXI Bus Master interface
  output    [3:0]  axi0_awid,
  output   [63:0]  axi0_awaddr,
  output    [7:0]  axi0_awlen,
  output    [2:0]  axi0_awsize,
  output    [1:0]  axi0_awburst,
  output           axi0_awvalid,
  input            axi0_awready,
  output  [255:0]  axi0_wdata,
  output   [31:0]  axi0_wstrb,
  output           axi0_wlast,
  output           axi0_wvalid,
  input            axi0_wready,
  input     [3:0]  axi0_bid,
  input     [1:0]  axi0_bresp,
  input            axi0_bvalid,
  output           axi0_bready,
  output    [3:0]  axi0_arid,
  output   [63:0]  axi0_araddr,
  output    [7:0]  axi0_arlen,
  output    [2:0]  axi0_arsize,
  output    [1:0]  axi0_arburst,
  output           axi0_arvalid,
  input            axi0_arready,
  input     [3:0]  axi0_rid,
  input   [255:0]  axi0_rdata,
  input     [1:0]  axi0_rresp,
  input            axi0_rlast,
  input            axi0_rvalid,
  output           axi0_rready);

  //============================================================================
  // Local parameter delcaration
  //============================================================================
  // PCIe Controller Select
  localparam  PCIE_CNTL_SEL   = "BYT";               // "VU/VUP/BYT/K7"

  // AXIs Bus Width Configutaion
  localparam  AXIS_BUS_DWIDTH = 128;                 // 128
  localparam  AXIS_BUS_KWIDTH = AXIS_BUS_DWIDTH/32;
  localparam  AXIS_RDY_DWIDTH = (PCIE_CNTL_SEL == "BYT")  ? 1 : 4;
  localparam  AXIS_RQ_UWIDTH  =  (PCIE_CNTL_SEL == "VU")  ? 60 :
                                ((PCIE_CNTL_SEL == "VUP") ? 62 : 20);
  localparam  AXIS_RC_UWIDTH  =  (PCIE_CNTL_SEL == "VU")  ? 75 :
                                ((PCIE_CNTL_SEL == "VUP") ? 75 : 1);
  localparam  AXIS_CQ_UWIDTH  =  (PCIE_CNTL_SEL == "VU")  ? 85 :
                                ((PCIE_CNTL_SEL == "VUP") ? 88 : 13);
  localparam  AXIS_CC_UWIDTH  =  (PCIE_CNTL_SEL == "VU")  ? 33 :
                                ((PCIE_CNTL_SEL == "VUP") ? 33 : 1);


  localparam C_MAX_LANE = 4;

  //============================================================================
  // Internal signal delcaration
  //============================================================================
  // System interface
  wire                         pcie0_uclk;
  wire                         pcie0_pclk;

  // PIPE
  wire    [64*C_MAX_LANE-1:0]  phy0_txdata;
  wire     [2*C_MAX_LANE-1:0]  phy0_txdatak;
  wire       [C_MAX_LANE-1:0]  phy0_txdata_valid;
  wire       [C_MAX_LANE-1:0]  phy0_txstart_block;
  wire     [2*C_MAX_LANE-1:0]  phy0_txsync_header;
  wire    [64*C_MAX_LANE-1:0]  phy0_rxdata;
  wire     [2*C_MAX_LANE-1:0]  phy0_rxdatak;
  wire       [C_MAX_LANE-1:0]  phy0_rxdata_valid;
  wire     [2*C_MAX_LANE-1:0]  phy0_rxstart_block;
  wire     [2*C_MAX_LANE-1:0]  phy0_rxsync_header;
  wire                         phy0_txdetectrx;
  wire       [C_MAX_LANE-1:0]  phy0_txelecidle;
  wire       [C_MAX_LANE-1:0]  phy0_txcompliance;
  wire       [C_MAX_LANE-1:0]  phy0_rxpolarity;
  wire                  [1:0]  phy0_powerdown;
  wire                  [1:0]  phy0_rate;
  wire                         phy0_rxlanervs;
  wire       [C_MAX_LANE-1:0]  phy0_rxvalid;
  wire       [C_MAX_LANE-1:0]  phy0_phystatus;
  wire                         phy0_phystatus_rst;
  wire       [C_MAX_LANE-1:0]  phy0_rxelecidle;
  wire     [3*C_MAX_LANE-1:0]  phy0_rxstatus;
  wire                  [2:0]  phy0_txmargin;
  wire                         phy0_txswing;
  wire                         phy0_txdeemph;
  wire     [2*C_MAX_LANE-1:0]  phy0_txeq_ctrl;
  wire     [4*C_MAX_LANE-1:0]  phy0_txeq_preset;
  wire     [6*C_MAX_LANE-1:0]  phy0_txeq_coeff;
  wire                  [5:0]  phy0_txeq_fs;
  wire                  [5:0]  phy0_txeq_lf;
  wire    [18*C_MAX_LANE-1:0]  phy0_txeq_new_coeff;
  wire       [C_MAX_LANE-1:0]  phy0_txeq_done;
  wire     [2*C_MAX_LANE-1:0]  phy0_rxeq_ctrl;
  wire     [4*C_MAX_LANE-1:0]  phy0_rxeq_txpreset;
  wire       [C_MAX_LANE-1:0]  phy0_rxeq_preset_sel;
  wire    [18*C_MAX_LANE-1:0]  phy0_rxeq_new_txcoeff;
  wire       [C_MAX_LANE-1:0]  phy0_rxeq_adapt_done;
  wire       [C_MAX_LANE-1:0]  phy0_rxeq_done;
  wire                         as0_mac_in_detect;
  wire                         as0_cdr_hold_req;
  wire                         as0_mac_in_l0;
  wire                  [1:0]  cfg0_rx_pm_state;

  //============================================================================
  // NVMe Host Controller with BYT soft PCIe Controller: Licensed
  //============================================================================
  nvme_hc_prot
    nvme_u(
      // System signals
      .axi_lite_clk         (axi_lite_clk),
      .axi_lite_rstn        (axi_lite_rstn),
      .axi_clk              (axi_clk),
      .axi_rstn             (axi_rstn),
      .pcie0_pclk           (pcie0_pclk),
      .pcie0_uclk           (pcie0_uclk),
      .nvme0_clk            (nvme0_clk),
      .nvme0_srst           (nvme0_srst),
      .nvme0_irq            (nvme0_irq),
      .dna_val              (dna_val),
      .lic_okay             (lic_okay),
      // AXI-Lite Bus Slave interface
      .axi0_lite_awaddr     (axi0_lite_awaddr),
      .axi0_lite_awvalid    (axi0_lite_awvalid),
      .axi0_lite_awready    (axi0_lite_awready),
      .axi0_lite_wdata      (axi0_lite_wdata),
      .axi0_lite_wvalid     (axi0_lite_wvalid),
      .axi0_lite_wready     (axi0_lite_wready),
      .axi0_lite_bresp      (axi0_lite_bresp),
      .axi0_lite_bvalid     (axi0_lite_bvalid),
      .axi0_lite_bready     (axi0_lite_bready),
      .axi0_lite_araddr     (axi0_lite_araddr),
      .axi0_lite_arvalid    (axi0_lite_arvalid),
      .axi0_lite_arready    (axi0_lite_arready),
      .axi0_lite_rdata      (axi0_lite_rdata),
      .axi0_lite_rresp      (axi0_lite_rresp),
      .axi0_lite_rvalid     (axi0_lite_rvalid),
      .axi0_lite_rready     (axi0_lite_rready),
      // AXI Bus Master interface
      .axi0_awid            (axi0_awid),
      .axi0_awaddr          (axi0_awaddr),
      .axi0_awlen           (axi0_awlen),
      .axi0_awsize          (axi0_awsize),
      .axi0_awburst         (axi0_awburst),
      .axi0_awvalid         (axi0_awvalid),
      .axi0_awready         (axi0_awready),
      .axi0_wdata           (axi0_wdata),
      .axi0_wstrb           (axi0_wstrb),
      .axi0_wlast           (axi0_wlast),
      .axi0_wvalid          (axi0_wvalid),
      .axi0_wready          (axi0_wready),
      .axi0_bid             (axi0_bid),
      .axi0_bresp           (axi0_bresp),
      .axi0_bvalid          (axi0_bvalid),
      .axi0_bready          (axi0_bready),
      .axi0_arid            (axi0_arid),
      .axi0_araddr          (axi0_araddr),
      .axi0_arlen           (axi0_arlen),
      .axi0_arsize          (axi0_arsize),
      .axi0_arburst         (axi0_arburst),
      .axi0_arvalid         (axi0_arvalid),
      .axi0_arready         (axi0_arready),
      .axi0_rid             (axi0_rid),
      .axi0_rdata           (axi0_rdata),
      .axi0_rresp           (axi0_rresp),
      .axi0_rlast           (axi0_rlast),
      .axi0_rvalid          (axi0_rvalid),
      .axi0_rready          (axi0_rready),
      // PIPE interface
      .phy0_txdata          (phy0_txdata),
      .phy0_txdatak         (phy0_txdatak),
      .phy0_txdata_valid    (phy0_txdata_valid),
      .phy0_txstart_block   (phy0_txstart_block),
      .phy0_txsync_header   (phy0_txsync_header),
      .phy0_rxdata          (phy0_rxdata),
      .phy0_rxdatak         (phy0_rxdatak),
      .phy0_rxdata_valid    (phy0_rxdata_valid),
      .phy0_rxstart_block   (phy0_rxstart_block),
      .phy0_rxsync_header   (phy0_rxsync_header),
      .phy0_txdetectrx      (phy0_txdetectrx),
      .phy0_txelecidle      (phy0_txelecidle),
      .phy0_txcompliance    (phy0_txcompliance),
      .phy0_rxpolarity      (phy0_rxpolarity),
      .phy0_powerdown       (phy0_powerdown),
      .phy0_rate            (phy0_rate),
      .phy0_rxlanervs       (phy0_rxlanervs),
      .phy0_rxvalid         (phy0_rxvalid),
      .phy0_phystatus       (phy0_phystatus),
      .phy0_phystatus_rst   (phy0_phystatus_rst),
      .phy0_rxelecidle      (phy0_rxelecidle),
      .phy0_rxstatus        (phy0_rxstatus),
      .phy0_txmargin        (phy0_txmargin),
      .phy0_txswing         (phy0_txswing),
      .phy0_txdeemph        (phy0_txdeemph),
      .phy0_txeq_ctrl       (phy0_txeq_ctrl),
      .phy0_txeq_preset     (phy0_txeq_preset),
      .phy0_txeq_coeff      (phy0_txeq_coeff),
      .phy0_txeq_fs         (phy0_txeq_fs),
      .phy0_txeq_lf         (phy0_txeq_lf),
      .phy0_txeq_new_coeff  (phy0_txeq_new_coeff),
      .phy0_txeq_done       (phy0_txeq_done),
      .phy0_rxeq_ctrl       (phy0_rxeq_ctrl),
      .phy0_rxeq_txpreset   (phy0_rxeq_txpreset),
      .phy0_rxeq_preset_sel (phy0_rxeq_preset_sel),
      .phy0_rxeq_new_txcoeff(phy0_rxeq_new_txcoeff),
      .phy0_rxeq_adapt_done (phy0_rxeq_adapt_done),
      .phy0_rxeq_done       (phy0_rxeq_done),
      .as0_mac_in_detect    (as0_mac_in_detect),
      .as0_cdr_hold_req     (as0_cdr_hold_req),
      .as0_mac_in_l0        (as0_mac_in_l0),
      .cfg0_rx_pm_state     (cfg0_rx_pm_state));

  //============================================================================
  // PCIe Root Port PHY
  //============================================================================
  // PCIe clock input buffer
  wire  sys0_clk;
  wire  sys0_clk_gt;

  IBUFDS_GTE4
    ibuf_u0(
      .O    (sys0_clk_gt),
      .ODIV2(sys0_clk),
      .I    (PCI0_CLK_P),
      .CEB  (1'b0),
      .IB   (PCI0_CLK_N));

  wire  [C_MAX_LANE-1:0]  gt0_gtpowergood;
  wire                    sync0_sc_ce;
  wire                    sync0_sc_clr;
  wire                    sys0_clk_bufg;

  BUFG_GT
    gtbuf_u0(
      .CE     (sync0_sc_ce),
      .CEMASK (1'd0),
      .CLR    (sync0_sc_clr),
      .CLRMASK(1'd0),
      .DIV    (3'd0),
      .I      (sys0_clk),
      .O      (sys0_clk_bufg));
  
  BUFG_GT_SYNC
    gtsync_u0(
      .CESYNC (sync0_sc_ce),
      .CLRSYNC(sync0_sc_clr),
      .CE     (gt0_gtpowergood[0]),
      .CLK    (sys0_clk),
      .CLR    (1'b0));

  // PCIe PHY
  pcie
    phy_u(
      // Clock Reset Ports
      .phy_refclk          (sys0_clk_bufg),
      .phy_gtrefclk        (sys0_clk_gt),
      .phy_rst_n           (pci0_rst_n),
      .phy_pclk            (pcie0_pclk),
      .phy_coreclk         (),
      .phy_userclk         (pcie0_uclk),
      .phy_mcapclk         (),
      // Serial Ports
      .phy_txp             (PCI0_EXP_TXP),
      .phy_txn             (PCI0_EXP_TXN),
      .phy_rxp             (PCI0_EXP_RXP),
      .phy_rxn             (PCI0_EXP_RXN),
      // TX Data Ports
      .phy_txdata          (phy0_txdata),
      .phy_txdatak         (phy0_txdatak),
      .phy_txdata_valid    (phy0_txdata_valid),
      .phy_txstart_block   (phy0_txstart_block),
      .phy_txsync_header   (phy0_txsync_header),
      // RX Data Ports
      .phy_rxdata          (phy0_rxdata),
      .phy_rxdatak         (phy0_rxdatak),
      .phy_rxdata_valid    (phy0_rxdata_valid),
      .phy_rxstart_block   (phy0_rxstart_block),
      .phy_rxsync_header   (phy0_rxsync_header),
      // PHY Command Ports
      .phy_txdetectrx      (phy0_txdetectrx),
      .phy_txelecidle      (phy0_txelecidle),
      .phy_txcompliance    (phy0_txcompliance),
      .phy_rxpolarity      (phy0_rxpolarity),
      .phy_powerdown       (phy0_powerdown),
      .phy_rate            (phy0_rate),
      // PHY Status Ports
      .phy_rxvalid         (phy0_rxvalid),
      .phy_phystatus       (phy0_phystatus),
      .phy_phystatus_rst   (phy0_phystatus_rst),
      .phy_rxelecidle      (phy0_rxelecidle),
      .phy_rxstatus        (phy0_rxstatus),
      // TX Driver Ports
      .phy_txmargin        (phy0_txmargin),
      .phy_txswing         (phy0_txswing),
      .phy_txdeemph        (phy0_txdeemph),
      // TX Equalization Ports for Gen3/4
      .phy_txeq_ctrl       (phy0_txeq_ctrl),
      .phy_txeq_preset     (phy0_txeq_preset),
      .phy_txeq_coeff      (phy0_txeq_coeff),
      .phy_txeq_fs         (phy0_txeq_fs),
      .phy_txeq_lf         (phy0_txeq_lf),
      .phy_txeq_new_coeff  (phy0_txeq_new_coeff),
      .phy_txeq_done       (phy0_txeq_done),
      // RX Equalization Ports for Gen3/4
      .phy_rxeq_ctrl       (phy0_rxeq_ctrl),
      .phy_rxeq_txpreset   (phy0_rxeq_txpreset),
      .phy_rxeq_preset_sel (phy0_rxeq_preset_sel),
      .phy_rxeq_new_txcoeff(phy0_rxeq_new_txcoeff),
      .phy_rxeq_done       (phy0_rxeq_done),
      .phy_rxeq_adapt_done (phy0_rxeq_adapt_done),
      // Assist Ports
      .as_mac_in_detect    (as0_mac_in_detect),
      .as_cdr_hold_req     (as0_cdr_hold_req),
      .gt_gtpowergood      (gt0_gtpowergood));

endmodule
