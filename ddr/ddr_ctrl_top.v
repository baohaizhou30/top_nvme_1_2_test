
module ddr_ctrl_top #
(
	parameter 					CTL_SIG_CMD       		= 1,	//01:incr
	parameter 					CTL_SIG_WIDTH       	= 4,	//Control signal width,bytess in transfer,
																//'b100   16
																//'b101   32
																//'b110   64
																//'b111   128

	parameter 					C_AXI_ID_WIDTH       	= 6,
    parameter 					C_AXI_ADDR_WIDTH     	= 49,
    parameter 					C_AXI_DATA_WIDTH     	= 128
)
(
	input                   			x2_clk				, //245.76M
	input                   			x2_rstn				, 
	input                   			x4_clk				, //491.52M
	input                   			x4_rstn				,

//write cfg
	output 								wr_pro_comp 		,
	input   [31:0]						wr_test				,
	input 								wr_flag				,
	input                               wr_stop             ,
	input 	[31:0]						wr_addr				,
	input 	[39:0]						wr_len				,
	input 	[31:0]						wr_chan_sel			,
//read cfg
	output 								rd_pro_comp			,
	input 								rd_flag				,
	input 	[31:0]						rd_addr				,
	input 	[27:0]						rd_len				,
	input 	[31:0]						ps_trans_addr		,
//from rx
    input        	 	 	            rx_ant0_flag  		,
    input   [031:0] 			        rx_filter_data    	,
//from orx
	input 								rx_vld				,
	input 	[63:0]						rx_data				,
//from orx_5_8
	input 								rx_vld_5_8			,
	input 	[63:0]						rx_data_5_8			,
//from orx_1_2
	input 								rx_vld_1_2			,
	input 	[63:0]						rx_data_1_2			,
//from ps
	input 								ps_rf_en		    ,
	input 	[31:0]						ps_rf_data		    ,
	
	// to PS
	input                            	axi_s_awready	, 
	output 	  [C_AXI_ID_WIDTH-1:0]  	axi_s_awid		, 
	output 	  [C_AXI_ADDR_WIDTH-1:0] 	axi_s_awaddr	, 
	output [7:0]                    	axi_s_awlen		, 
	output [2:0]                        axi_s_awsize	, 
	output [1:0]                        axi_s_awburst	, 
	output [1:0]                        axi_s_awlock	, 
	output [3:0]                        axi_s_awcache	, 
	output [3:0]                        axi_s_awqos		, 
	output 	                        	axi_s_awuser	, 
	output [2:0]                        axi_s_awprot	, 
	output                           	axi_s_awvalid	, 
	
	input                               axi_s_ready		,
	output [C_AXI_DATA_WIDTH-1:0]    	axi_s_data		, 
	output [C_AXI_DATA_WIDTH/8-1:0]     axi_s_strb		, 
	output                            	axi_s_last		, 
	output                            	axi_s_valid		, 
	
	input  [C_AXI_ID_WIDTH-1:0]         axi_s_bid		, 
	input  [1:0]                        axi_s_bresp		, 
	input                               axi_s_bvalid	,
	output                           	axi_s_bready	,
	
	output reg 							ddr_calib_comp,
	 input [31:0] lat_i,
   input [31:0]                         lon_i,
   input [31:0]                         hae_i,
   input [31:0]                         nsat_i,
   input [31:0]                         yyyymmdd_i,
   input [31:0]                         hhhhmmss_i,
   input [31:0]                         one_second_counter_i,
   input [31:0]                         cap_freq_i,
   input [31:0]                         interval_max_i,
   input [31:0]                         time_sample_counter_i,
   output [31:0] ddr4_waddr_reg,
   input [1:0] decim_set_ok_i,
   input                                nvme_test_mode_i,
   input             				    init_calib_complete	,
  // AXI write address channel signals
   input                 	            ddr4_clk			,
    input                  	            ddr4_aresetn		,
	output  [3:0]      			    ddr4_axi_awid		,
	output  [30:0]    			      ddr4_axi_awaddr		,
	output  [7:0]                ddr4_axi_awlen		,
	output  [2:0]                ddr4_axi_awsize		,
	output  [1:0]                ddr4_axi_awburst	,
	output  [3:0]                ddr4_axi_awcache	,
	output  [2:0]                ddr4_axi_awprot		,
	output                       ddr4_axi_awvalid	,
	input                      ddr4_axi_awready	,
	output  [255:0]   			      ddr4_axi_wdata		,
	output  [31:0]  				      ddr4_axi_wstrb		,
	output                       ddr4_axi_wlast		,
	output                       ddr4_axi_wvalid		,
	input                      ddr4_axi_wready		,
	output                       ddr4_axi_bready		,
	input [3:0]      		    	ddr4_axi_bid	    ,
	input [1:0]                ddr4_axi_bresp		,
	input                      ddr4_axi_bvalid		,
	output  [3:0]      			    ddr4_axi_arid		  ,
	output  [30:0]    			      ddr4_axi_araddr		,
	output  [7:0]                ddr4_axi_arlen		,
	output  [2:0]                ddr4_axi_arsize		,
	output  [1:0]                ddr4_axi_arburst	,
	output                       ddr4_axi_arlock    ,
	output  [3:0]                ddr4_axi_arcache	,
	output  [2:0]                ddr4_axi_arprot    ,
	output                       ddr4_axi_arvalid	,
	input                      ddr4_axi_arready	,
	output                       ddr4_axi_rready		,
	input [3:0]      			    ddr4_axi_rid		  ,
	input [255:0]    			    ddr4_axi_rdata		,
	input [1:0]                ddr4_axi_rresp		,
	input                      ddr4_axi_rlast		,
	input                      ddr4_axi_rvalid		
);

