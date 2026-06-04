`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/12/29 17:21:54
// Design Name: 
// Module Name: ten_gb_ddr_wr_rd
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module ten_gb_ddr_ctrl_top(
  //Systerm Signals
  input            refx1_clk,
  input            m122_rst,
  input            axi_clk,
  input            axi_rstn,
  input            tx_clk,
  input            rx_clk,
  input            tx_rstn,
  input            rx_rstn,
  input            init_calib_complete,
  // AXI Bus Master interface
  output    [3:0]  axi_awid,
  output   [30:0]  axi_awaddr,
  output    [7:0]  axi_awlen,
  output    [2:0]  axi_awsize,
  output    [1:0]  axi_awburst,
  output           axi_awvalid,
  input            axi_awready,
  output   [63:0]  axi_wdata,
  output   [31:0]  axi_wstrb,
  output           axi_wlast,
  output           axi_wvalid,
  input            axi_wready,
  input     [3:0]  axi_bid,
  input     [1:0]  axi_bresp,
  input            axi_bvalid,
  output           axi_bready,
  output    [3:0]  axi_arid,
  output   [30:0]  axi_araddr,
  output    [7:0]  axi_arlen,
  output    [2:0]  axi_arsize,
  output    [1:0]  axi_arburst,
  output           axi_arvalid,
  input            axi_arready,
  input     [3:0]  axi_rid,
  input    [63:0]  axi_rdata,
  input     [1:0]  axi_rresp,
  input            axi_rlast,
  input            axi_rvalid,
  output           axi_rready,
  //To Ten GB Eth
  output  [64:0]   ten_g_tx_ddr_fifo_data_o,
  output           ten_g_tx_ddr_fifo_data_valid_o,
  output           ten_g_tx_ddr_fifo_empty_o,
  output  [10:0]   ten_g_tx_ddr_fifo_data_count_o,
  input            ten_g_tx_ddr_fifo_rd_en_i,
  input [63:0]     ten_g_rx_ddr_fifo_data_i,
  input            ten_g_rx_ddr_fifo_data_valid_i,
  output           tg_ddr_tx_comp_otg,
  //From register
  input            tg_ddr_reg_wr_en,
  input            tg_ddr_tx_start_i,
  input [31:0]     tg_ddr_tx_len_i,
  input [31:0]     tg_ddr_tx_addr_i,
  output           tg_ddr_tx_comp_o,
  input            tg_ddr_rx_start_i,
  input [39:0]     tg_ddr_rx_len_i,
  input [31:0]     tg_ddr_rx_addr_i,
  output           tg_ddr_rx_comp_o
    );
    
wire  					wr_info_ren			;
//wire [63:0]				wr_info_rdata		;
wire [71:0]				wr_info_rdata		;
wire 					wr_info_empty		;

wire  					wr_data_ren			;
wire [63:0]			    wr_data_rdata		;
wire 					wr_data_empty		;

wire [63:0] 			rd_info_rdata		;
wire 					rd_info_ren		;
wire  					rd_info_empty		;

wire 					rd_rdata_ren		;
wire  [63:0]			rd_rdata_rdata		;
wire 					rd_rdata_empty	  	;    

wire                   tg_ddr_tx_start     ;
wire  [31:0]		   tg_ddr_tx_len		;
wire  [31:0]		   tg_ddr_tx_addr		;
wire                   tg_ddr_tx_comp       ;
wire                   tg_ddr_rx_start     ;
wire  [39:0]		   tg_ddr_rx_len		;
wire  [31:0]		   tg_ddr_rx_addr		;
wire                  tg_ddr_rx_comp       ;

//ila1x32 ila_tg_ddr_tx_start_i(
//    .clk(refx1_clk),
//    .probe0(tg_ddr_tx_start_i)
//);

assign tg_ddr_tx_comp_otg = tg_ddr_tx_comp;
byt_cdc_dff
  sync_u0(
  // clock and reset
  .clk   (tx_clk),
  .srst  (~tx_rstn),
  // control signals
  .sin   (tg_ddr_tx_start_i),
  .sout  (tg_ddr_tx_start),
  .sout_q());

byt_cdc_dff
  sync_u1(
  // clock and reset
  .clk   (refx1_clk),
  .srst  (m122_rst),
  // control signals
  .sin   (tg_ddr_tx_comp),
  .sout  (tg_ddr_tx_comp_o),
  .sout_q());

byt_cdc_dff
  sync_u2(
  // clock and reset
  .clk   (rx_clk),
  .srst  (~rx_rstn),
  // control signals
  .sin   (tg_ddr_rx_start_i),
  .sout  (tg_ddr_rx_start),
  .sout_q());

byt_cdc_dff
  sync_u3(
  // clock and reset
  .clk   (refx1_clk),
  .srst  (m122_rst),
  // control signals
  .sin   (tg_ddr_rx_comp),
  .sout  (tg_ddr_rx_comp_o),
  .sout_q());

blk_mem_gen_tgIP blk_tg_ddr_tx_len (
  .clka(refx1_clk),    // input wire clka
  .wea(tg_ddr_reg_wr_en),      // input wire [0 : 0] wea
  .addra(0),  // input wire [0 : 0] addra
  .dina(tg_ddr_tx_len_i),    // input wire [15 : 0] dina
  .clkb(tx_clk),    // input wire clkb
  .addrb(0),  // input wire [0 : 0] addrb
  .doutb(tg_ddr_tx_len)  // output wire [15 : 0] doutb
);

blk_mem_gen_tgIP blk_tg_ddr_tx_addr (
  .clka(refx1_clk),    // input wire clka
  .wea(tg_ddr_reg_wr_en),      // input wire [0 : 0] wea
  .addra(0),  // input wire [0 : 0] addra
  .dina(tg_ddr_tx_addr_i),    // input wire [15 : 0] dina
  .clkb(tx_clk),    // input wire clkb
  .addrb(0),  // input wire [0 : 0] addrb
  .doutb(tg_ddr_tx_addr)  // output wire [15 : 0] doutb
);

blk_mem_gen_tgMAC blk_tg_ddr_rx_len (
  .clka(refx1_clk),    // input wire clka
  .wea(tg_ddr_reg_wr_en),      // input wire [0 : 0] wea
  .addra(0),  // input wire [0 : 0] addra
  .dina({8'b0, tg_ddr_rx_len_i}),    // input wire [15 : 0] dina
  .clkb(rx_clk),    // input wire clkb
  .addrb(0),  // input wire [0 : 0] addrb
  .doutb({8'b0, tg_ddr_rx_len})  // output wire [15 : 0] doutb
);

blk_mem_gen_tgIP blk_tg_ddr_rx_addr (
  .clka(refx1_clk),    // input wire clka
  .wea(tg_ddr_reg_wr_en),      // input wire [0 : 0] wea
  .addra(0),  // input wire [0 : 0] addra
  .dina(tg_ddr_rx_addr_i),    // input wire [15 : 0] dina
  .clkb(rx_clk),    // input wire clkb
  .addrb(0),  // input wire [0 : 0] addrb
  .doutb(tg_ddr_rx_addr)  // output wire [15 : 0] doutb
);
 
tg_ddr_wr_rd_ctrl tg_ddr_wr_rd_ctrl_U
(
	
	.tx_clk					       (tx_clk		), 
	.tx_rstn				       (tx_rstn		),
	.rx_clk					       (rx_clk		),
	.rx_rstn				       (rx_rstn		),
	
	.aclk					       (axi_clk			), //300M
	.arst_n					       (axi_rstn   		), 	
	
	.init_phy_complete		       (init_calib_complete), //~init_calib_complete

    .ten_g_tx_ddr_fifo_data_o      (ten_g_tx_ddr_fifo_data_o),
    .ten_g_tx_ddr_fifo_data_valid_o(ten_g_tx_ddr_fifo_data_valid_o),
    .ten_g_tx_ddr_fifo_empty_o     (ten_g_tx_ddr_fifo_empty_o),
    .ten_g_tx_ddr_fifo_rd_en_i     (ten_g_tx_ddr_fifo_rd_en_i),
    .ten_g_rx_ddr_fifo_data_i      (ten_g_rx_ddr_fifo_data_i),
    .ten_g_rx_ddr_fifo_data_valid_i(ten_g_rx_ddr_fifo_data_valid_i),
    .ten_g_tx_ddr_fifo_data_count_i (ten_g_tx_ddr_fifo_data_count_o),
    
    .tg_ddr_tx_start               (tg_ddr_tx_start),
    .tg_ddr_tx_len                 (tg_ddr_tx_len),  
    .tg_ddr_tx_addr                (tg_ddr_tx_addr),
    .tg_ddr_tx_comp                (tg_ddr_tx_comp),
    .tg_ddr_rx_start               (tg_ddr_rx_start),
    .tg_ddr_rx_len                 (tg_ddr_rx_len),  
    .tg_ddr_rx_addr                (tg_ddr_rx_addr),
    .tg_ddr_rx_comp                (tg_ddr_rx_comp),

	.wr_info_ren			       (wr_info_ren		),
	.wr_info_rdata			       (wr_info_rdata		),
	.wr_info_empty			       (wr_info_empty		),

	.wr_data_ren			       (wr_data_ren		),
	.wr_data_rdata			       (wr_data_rdata		),
	.wr_data_empty			       (wr_data_empty		),

	.rd_info_ren			       (rd_info_ren		),
	.rd_info_rdata			       (rd_info_rdata		),
	.rd_info_empty			       (rd_info_empty		),

	.rd_data_ren			       (rd_rdata_ren		),
	.rd_data_rdata			       (rd_rdata_rdata		),
	.rd_data_empty			       (rd_rdata_empty		)
	
	//PS
    
);

tg_ddr4_app tg_ddr4_app_u
(
	.aclk							(axi_clk				), 
	.arst_n							(axi_rstn    			), 	

	.init_phy_complete				(init_calib_complete	),

	.uclk							(tx_clk			),
//write
	.wr_len_ren					    (wr_info_ren			),
	.wr_len_rdata					(wr_info_rdata			),
	.wr_len_empty					(wr_info_empty			),
	
	.wr_data_ren					(wr_data_ren			),
	.wr_data_rdata					(wr_data_rdata			),
	.wr_data_empty					(wr_data_empty			),

//read
	.axi_infor_rdata				(rd_info_rdata			),
	.axi_infor_ren					(rd_info_ren			),
	.axi_infor_empty       			(rd_info_empty			),
	
	.rd_rdata_ren					(rd_rdata_ren			),
	.rd_rdata_rdata					(rd_rdata_rdata			),
	.rd_rdata_empty					(rd_rdata_empty			),
//
	.axi_wid						(axi_awid			),
	.axi_waddr						(axi_awaddr		    ),
	.axi_wlen						(axi_awlen			),
	.axi_wsize						(axi_awsize		    ),
	.axi_wburst						(axi_awburst		),
//	.axi_wlock						(axi_wlock			),
	.axi_wcache						(axi_awcache		),
	.axi_wprot						(axi_awprot		    ),
	.axi_wvalid						(axi_awvalid		),
	.axi_wready						(axi_awready		), 
	
//	.axi_wd_wid						(ddr4_axi_wwid			),
	.axi_wd_data					(axi_wdata			),
	.axi_wd_strb					(axi_wstrb			),
	.axi_wd_last					(axi_wlast			),  
	.axi_wd_valid					(axi_wvalid 		),
	.axi_wd_wready					(axi_wready 		),
	
	
	.axi_wd_bid						(axi_bid			),
	.axi_wd_bresp					(axi_bresp			),
	.axi_wd_bvalid					(axi_bvalid 		),
	.axi_wd_bready					(axi_bready 		),

	.axi_rready						(axi_arready		),
	.axi_rid						(axi_arid			),
	.axi_raddr						(axi_araddr 		),
	.axi_rlen						(axi_arlen			),
	.axi_rsize						(axi_arsize 		),
	.axi_rburst						(axi_arburst		),
	.axi_rlock						(axi_arlock 	 	),
	.axi_rcache						(axi_arcache		),
	.axi_rprot						(axi_arprot 		),
	.axi_rvalid						(axi_arvalid		),

	.axi_rd_bid						(axi_rid			),
	.axi_rd_rresp					(axi_rresp			),
	.axi_rd_rvalid					(axi_rvalid 		),
	.axi_rd_data					(axi_rdata			),
	.axi_rd_last					(axi_rlast			),
	.axi_rd_rready					(axi_rready 		),
	
	.ten_g_tx_ddr_fifo_data_count_o (ten_g_tx_ddr_fifo_data_count_o) 
);
    
endmodule
