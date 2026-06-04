

`timescale 1ps/1ps
module mig_if
(

    input                   	c0_sys_clk_p		,
    input                   	c0_sys_clk_n		,
    output                  	c0_ddr4_act_n		,
    output [16:0]            	c0_ddr4_adr			,
    output [1:0]            	c0_ddr4_ba			,
    output [0:0]            	c0_ddr4_bg			,
    output [0:0]            	c0_ddr4_cke			,
    output [0:0]            	c0_ddr4_odt			,
    output [0:0]            	c0_ddr4_cs_n		,
    output [0:0]              c0_ddr4_ck_t		,
    output [0:0]              c0_ddr4_ck_c		,
    output                  	c0_ddr4_reset_n		,
    inout  [3:0]            	c0_ddr4_dm_dbi_n	,
    inout  [31:0]            	c0_ddr4_dq			,
    inout  [3:0]            	c0_ddr4_dqs_t		,
    inout  [3:0]            	c0_ddr4_dqs_c		,

	output wire                	ddr4_clk			,
	output reg                 	ddr4_aresetn		,

	input  [3:0]      			    ddr4_axi_awid		,
	input  [30:0]    			      ddr4_axi_awaddr		,
	input  [7:0]                ddr4_axi_awlen		,
	input  [2:0]                ddr4_axi_awsize		,
	input  [1:0]                ddr4_axi_awburst	,
	input  [3:0]                ddr4_axi_awcache	,
	input  [2:0]                ddr4_axi_awprot		,
	input                       ddr4_axi_awvalid	,
	output                      ddr4_axi_awready	,
	input  [255:0]   			      ddr4_axi_wdata		,
	input  [31:0]  				      ddr4_axi_wstrb		,
	input                       ddr4_axi_wlast		,
	input                       ddr4_axi_wvalid		,
	output                      ddr4_axi_wready		,
	input                       ddr4_axi_bready		,
	output [3:0]      		    	ddr4_axi_bid	    ,
	output [1:0]                ddr4_axi_bresp		,
	output                      ddr4_axi_bvalid		,
	input  [3:0]      			    ddr4_axi_arid		  ,
	input  [30:0]    			      ddr4_axi_araddr		,
	input  [7:0]                ddr4_axi_arlen		,
	input  [2:0]                ddr4_axi_arsize		,
	input  [1:0]                ddr4_axi_arburst	,
	input  [3:0]                ddr4_axi_arcache	,
	input                       ddr4_axi_arvalid	,
	output                      ddr4_axi_arready	,
	input                       ddr4_axi_rready		,
	output [3:0]      			    ddr4_axi_rid		  ,
	output [255:0]    			    ddr4_axi_rdata		,
	output [1:0]                ddr4_axi_rresp		,
	output                      ddr4_axi_rlast		,
	output                      ddr4_axi_rvalid		,
	
	output wire 				init_calib_complete,
  // NHC AXI Bus interface
  output           nvme0_aclk,
  output           nvme0_arstn,
  input     [3:0]  nvme0_axi_awid,
  input    [63:0]  nvme0_axi_awaddr,
  input     [7:0]  nvme0_axi_awlen,
  input     [2:0]  nvme0_axi_awsize,
  input     [1:0]  nvme0_axi_awburst,
  input            nvme0_axi_awvalid,
  output           nvme0_axi_awready,
  input   [255:0]  nvme0_axi_wdata,
  input    [31:0]  nvme0_axi_wstrb,
  input            nvme0_axi_wlast,
  input            nvme0_axi_wvalid,
  output           nvme0_axi_wready,
  output    [3:0]  nvme0_axi_bid,
  output    [1:0]  nvme0_axi_bresp,
  output           nvme0_axi_bvalid,
  input            nvme0_axi_bready,
  input     [3:0]  nvme0_axi_arid,
  input    [63:0]  nvme0_axi_araddr,
  input     [7:0]  nvme0_axi_arlen,
  input     [2:0]  nvme0_axi_arsize,
  input     [1:0]  nvme0_axi_arburst,
  input            nvme0_axi_arvalid,
  output           nvme0_axi_arready,
  output    [3:0]  nvme0_axi_rid,
  output  [255:0]  nvme0_axi_rdata,
  output    [1:0]  nvme0_axi_rresp,
  output           nvme0_axi_rlast,
  output           nvme0_axi_rvalid,
  input            nvme0_axi_rready,
  
  //PL DDR AXI LITE
  input            pl_ddr_axi_lite_clk,
  input            pl_ddr_axi_lite_rstn,
  input    [39:0]  pl_ddr_axi_lite_araddr,
  input     [2:0]  pl_ddr_axi_lite_arprot,
  output    [0:0]  pl_ddr_axi_lite_arready,
  input     [0:0]  pl_ddr_axi_lite_arvalid,
  input    [39:0]  pl_ddr_axi_lite_awaddr,
  input     [2:0]  pl_ddr_axi_lite_awprot,
  output    [0:0]  pl_ddr_axi_lite_awready,
  input     [0:0]  pl_ddr_axi_lite_awvalid,
  input     [0:0]  pl_ddr_axi_lite_bready,
  output    [1:0]  pl_ddr_axi_lite_bresp,
  output    [0:0]  pl_ddr_axi_lite_bvalid,
  output   [31:0]  pl_ddr_axi_lite_rdata,
  input     [0:0]  pl_ddr_axi_lite_rready,
  output    [1:0]  pl_ddr_axi_lite_rresp,
  output    [0:0]  pl_ddr_axi_lite_rvalid,
  input    [31:0]  pl_ddr_axi_lite_wdata,
  output    [0:0]  pl_ddr_axi_lite_wready,
  input     [3:0]  pl_ddr_axi_lite_wstrb,
  input     [0:0]  pl_ddr_axi_lite_wvalid
);



wire 				c0_ddr4_reset_n_int		;
wire                c0_ddr4_rst				;
wire                dbg_clk					;
wire [511:0]		dbg_bus					;  


assign c0_ddr4_reset_n = c0_ddr4_reset_n_int;
always @(posedge ddr4_clk) begin
    ddr4_aresetn <= ~c0_ddr4_rst;
end


assign nvme0_aclk  = ddr4_clk;
assign nvme0_arstn = ddr4_aresetn;

// Internal AXI Bus interface
wire    [7:0]  i_axi_awid;
wire   [63:0]  i_axi_awaddr;
wire    [7:0]  i_axi_awlen;
wire    [2:0]  i_axi_awsize;
wire    [1:0]  i_axi_awburst;
wire           i_axi_awvalid;
wire           i_axi_awready;
wire           i_axi_awlock;
wire    [3:0]  i_axi_awcache;
wire    [2:0]  i_axi_awprot;
wire    [3:0]  i_axi_awqos;
wire  [255:0]  i_axi_wdata;
wire   [31:0]  i_axi_wstrb;
wire           i_axi_wlast;
wire           i_axi_wvalid;
wire           i_axi_wready;
wire    [7:0]  i_axi_bid;
wire    [1:0]  i_axi_bresp;
wire           i_axi_bvalid;
wire           i_axi_bready;
wire    [7:0]  i_axi_arid;
wire   [63:0]  i_axi_araddr;
wire    [7:0]  i_axi_arlen;
wire    [2:0]  i_axi_arsize;
wire    [1:0]  i_axi_arburst;
wire           i_axi_arvalid;
wire           i_axi_arready;
wire           i_axi_arlock;
wire    [3:0]  i_axi_arcache;
wire    [2:0]  i_axi_arprot;
wire    [3:0]  i_axi_arqos;
wire    [7:0]  i_axi_rid;
wire  [255:0]  i_axi_rdata;
wire    [1:0]  i_axi_rresp;
wire           i_axi_rlast;
wire           i_axi_rvalid;
wire           i_axi_rready;

// PL AXI BUS INTERFACE
wire    [7:0]  pl_ddr_axi_awid;
wire   [63:0]  pl_ddr_axi_awaddr;
wire    [7:0]  pl_ddr_axi_awlen;
wire    [2:0]  pl_ddr_axi_awsize;
wire    [1:0]  pl_ddr_axi_awburst;
wire           pl_ddr_axi_awvalid;
wire           pl_ddr_axi_awready;
wire           pl_ddr_axi_awlock;
wire    [3:0]  pl_ddr_axi_awcache;
wire    [2:0]  pl_ddr_axi_awprot;
wire    [3:0]  pl_ddr_axi_awqos;
wire   [31:0]  pl_ddr_axi_wdata;
wire   [31:0]  pl_ddr_axi_wstrb;
wire           pl_ddr_axi_wlast;
wire           pl_ddr_axi_wvalid;
wire           pl_ddr_axi_wready;
wire    [7:0]  pl_ddr_axi_bid;
wire    [1:0]  pl_ddr_axi_bresp;
wire           pl_ddr_axi_bvalid;
wire           pl_ddr_axi_bready;
wire    [7:0]  pl_ddr_axi_arid;
wire   [63:0]  pl_ddr_axi_araddr;
wire    [7:0]  pl_ddr_axi_arlen;
wire    [2:0]  pl_ddr_axi_arsize;
wire    [1:0]  pl_ddr_axi_arburst;
wire           pl_ddr_axi_arvalid;
wire           pl_ddr_axi_arready;
wire           pl_ddr_axi_arlock;
wire    [3:0]  pl_ddr_axi_arcache;
wire    [2:0]  pl_ddr_axi_arprot;
wire    [3:0]  pl_ddr_axi_arqos;
wire    [7:0]  pl_ddr_axi_rid;
wire   [31:0]  pl_ddr_axi_rdata;
wire    [1:0]  pl_ddr_axi_rresp;
wire           pl_ddr_axi_rlast;
wire           pl_ddr_axi_rvalid;
wire           pl_ddr_axi_rready;

axi_protocol_converter_pl_ddr axi_protocol_converter_pl_ddr_u (
  .aclk                (pl_ddr_axi_lite_clk),                      // input wire aclk
  .aresetn             (pl_ddr_axi_lite_rstn),                // input wire aresetn
  .s_axi_awaddr        (pl_ddr_axi_lite_awaddr),      // input wire [31 : 0] s_axi_awaddr
  .s_axi_awprot        (pl_ddr_axi_lite_awprot),      // input wire [2 : 0] s_axi_awprot
  .s_axi_awvalid       (pl_ddr_axi_lite_awvalid),    // input wire s_axi_awvalid
  .s_axi_awready       (pl_ddr_axi_lite_awready),    // output wire s_axi_awready
  .s_axi_wdata         (pl_ddr_axi_lite_wdata),        // input wire [31 : 0] s_axi_wdata
  .s_axi_wstrb         (pl_ddr_axi_lite_wstrb),        // input wire [3 : 0] s_axi_wstrb
  .s_axi_wvalid        (pl_ddr_axi_lite_wvalid),      // input wire s_axi_wvalid
  .s_axi_wready        (pl_ddr_axi_lite_wready),      // output wire s_axi_wready
  .s_axi_bresp         (pl_ddr_axi_lite_bresp),        // output wire [1 : 0] s_axi_bresp
  .s_axi_bvalid        (pl_ddr_axi_lite_bvalid),      // output wire s_axi_bvalid
  .s_axi_bready        (pl_ddr_axi_lite_bready),      // input wire s_axi_bready
  .s_axi_araddr        (pl_ddr_axi_lite_araddr),      // input wire [31 : 0] s_axi_araddr
  .s_axi_arprot        (pl_ddr_axi_lite_arprot),      // input wire [2 : 0] s_axi_arprot
  .s_axi_arvalid       (pl_ddr_axi_lite_arvalid),    // input wire s_axi_arvalid
  .s_axi_arready       (pl_ddr_axi_lite_arready),    // output wire s_axi_arready
  .s_axi_rdata         (pl_ddr_axi_lite_rdata),        // output wire [31 : 0] s_axi_rdata
  .s_axi_rresp         (pl_ddr_axi_lite_rresp),        // output wire [1 : 0] s_axi_rresp
  .s_axi_rvalid        (pl_ddr_axi_lite_rvalid),      // output wire s_axi_rvalid
  .s_axi_rready        (pl_ddr_axi_lite_rready),      // input wire s_axi_rready
  .m_axi_awaddr        (pl_ddr_axi_awaddr),      // output wire [31 : 0] m_axi_awaddr
  .m_axi_awlen         (pl_ddr_axi_awlen),        // output wire [7 : 0] m_axi_awlen
  .m_axi_awsize        (pl_ddr_axi_awsize),      // output wire [2 : 0] m_axi_awsize
  .m_axi_awburst       (pl_ddr_axi_awburst),    // output wire [1 : 0] m_axi_awburst
  .m_axi_awlock        (pl_ddr_axi_awlock),      // output wire [0 : 0] m_axi_awlock
  .m_axi_awcache       (pl_ddr_axi_awcache),    // output wire [3 : 0] m_axi_awcache
  .m_axi_awprot        (pl_ddr_axi_awprot),      // output wire [2 : 0] m_axi_awprot
  .m_axi_awregion      (pl_ddr_axi_awregion),  // output wire [3 : 0] m_axi_awregion
  .m_axi_awqos         (pl_ddr_axi_awqos),        // output wire [3 : 0] m_axi_awqos
  .m_axi_awvalid       (pl_ddr_axi_awvalid),    // output wire m_axi_awvalid
  .m_axi_awready       (pl_ddr_axi_awready),    // input wire m_axi_awready
  .m_axi_wdata         (pl_ddr_axi_wdata),        // output wire [31 : 0] m_axi_wdata
  .m_axi_wstrb         (pl_ddr_axi_wstrb),        // output wire [3 : 0] m_axi_wstrb
  .m_axi_wlast         (pl_ddr_axi_wlast),        // output wire m_axi_wlast
  .m_axi_wvalid        (pl_ddr_axi_wvalid),      // output wire m_axi_wvalid
  .m_axi_wready        (pl_ddr_axi_wready),      // input wire m_axi_wready
  .m_axi_bresp         (pl_ddr_axi_bresp),        // input wire [1 : 0] m_axi_bresp
  .m_axi_bvalid        (pl_ddr_axi_bvalid),      // input wire m_axi_bvalid
  .m_axi_bready        (pl_ddr_axi_bready),      // output wire m_axi_bready
  .m_axi_araddr        (pl_ddr_axi_araddr),      // output wire [31 : 0] m_axi_araddr
  .m_axi_arlen         (pl_ddr_axi_arlen),        // output wire [7 : 0] m_axi_arlen
  .m_axi_arsize        (pl_ddr_axi_arsize),      // output wire [2 : 0] m_axi_arsize
  .m_axi_arburst       (pl_ddr_axi_arburst),    // output wire [1 : 0] m_axi_arburst
  .m_axi_arlock        (pl_ddr_axi_arlock),      // output wire [0 : 0] m_axi_arlock
  .m_axi_arcache       (pl_ddr_axi_arcache),    // output wire [3 : 0] m_axi_arcache
  .m_axi_arprot        (pl_ddr_axi_arprot),      // output wire [2 : 0] m_axi_arprot
  .m_axi_arregion      (pl_ddr_axi_arregion),  // output wire [3 : 0] m_axi_arregion
  .m_axi_arqos         (pl_ddr_axi_arqos),        // output wire [3 : 0] m_axi_arqos
  .m_axi_arvalid       (pl_ddr_axi_arvalid),    // output wire m_axi_arvalid
  .m_axi_arready       (pl_ddr_axi_arready),    // input wire m_axi_arready
  .m_axi_rdata         (pl_ddr_axi_rdata),        // input wire [31 : 0] m_axi_rdata
  .m_axi_rresp         (pl_ddr_axi_rresp),        // input wire [1 : 0] m_axi_rresp
  .m_axi_rlast         (pl_ddr_axi_rlast),        // input wire m_axi_rlast
  .m_axi_rvalid        (pl_ddr_axi_rvalid),      // input wire m_axi_rvalid
  .m_axi_rready        (pl_ddr_axi_rready)      // output wire m_axi_rready
);

pl_ddr_axi_interconnect pl_ddr_axi_u
  (
  .INTERCONNECT_ACLK   (ddr4_clk), 
  .INTERCONNECT_ARESETN(ddr4_aresetn),
  
  .S00_AXI_ARESET_OUT_N(),
  .S00_AXI_ACLK        (ddr4_clk),
  .S00_AXI_AWID        (ddr4_axi_awid   ),
  .S00_AXI_AWADDR      (ddr4_axi_awaddr ),
  .S00_AXI_AWLEN       (ddr4_axi_awlen  ),
  .S00_AXI_AWSIZE      (ddr4_axi_awsize ),
  .S00_AXI_AWBURST     (ddr4_axi_awburst),
  .S00_AXI_AWCACHE     (ddr4_axi_awcache),
  .S00_AXI_AWPROT      (ddr4_axi_awprot ),
  .S00_AXI_AWVALID     (ddr4_axi_awvalid),
  .S00_AXI_AWREADY     (ddr4_axi_awready),
  .S00_AXI_AWLOCK      (1'b0            ),
  .S00_AXI_AWQOS       (4'h0            ),
  .S00_AXI_WDATA       (ddr4_axi_wdata  ),
  .S00_AXI_WSTRB       (ddr4_axi_wstrb  ),
  .S00_AXI_WLAST       (ddr4_axi_wlast  ),
  .S00_AXI_WVALID      (ddr4_axi_wvalid ),
  .S00_AXI_WREADY      (ddr4_axi_wready ),
  .S00_AXI_BID         (ddr4_axi_bid    ),
  .S00_AXI_BRESP       (ddr4_axi_bresp  ),
  .S00_AXI_BVALID      (ddr4_axi_bvalid ),
  .S00_AXI_BREADY      (ddr4_axi_bready ),
  .S00_AXI_ARID        (ddr4_axi_arid   ),
  .S00_AXI_ARADDR      (ddr4_axi_araddr ),
  .S00_AXI_ARLEN       (ddr4_axi_arlen  ),
  .S00_AXI_ARSIZE      (ddr4_axi_arsize ),
  .S00_AXI_ARBURST     (ddr4_axi_arburst),
  .S00_AXI_ARCACHE     (ddr4_axi_arcache),
  .S00_AXI_ARVALID     (ddr4_axi_arvalid),
  .S00_AXI_ARREADY     (ddr4_axi_arready),
  .S00_AXI_ARLOCK      (1'b0            ),
  .S00_AXI_ARPROT      (3'h0            ),
  .S00_AXI_ARQOS       (4'h0            ),
  .S00_AXI_RID         (ddr4_axi_rid    ),
  .S00_AXI_RDATA       (ddr4_axi_rdata  ),
  .S00_AXI_RRESP       (ddr4_axi_rresp  ),
  .S00_AXI_RLAST       (ddr4_axi_rlast  ),
  .S00_AXI_RVALID      (ddr4_axi_rvalid ),
  .S00_AXI_RREADY      (ddr4_axi_rready ),
            
  .S01_AXI_ARESET_OUT_N(),
  .S01_AXI_ACLK        (ddr4_clk), 
  .S01_AXI_AWID        (nvme0_axi_awid   ), 
  .S01_AXI_AWADDR      (nvme0_axi_awaddr ),
  .S01_AXI_AWLEN       (nvme0_axi_awlen  ),
  .S01_AXI_AWSIZE      (nvme0_axi_awsize ),
  .S01_AXI_AWBURST     (nvme0_axi_awburst),
  .S01_AXI_AWVALID     (nvme0_axi_awvalid),
  .S01_AXI_AWREADY     (nvme0_axi_awready),
  .S01_AXI_AWLOCK      (1'b0             ),
  .S01_AXI_AWCACHE     (4'h0             ),
  .S01_AXI_AWPROT      (3'h0             ),
  .S01_AXI_AWQOS       (4'h0             ),
  .S01_AXI_WDATA       (nvme0_axi_wdata  ),
  .S01_AXI_WSTRB       (nvme0_axi_wstrb  ),
  .S01_AXI_WLAST       (nvme0_axi_wlast  ),
  .S01_AXI_WVALID      (nvme0_axi_wvalid ),
  .S01_AXI_WREADY      (nvme0_axi_wready ),
  .S01_AXI_BID         (nvme0_axi_bid    ),  
  .S01_AXI_BRESP       (nvme0_axi_bresp  ),
  .S01_AXI_BVALID      (nvme0_axi_bvalid ),
  .S01_AXI_BREADY      (nvme0_axi_bready ),
  .S01_AXI_ARID        (nvme0_axi_arid   ), 
  .S01_AXI_ARADDR      (nvme0_axi_araddr ),
  .S01_AXI_ARLEN       (nvme0_axi_arlen  ),
  .S01_AXI_ARSIZE      (nvme0_axi_arsize ),
  .S01_AXI_ARBURST     (nvme0_axi_arburst),
  .S01_AXI_ARVALID     (nvme0_axi_arvalid),
  .S01_AXI_ARREADY     (nvme0_axi_arready),
  .S01_AXI_ARLOCK      (1'b0             ),
  .S01_AXI_ARCACHE     (4'h0             ),
  .S01_AXI_ARPROT      (3'h0             ),
  .S01_AXI_ARQOS       (4'h0             ),
  .S01_AXI_RID         (nvme0_axi_rid    ),  
  .S01_AXI_RDATA       (nvme0_axi_rdata  ),
  .S01_AXI_RRESP       (nvme0_axi_rresp  ),
  .S01_AXI_RLAST       (nvme0_axi_rlast  ),
  .S01_AXI_RVALID      (nvme0_axi_rvalid ),
  .S01_AXI_RREADY      (nvme0_axi_rready ),
  
  .S02_AXI_ARESET_OUT_N(),
  .S02_AXI_ACLK        (pl_ddr_axi_lite_clk), 
  .S02_AXI_AWID        (4'h0   ), 
  .S02_AXI_AWADDR      (pl_ddr_axi_awaddr ),
  .S02_AXI_AWLEN       (pl_ddr_axi_awlen  ),
  .S02_AXI_AWSIZE      (pl_ddr_axi_awsize ),
  .S02_AXI_AWBURST     (pl_ddr_axi_awburst),
  .S02_AXI_AWVALID     (pl_ddr_axi_awvalid),
  .S02_AXI_AWREADY     (pl_ddr_axi_awready),
  .S02_AXI_AWLOCK      (1'b0             ),
  .S02_AXI_AWCACHE     (4'h0             ),
  .S02_AXI_AWPROT      (3'h0             ),
  .S02_AXI_AWQOS       (4'h0             ),
  .S02_AXI_WDATA       (pl_ddr_axi_wdata  ),
  .S02_AXI_WSTRB       (pl_ddr_axi_wstrb  ),
  .S02_AXI_WLAST       (pl_ddr_axi_wlast  ),
  .S02_AXI_WVALID      (pl_ddr_axi_wvalid ),
  .S02_AXI_WREADY      (pl_ddr_axi_wready ),
  .S02_AXI_BID         (4'h0    ),  
  .S02_AXI_BRESP       (pl_ddr_axi_bresp  ),
  .S02_AXI_BVALID      (pl_ddr_axi_bvalid ),
  .S02_AXI_BREADY      (pl_ddr_axi_bready ),
  .S02_AXI_ARID        (pl_ddr_axi_arid   ), 
  .S02_AXI_ARADDR      (pl_ddr_axi_araddr ),
  .S02_AXI_ARLEN       (pl_ddr_axi_arlen  ),
  .S02_AXI_ARSIZE      (pl_ddr_axi_arsize ),
  .S02_AXI_ARBURST     (pl_ddr_axi_arburst),
  .S02_AXI_ARVALID     (pl_ddr_axi_arvalid),
  .S02_AXI_ARREADY     (pl_ddr_axi_arready),
  .S02_AXI_ARLOCK      (1'b0             ),
  .S02_AXI_ARCACHE     (4'h0             ),
  .S02_AXI_ARPROT      (3'h0             ),
  .S02_AXI_ARQOS       (4'h0             ),
  .S02_AXI_RID         (4'h0    ),  
  .S02_AXI_RDATA       (pl_ddr_axi_rdata  ),
  .S02_AXI_RRESP       (pl_ddr_axi_rresp  ),
  .S02_AXI_RLAST       (pl_ddr_axi_rlast  ),
  .S02_AXI_RVALID      (pl_ddr_axi_rvalid ),
  .S02_AXI_RREADY      (pl_ddr_axi_rready ),
  
  .M00_AXI_ARESET_OUT_N(),
  .M00_AXI_ACLK        (ddr4_clk),
  .M00_AXI_AWID        (i_axi_awid   ),
  .M00_AXI_AWADDR      (i_axi_awaddr ),
  .M00_AXI_AWLEN       (i_axi_awlen  ),
  .M00_AXI_AWSIZE      (i_axi_awsize ),
  .M00_AXI_AWBURST     (i_axi_awburst),
  .M00_AXI_AWLOCK      (i_axi_awlock ),
  .M00_AXI_AWCACHE     (i_axi_awcache),
  .M00_AXI_AWPROT      (i_axi_awprot ),
  .M00_AXI_AWQOS       (i_axi_awqos  ),
  .M00_AXI_AWVALID     (i_axi_awvalid),
  .M00_AXI_AWREADY     (i_axi_awready),
  .M00_AXI_WDATA       (i_axi_wdata  ),
  .M00_AXI_WSTRB       (i_axi_wstrb  ),
  .M00_AXI_WLAST       (i_axi_wlast  ),
  .M00_AXI_WVALID      (i_axi_wvalid ),
  .M00_AXI_WREADY      (i_axi_wready ),
  .M00_AXI_BID         (i_axi_bid    ),
  .M00_AXI_BRESP       (i_axi_bresp  ),
  .M00_AXI_BVALID      (i_axi_bvalid ),
  .M00_AXI_BREADY      (i_axi_bready ),
  .M00_AXI_ARID        (i_axi_arid   ),
  .M00_AXI_ARADDR      (i_axi_araddr ),
  .M00_AXI_ARLEN       (i_axi_arlen  ),
  .M00_AXI_ARSIZE      (i_axi_arsize ),
  .M00_AXI_ARBURST     (i_axi_arburst),
  .M00_AXI_ARLOCK      (i_axi_arlock ),
  .M00_AXI_ARCACHE     (i_axi_arcache),
  .M00_AXI_ARPROT      (i_axi_arprot ),
  .M00_AXI_ARQOS       (i_axi_arqos  ),
  .M00_AXI_ARVALID     (i_axi_arvalid),
  .M00_AXI_ARREADY     (i_axi_arready),
  .M00_AXI_RID         (i_axi_rid    ),
  .M00_AXI_RDATA       (i_axi_rdata  ),
  .M00_AXI_RRESP       (i_axi_rresp  ),
  .M00_AXI_RLAST       (i_axi_rlast  ),
  .M00_AXI_RVALID      (i_axi_rvalid ),
  .M00_AXI_RREADY      (i_axi_rready ));

ddr4_0 ddr4_1200M_U
  (
	.sys_rst           						        (1'b0					      ),
	.c0_sys_clk_p                         (c0_sys_clk_p		    ),
	.c0_sys_clk_n                         (c0_sys_clk_n		    ),
	.c0_ddr4_act_n          				      (c0_ddr4_act_n	    ),
	.c0_ddr4_adr            				      (c0_ddr4_adr		    ),
	.c0_ddr4_ba             				      (c0_ddr4_ba			    ),
	.c0_ddr4_bg             				      (c0_ddr4_bg			    ),
	.c0_ddr4_cke            				      (c0_ddr4_cke		    ),
	.c0_ddr4_odt            				      (c0_ddr4_odt		    ),
	.c0_ddr4_cs_n           				      (c0_ddr4_cs_n		    ),
	.c0_ddr4_ck_t           				      (c0_ddr4_ck_t		    ),
	.c0_ddr4_ck_c           				      (c0_ddr4_ck_c		    ),
	.c0_ddr4_reset_n        				      (c0_ddr4_reset_n_int),
	.c0_ddr4_dm_dbi_n       				      (c0_ddr4_dm_dbi_n	  ),
	.c0_ddr4_dq             				      (c0_ddr4_dq				  ),
	.c0_ddr4_dqs_c          				      (c0_ddr4_dqs_c		  ),
	.c0_ddr4_dqs_t          				      (c0_ddr4_dqs_t		  ),
	.c0_init_calib_complete 				      (init_calib_complete),
	.c0_ddr4_ui_clk                	      (ddr4_clk				    ),
	.c0_ddr4_ui_clk_sync_rst       	      (c0_ddr4_rst			  ),
	.dbg_clk                              (dbg_clk				    ),
	.dbg_bus         			    			      (dbg_bus			  	  ), 
	
// Slave Interface
	.c0_ddr4_aresetn                     	(ddr4_aresetn		),
	.c0_ddr4_s_axi_awid                  	(i_axi_awid			),
	.c0_ddr4_s_axi_awaddr                	(i_axi_awaddr[30:0]	),
	.c0_ddr4_s_axi_awlen                 	(i_axi_awlen		),
	.c0_ddr4_s_axi_awsize                	(i_axi_awsize		),
	.c0_ddr4_s_axi_awburst               	(i_axi_awburst	),
	.c0_ddr4_s_axi_awvalid               	(i_axi_awvalid	),
	.c0_ddr4_s_axi_awready               	(i_axi_awready	),
	.c0_ddr4_s_axi_awlock                	(i_axi_awlock   ),
	.c0_ddr4_s_axi_awcache               	(i_axi_awcache	),
	.c0_ddr4_s_axi_awprot                	(i_axi_awprot		),
	.c0_ddr4_s_axi_awqos                 	(i_axi_awqos    ),
	.c0_ddr4_s_axi_wdata                 	(i_axi_wdata		),
	.c0_ddr4_s_axi_wstrb                 	(i_axi_wstrb		),
	.c0_ddr4_s_axi_wlast                 	(i_axi_wlast		),
	.c0_ddr4_s_axi_wvalid                	(i_axi_wvalid		),
	.c0_ddr4_s_axi_wready                	(i_axi_wready		),
	.c0_ddr4_s_axi_bid                   	(i_axi_bid			),
	.c0_ddr4_s_axi_bresp                 	(i_axi_bresp		),
	.c0_ddr4_s_axi_bvalid                	(i_axi_bvalid		),
	.c0_ddr4_s_axi_bready                	(i_axi_bready		),
	.c0_ddr4_s_axi_arid                  	(i_axi_arid			),
	.c0_ddr4_s_axi_araddr                	(i_axi_araddr[30:0] ),
	.c0_ddr4_s_axi_arlen                 	(i_axi_arlen		),
	.c0_ddr4_s_axi_arsize                	(i_axi_arsize		),
	.c0_ddr4_s_axi_arburst               	(i_axi_arburst	),
	.c0_ddr4_s_axi_arvalid               	(i_axi_arvalid	),
	.c0_ddr4_s_axi_arready               	(i_axi_arready	),
	.c0_ddr4_s_axi_arlock                	(i_axi_arlock   ),
	.c0_ddr4_s_axi_arcache               	(i_axi_arcache	),
	.c0_ddr4_s_axi_arprot                	(i_axi_arprot   ),
	.c0_ddr4_s_axi_arqos                 	(i_axi_arqos    ),
	.c0_ddr4_s_axi_rid                   	(i_axi_rid			),
	.c0_ddr4_s_axi_rdata                 	(i_axi_rdata		),
	.c0_ddr4_s_axi_rresp                 	(i_axi_rresp		),
	.c0_ddr4_s_axi_rlast                 	(i_axi_rlast		),
	.c0_ddr4_s_axi_rvalid                	(i_axi_rvalid		),
	.c0_ddr4_s_axi_rready                	(i_axi_rready		)
);

endmodule