wire  					wr_info_ren			;
//wire [63:0]				wr_info_rdata		;
wire [71:0]				wr_info_rdata		;
wire 					wr_info_empty		;

wire  					wr_data_ren			;
wire [255:0]			wr_data_rdata		;
wire 					wr_data_empty		;

wire [63:0] 			rd_info_rdata		;
wire 					rd_info_ren		;
wire  					rd_info_empty		;

wire 					rd_rdata_ren		;
wire  [255:0]			rd_rdata_rdata		;
wire 					rd_rdata_empty	  	;




reg 				ddr_calib_comp_r		;
always @(posedge x2_clk) begin
	ddr_calib_comp_r <= init_calib_complete	;
	ddr_calib_comp	 <= ddr_calib_comp_r	;
end

wr_rd_ctrl wr_rd_ctrl_U
(
	
	.x2_clk					(x2_clk				), //245.76M
	.x2_rstn				(x2_rstn			),
	.x4_clk					(x4_clk				),
	.x4_rstn				(x4_rstn			),
	
	.aclk					(ddr4_clk			), //300M
	.arst_n					(ddr4_aresetn		), 	
	
	.init_phy_complete		(init_calib_complete	), //~init_calib_complete
	
	.wr_test			    (wr_test		    ),
	.wr_pro_comp			(wr_pro_comp		),
	.wr_flag				(wr_flag			),
	.wr_stop				(wr_stop			),
	.wr_addr				(wr_addr			),
	.wr_len					(wr_len				),
	.wr_chan_sel			(wr_chan_sel		),

	.rd_pro_comp			(rd_pro_comp		),
	.rd_flag				(rd_flag			),
	.rd_addr				(rd_addr			),
	.rd_len					(rd_len				),
	.ps_trans_addr			(ps_trans_addr		),

	.rx_ant0_flag  		    (rx_ant0_flag  		),
	.rx_filter_data    	    (rx_filter_data    	), 

	.rx_vld					(rx_vld				),
	.rx_data				(rx_data			),

	.rx_vld_5_8				(rx_vld_5_8			),
	.rx_data_5_8			(rx_data_5_8		),
	
	.rx_vld_1_2				(rx_vld_1_2			),
	.rx_data_1_2			(rx_data_1_2		),
	
	.ps_rf_data			    (ps_rf_data	     ),
	.ps_rf_en			    (ps_rf_en			 ),
	
	.wr_info_ren			(wr_info_ren		),
	.wr_info_rdata			(wr_info_rdata		),
	.wr_info_empty			(wr_info_empty		),
	
	.wr_data_ren			(wr_data_ren		),
	.wr_data_rdata			(wr_data_rdata		),
	.wr_data_empty			(wr_data_empty		),
	
	.rd_info_ren			(rd_info_ren		),
	.rd_info_rdata			(rd_info_rdata		),
	.rd_info_empty			(rd_info_empty		),
	
	.rd_data_ren			(rd_rdata_ren		),
	.rd_data_rdata			(rd_rdata_rdata		),
	.rd_data_empty			(rd_rdata_empty		),
	
	//PS
    .axi_wready				(axi_s_awready  ), 
    .axi_wid				(axi_s_awid     ), 
    .axi_waddr				(axi_s_awaddr   ), 
    .axi_wlen				(axi_s_awlen    ), 
    .axi_wsize				(axi_s_awsize   ), 
    .axi_wburst				(axi_s_awburst  ), 
    .axi_wlock				(axi_s_awlock   ), 
    .axi_wcache				(axi_s_awcache  ), 
    .axi_wqos				(axi_s_awqos    ), 
    .axi_wuser				(axi_s_awuser   ), 
    .axi_wprot				(axi_s_awprot   ), 
    .axi_wvalid				(axi_s_awvalid  ), 

    .axi_wd_wready			(axi_s_ready   ),
    .axi_wd_data			(axi_s_data    ), 
    .axi_wd_strb			(axi_s_strb    ), 
    .axi_wd_last			(axi_s_last    ), 
    .axi_wd_valid			(axi_s_valid   ), 

    .axi_wd_bid				(axi_s_bid      ), 
    .axi_wd_bresp			(axi_s_bresp    ), 
    .axi_wd_bvalid			(axi_s_bvalid   ),
    .axi_wd_bready			(axi_s_bready   ),
    .lat_i(lat_i),
    .lon_i(lon_i),
    .hae_i(hae_i),
    .nsat_i(nsat_i),
    .yyyymmdd_i(yyyymmdd_i),
    .hhhhmmss_i(hhhhmmss_i),
    .one_second_counter_i(one_second_counter_i),
    .cap_freq_i(cap_freq_i),
    .interval_max_i(interval_max_i),
    .time_sample_counter_i(time_sample_counter_i),
    .decim_set_ok_i(decim_set_ok_i),
    .nvme_test_mode_i(nvme_test_mode_i)
);

wire [30:0] ddr4_waddr;
wire ddr4_waddr_en;

blk_mem_gen_tgIP blk_ddr4_waddr (
  .clka(ddr4_clk),    // input wire clka
  .wea(ddr4_waddr_en),      // input wire [0 : 0] wea
  .addra(0),  // input wire [0 : 0] addra
  .dina({1'b0,ddr4_waddr}),    // input wire [15 : 0] dina
  .clkb(x4_clk),    // input wire clkb
  .addrb(0),  // input wire [0 : 0] addrb
  .doutb(ddr4_waddr_reg)  // output wire [15 : 0] doutb
);

//ila1x32 ila_ddr_waddr(
//    .clk(x4_clk),
//    .probe0(ddr4_waddr_reg)
//);
wire wr_stop_ddr;
byt_cdc_dff
  sync_u0(
  // clock and reset
  .clk   (ddr4_clk),
  .srst  (~ddr4_aresetn),
  // control signals
  .sin   (wr_stop),
  .sout  (wr_stop_ddr),
  .sout_q());


ddr4_app ddr4_app_u
(
	.aclk							(ddr4_clk				), 
	.arst_n							(ddr4_aresetn			), 	

	.init_phy_complete				(init_calib_complete	),
	.wr_stop_ddr                    (wr_stop_ddr            ),

	.uclk							(x2_clk					),
//write
	.wr_len_ren					    (wr_info_ren			),
	.wr_len_rdata					(wr_info_rdata			),
	.wr_len_empty					(wr_info_empty			),
	
	.wr_data_ren					(wr_data_ren			),
	.wr_data_rdata					(wr_data_rdata			),
	.wr_data_empty					(wr_data_empty			),

    .ddr4_waddr                     (ddr4_waddr             ),
    .ddr4_waddr_en                  (ddr4_waddr_en          ),
//read
	.axi_infor_rdata				(rd_info_rdata			),
	.axi_infor_ren					(rd_info_ren			),
	.axi_infor_empty       			(rd_info_empty			),
	
	.rd_rdata_ren					(rd_rdata_ren			),
	.rd_rdata_rdata					(rd_rdata_rdata			),
	.rd_rdata_empty					(rd_rdata_empty			),
//
	.axi_wid						(ddr4_axi_awid			),
	.axi_waddr						(ddr4_axi_awaddr		),
	.axi_wlen						(ddr4_axi_awlen			),
	.axi_wsize						(ddr4_axi_awsize		),
	.axi_wburst						(ddr4_axi_awburst		),
//	.axi_wlock						(ddr4_axi_wlock			),
	.axi_wcache						(ddr4_axi_awcache		),
	.axi_wprot						(ddr4_axi_awprot		),
	.axi_wvalid						(ddr4_axi_awvalid		),
	.axi_wready						(ddr4_axi_awready		), 
	
//	.axi_wd_wid						(ddr4_axi_wwid			),
	.axi_wd_data					(ddr4_axi_wdata			),
	.axi_wd_strb					(ddr4_axi_wstrb			),
	.axi_wd_last					(ddr4_axi_wlast			),  
	.axi_wd_valid					(ddr4_axi_wvalid		),
	.axi_wd_wready					(ddr4_axi_wready		),
	
	
	.axi_wd_bid						(ddr4_axi_bid			),
	.axi_wd_bresp					(ddr4_axi_bresp			),
	.axi_wd_bvalid					(ddr4_axi_bvalid		),
	.axi_wd_bready					(ddr4_axi_bready		),

	.axi_rready						(ddr4_axi_arready		),
	.axi_rid						(ddr4_axi_arid			),
	.axi_raddr						(ddr4_axi_araddr		),
	.axi_rlen						(ddr4_axi_arlen			),
	.axi_rsize						(ddr4_axi_arsize		),
	.axi_rburst						(ddr4_axi_arburst		),
	.axi_rlock						(ddr4_axi_arlock		),
	.axi_rcache						(ddr4_axi_arcache		),
	.axi_rprot						(ddr4_axi_arprot		),
	.axi_rvalid						(ddr4_axi_arvalid		),

	.axi_rd_bid						(ddr4_axi_rid			),
	.axi_rd_rresp					(ddr4_axi_rresp			),
	.axi_rd_rvalid					(ddr4_axi_rvalid		),
	.axi_rd_data					(ddr4_axi_rdata			),
	.axi_rd_last					(ddr4_axi_rlast			),
	.axi_rd_rready					(ddr4_axi_rready		) 
);


endmodule


