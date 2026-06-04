/*********************
<1>fifo
w_information_fifo
		71-32	 	 31:0
	 	wlen(BWord)	 waddr
r_information_fifo
		63-60	 59-32	 	 31:0
	 	 wid	wlen(BWord)	 waddr
	 
data_fifo is 128b->16B,axi_wlen max is 256 ,so wlen is 16*256 ->12bit

note:
<2>back_data
(1)according to axi_rd_bid to specify user fifo
(2)strb should return to read the user ,read the user do it yourself (when len[35:32] != 4'd0)

<3>AXI 4K boundary 
**********************/

module tg_ddr4_app #
(	
	parameter CTL_SIG_CMD       = 1,//control command for read or write
									//00:fixed
									//01:incr
									//10:wrap
									//11:reserved
	parameter CTL_SIG_WIDTH       = 3,//Control signal width
										//011->8
										//100->16
										//101->32
										//
	parameter C_AXI_ID_WIDTH       = 4, // The AXI id width used for read and write
                                       // This is an integer between 1-16
    parameter C_AXI_ADDR_WIDTH     = 31, // This is AXI address width for all 
                                        // SI and MI slots
    parameter C_AXI_DATA_WIDTH     = 64 // Width of the AXI write and read data

)
(
	input                				aclk				, 
	input                				arst_n				, 	

	input								init_phy_complete	, //~init_calib_complete

//w				
	input								uclk				,

	output reg							wr_len_ren			,
	//input [63:0]						wr_len_rdata		,
	input [71:0]						wr_len_rdata		,
	input								wr_len_empty		,

	output 								wr_data_ren			,
	input [63:0]						wr_data_rdata		,
	input								wr_data_empty		,
	
	output [C_AXI_ADDR_WIDTH-1:0]  ddr4_waddr           ,
    output                         ddr4_waddr_en        ,
//axi	
	output 	reg							axi_infor_ren		,
	input [63:0] 						axi_infor_rdata		,
	input 								axi_infor_empty		,

	input								rd_rdata_ren		,
	output [63:0]						rd_rdata_rdata		,
	output								rd_rdata_empty		,

	//rx ctrl				
	//input 							rd_infor_ren		,
	//output [63:0]						rd_infor_rdata		,
	//output							rd_infor_empty		,
   
// AXI write address channel signals
	input                               axi_wready			,// Indicates slave is ready to accept a 
	output reg  [C_AXI_ID_WIDTH-1:0]    axi_wid				,// Write ID
	output reg [C_AXI_ADDR_WIDTH-1:0]   axi_waddr			,// Write address
	output reg [7:0]                    axi_wlen			,// Write Burst Length
	output [2:0]                        axi_wsize			,// Write Burst size
	output [1:0]                        axi_wburst			,// Write Burst type
	output [1:0]                        axi_wlock			,// Write lock type
	output [3:0]                        axi_wcache			,// Write Cache type
	output [2:0]                        axi_wprot			,// Write Protection type
	output reg                          axi_wvalid			,// Write address valid
  
// AXI write data channel signals
	input                               axi_wd_wready		,// Write data ready
	output [C_AXI_ID_WIDTH-1:0]         axi_wd_wid			,// Write ID tag
	output [C_AXI_DATA_WIDTH-1:0]       axi_wd_data			,// Write data
	output [C_AXI_DATA_WIDTH/8-1:0]     axi_wd_strb			,// Write strobes
	output                              axi_wd_last			,// Last write transaction   
	output                              axi_wd_valid		,// Write valid
  
// AXI write response channel signals
	input  [C_AXI_ID_WIDTH-1:0]         axi_wd_bid			,// Response ID
	input  [1:0]                        axi_wd_bresp		,// Write response
	input                               axi_wd_bvalid		,// Write reponse valid
	output                           	axi_wd_bready		,// Response ready
  
// AXI read address channel signals
	input                               axi_rready			,// Read address ready
	output reg [C_AXI_ID_WIDTH-1:0]     axi_rid				,// Read ID
	output reg [C_AXI_ADDR_WIDTH-1:0]   axi_raddr			,// Read address
	output reg [7:0]                    axi_rlen			,// Read Burst Length
	output [2:0]                        axi_rsize			,// Read Burst size
	output [1:0]                        axi_rburst			,// Read Burst type
	output [1:0]                        axi_rlock			,// Read lock type
	output [3:0]                        axi_rcache			,// Read Cache type
	output [2:0]                        axi_rprot			,// Read Protection type
	output reg                          axi_rvalid			,// Read address valid
  
// AXI read data channel signals   
	input  [C_AXI_ID_WIDTH-1:0]         axi_rd_bid			,// Response ID
	input  [1:0]                        axi_rd_rresp		,// Read response
	input                               axi_rd_rvalid		,// Read reponse valid
	input  [C_AXI_DATA_WIDTH-1:0]       axi_rd_data			,// Read data
	input                               axi_rd_last			,// Read last
	output                              axi_rd_rready		,// Read Response ready
	
	output [10:0]                       ten_g_tx_ddr_fifo_data_count_o
);

localparam  					AXI_WIDLE       = 4'b0001	,
								AXI_WRADDR      = 4'b0010	,
								AXI_WDAT        = 4'b0100	,
								AXI_WRESP_WT    = 4'b1000	;
					
localparam  					WIDLE_BIT       = 0			,
								WADDR_BIT       = 1			,
								WDAT_BIT        = 2			,
								WRESP_BIT       = 3			;
	
	
localparam [2:0]            	AXI_RIDLE    	= 3'b001	,
								AXI_RDADDR   	= 3'b010	,
								AXI_RDAT     	= 3'b100	;
	
localparam [2:0]            	RIDLE_BIT    	= 0			,
								RADDR_BIT    	= 1			,
								RDAT_BIT     	= 2			;

reg [2:0] 						cur_rstate					;
reg [2:0] 						next_rstate					;
reg [2:0] 						last_rstate					;

reg [3:0] 						cur_wstate					;
reg [3:0] 						next_wstate					;
reg [3:0] 						last_wstate					;

reg								rd_rdata_wen				;
reg [64:0]						rd_rdata_wdata			;
wire     						rd_rdata_full   			;
wire     						rd_rdata_afull   			;

reg [30:0] 						axi_total_wlen              ;//uint:8 Byte			
wire 							wr_last						;
reg [6:0] 						wr_len_cntr					;

reg [30:0] 						axi_total_rlen				; //uint:8 Byte
reg [2:0]                       rd_block_cnt                ;

//reg 							axi_infor_ren	    ;
//wire [63:0] 					axi_infor_rdata     ;
//wire 							axi_infor_empty     ;

//reg 							rd_infor_wen		;
//reg [63:0]					rd_infor_wdata		;
//wire							rd_infor_full		;

/*******************************************************************/
/*********************** write section*******************************/
/*******************************************************************/

always @(posedge aclk) begin
	if(!arst_n) begin
		cur_wstate <= AXI_WIDLE;
		last_wstate <= AXI_WIDLE;
	end
	else begin
		cur_wstate <= next_wstate;
		last_wstate <= cur_wstate;
	end
end

always @(*) begin
	case(cur_wstate)
		AXI_WIDLE: begin
			if(!wr_len_empty && init_phy_complete)
				next_wstate = AXI_WRADDR;
			else
				next_wstate = AXI_WIDLE;
		end
		AXI_WRADDR: begin
			if(axi_wvalid && axi_wready)
				next_wstate = AXI_WDAT;
			else
				next_wstate = AXI_WRADDR;
		end
		AXI_WDAT: begin
			if(axi_wd_valid && axi_wd_wready && wr_last)
				next_wstate = AXI_WRESP_WT;
			else
				next_wstate = AXI_WDAT;
		end
		AXI_WRESP_WT:begin
			if(axi_wd_bvalid && (axi_total_wlen > 8'd128))
				next_wstate = AXI_WRADDR;
			else if(axi_wd_bvalid)
				next_wstate = AXI_WIDLE;
			else
				next_wstate = AXI_WRESP_WT;
		end
		default: next_wstate = AXI_WIDLE;
	endcase
end

//axi_wvalid & axi_wready has only one clock cycle
always @(posedge aclk) begin
	if(!arst_n)
		axi_wvalid <= 1'b0;
	else if(cur_wstate[WADDR_BIT] && next_wstate[WDAT_BIT]) // ||(axi_wready & !cur_wstate[WADDR_BIT])
		axi_wvalid <= 1'b0;
	else if(cur_wstate[WADDR_BIT] && last_wstate[WADDR_BIT])
		axi_wvalid <= 1'b1;
end

//fifo_ctrl
//note:if timeout FIFO does not read again

always @(posedge aclk) begin
	if(cur_wstate[WIDLE_BIT] & next_wstate[WADDR_BIT])
		wr_len_ren <= 1'b1;
	else
		wr_len_ren <= 1'b0;
end

//assign axi_wid = 4'b0;
always @(posedge aclk) begin
	if(!arst_n)
		axi_wid <= 4'd0;
	else if(wr_len_ren)
//		axi_wid <= wr_len_rdata[63:60];
        axi_wid <= 4'b0;
end

always @(posedge aclk) begin
	if(!arst_n)
		axi_waddr <= 'h0;
	else if(wr_len_ren)
		axi_waddr <= wr_len_rdata[30:0];
	else if(cur_wstate[WRESP_BIT] && next_wstate[WADDR_BIT])
		axi_waddr <= axi_waddr + 16'h400; //4K
end

assign ddr4_waddr = axi_waddr;
assign ddr4_waddr_en = (cur_wstate[WRESP_BIT] && next_wstate[WADDR_BIT]);

always @(posedge aclk) begin
	if(!arst_n)
		axi_total_wlen <= 37'h0;
	//else if(wr_len_ren & (wr_len_rdata[35:32] == 4'd0))
	else if(wr_len_ren)
		axi_total_wlen <= wr_len_rdata[63:33]; //32byte==256bit
	//else if(wr_len_ren)
	//	axi_total_wlen <= wr_len_rdata[47:36] + 1'b1;
	else if(cur_wstate[WRESP_BIT] && next_wstate[WADDR_BIT])
		axi_total_wlen <= axi_total_wlen - 8'd128; //128*32=4K
end

//only one clock cycle
always @(posedge aclk) begin
	if(axi_total_wlen < 8'd128)
		axi_wlen <= axi_total_wlen[7:0] - 1'b1;
	else
		axi_wlen <= 8'd127;
end

assign axi_wburst = CTL_SIG_CMD; //2'b01,INCR
assign axi_wsize = CTL_SIG_WIDTH;//3'b100,128b

// Not supported and hence assigned zeros
assign axi_wlock = 2'b0;
assign axi_wcache = 4'b0;
assign axi_wprot = 3'b0;

//write data cnt
always @(posedge aclk) begin
	if(cur_wstate[WIDLE_BIT])
		wr_len_cntr <= 7'd0;
	else if(cur_wstate[WDAT_BIT] & axi_wd_valid & axi_wd_wready)
		wr_len_cntr <= wr_len_cntr + 1'b1;
end


assign axi_wd_strb = {(C_AXI_DATA_WIDTH/8){1'b1}};

assign axi_wd_wid = axi_wid;
assign axi_wd_valid = cur_wstate[WDAT_BIT] & !wr_data_empty;
assign wr_last = (wr_len_cntr >= axi_wlen);
assign axi_wd_last = axi_wd_valid & axi_wd_wready & wr_last;

assign wr_data_ren = axi_wd_valid & axi_wd_wready;
assign axi_wd_data = wr_data_rdata[63:0];

//always @(posedge aclk) begin
//	if(!arst_n)
//		axi_wd_bready <= 1'b0;
//	else if(cur_wstate[WRESP_BIT] & (next_wstate[WADDR_BIT] | next_wstate[WIDLE_BIT]))
//		axi_wd_bready <= 1'b0;
//	else if(cur_wstate[WRESP_BIT])
//		axi_wd_bready <= 1'b1;
//end
assign axi_wd_bready = cur_wstate[WRESP_BIT];
/*******************************************************************/
/*********************** read section*******************************/
/*******************************************************************/
always @(posedge aclk) begin
	if(!arst_n) begin
		cur_rstate <= AXI_RIDLE;
		last_rstate <= AXI_RIDLE;
	end
	else begin
		cur_rstate <= next_rstate;
		last_rstate <= cur_rstate;
	end
end

always @(*) begin
	case(cur_rstate)
		AXI_RIDLE: begin
			if(!axi_infor_empty && init_phy_complete)
				next_rstate = AXI_RDADDR;
			else
				next_rstate = AXI_RIDLE;
		end
		AXI_RDADDR: begin
			if(axi_rvalid & axi_rready)
				next_rstate = AXI_RDAT;
			else
				next_rstate = AXI_RDADDR;
		end
		AXI_RDAT: begin
			if(axi_rd_rready && axi_rd_rvalid && axi_rd_last && (axi_total_rlen > 8'd128))
				next_rstate = AXI_RDADDR;
			else if(axi_rd_rready && axi_rd_rvalid && axi_rd_last)
				next_rstate = AXI_RIDLE;
			else
				next_rstate = AXI_RDAT;
		end
		default: next_rstate = AXI_RIDLE;
	endcase
end

always @(posedge aclk) begin
	if(cur_rstate[RIDLE_BIT] & next_rstate[RADDR_BIT])
		axi_infor_ren <= 1'b1;
	else
		axi_infor_ren <= 1'b0;
end

always @(posedge aclk) begin
    if(cur_rstate[RADDR_BIT] & next_rstate[RDAT_BIT])
        rd_block_cnt <= rd_block_cnt +1;
end
wire [2:0] rd_block_cnt1 = rd_block_cnt - 1;


//assign axi_rid = 4'd0;
always @(posedge aclk) begin
	if(!arst_n)
		axi_rid <= 'h0;
	else if(axi_infor_ren)
		axi_rid <= axi_infor_rdata[63:60];
end

always @(posedge aclk) begin
	if(!arst_n)
		axi_raddr <= 'h0;
	else if(axi_infor_ren)
		axi_raddr <= axi_infor_rdata[30:0];
	else if(cur_rstate[RDAT_BIT] & next_rstate[RADDR_BIT])
		axi_raddr <= axi_raddr + 16'h400; //4K
end

always @(posedge aclk) begin
	if(!arst_n)
		axi_total_rlen <= 26'h0;
	//else if(axi_infor_ren & (axi_infor_rdata[33:32] == 2'd0))
	else if(axi_infor_ren)
		axi_total_rlen <= axi_infor_rdata[63:33];
	//else if(axi_infor_ren)
	//	axi_total_rlen <= axi_infor_rdata[63:34] + 1'b1;
	else if(cur_rstate[RDAT_BIT] & next_rstate[RADDR_BIT])
		axi_total_rlen <= axi_total_rlen - 8'd128;
end

//only one clock cycle
always @(posedge aclk) begin
	if(axi_total_rlen < 8'd128)
		axi_rlen <= axi_total_rlen[7:0] - 1'b1;
	else
		axi_rlen <= 8'd127;
end

assign axi_rburst = CTL_SIG_CMD;
assign axi_rsize = CTL_SIG_WIDTH;
// Not supported and hence assigned zeros
assign axi_rlock = 2'b0;
assign axi_rcache = 4'b0;
assign axi_rprot = 3'b0; 

always @(posedge aclk) begin
	if(!arst_n)
		axi_rvalid <= 1'b0;
	else if(cur_rstate[RADDR_BIT] & next_rstate[RDAT_BIT])
		axi_rvalid <= 1'b0;
	else if(cur_rstate[RADDR_BIT] & last_rstate[RADDR_BIT])
		axi_rvalid <= 1'b1;
end

assign axi_rd_rready = cur_rstate[RDAT_BIT] & !rd_rdata_afull;

always @(posedge aclk) begin
	if(axi_rd_rvalid & axi_rd_rready)
		rd_rdata_wen <= 1'b1;
	else
		rd_rdata_wen <= 1'b0;
end

always @(posedge aclk) begin
	if(axi_rd_rvalid & axi_rd_rready)
		rd_rdata_wdata <= axi_rd_data;
//		rd_rdata_wdata <= rd_rdata_wdata+1;
    else if(cur_rstate[RADDR_BIT])
        rd_rdata_wdata <= 0;
end

/*
dist_ic_64w_16d_64r_f axi_infor_fifo
(
    .wr_clk         (uclk				),
    .rd_clk         (aclk				),
    .rst            (!arst_n			),
    .din            (axi_infor_wdata	), 
    .wr_en          (axi_infor_wen		),   
    .rd_en          (axi_infor_ren		),   
    .dout           (axi_infor_rdata	), 
    .full           (axi_infor_full		),
    .empty          (axi_infor_empty	)  
);
*/
wire [31 : 0] rd_rdata_wdata1 = rd_rdata_wdata+{rd_block_cnt1,7'b0};
wire [10 : 0] rd_rdata_count;
blk_ic_64w_2048d_64r_f rd_rdata_fifo
(     
	.wr_clk         (aclk				),
	.rd_clk         (uclk				),
	.rst            (!arst_n			),
	.din            (rd_rdata_wdata     ),
	.wr_en          (rd_rdata_wen		),  
	.rd_en          (rd_rdata_ren		),  
	.dout           (rd_rdata_rdata		),
	.full           (rd_rdata_full		),
	.empty          (rd_rdata_empty		),
	.almost_full    (rd_rdata_afull   	),
	.rd_data_count  (ten_g_tx_ddr_fifo_data_count_o)  // output wire [10 : 0] rd_data_count
);

/*
always @(posedge aclk) begin
	if(axi_infor_ren)
		rd_infor_wdata <= axi_infor_rdata;
end
always @(posedge aclk) begin
	rd_infor_wen <= axi_infor_ren;
end

fifo_ic_64w_16d_64r_first rd_infor_fifo
(
    .wr_clk         (aclk				),
    .rd_clk         (aclk				),
    .rst            (!arst_n			),
    .din            (rd_infor_wdata		), 
    .wr_en          (rd_infor_wen		),   
    .rd_en          (rd_infor_ren		),   
    .dout           (rd_infor_rdata		), 
    .full           (rd_infor_full		),
    .empty          (rd_infor_empty		)  
);
*/
/***********************************debug section********************/
/*
ila_trx ddr_mig_ila
(
    .clk    (aclk),
    .probe0    ({
				axi_waddr,
				axi_raddr,
				axi_total_rlen,
				axi_rd_data[31:0],
				rd_rdata_wdata1
				}),
    .probe1    ({
				axi_wready,
				axi_wvalid,
				axi_wd_valid,
				axi_wd_wready,
				axi_wd_last,
				axi_wd_bresp,
				axi_wlen,
				axi_wd_bvalid,
				axi_wd_bready,
				cur_wstate,
				cur_rstate,
				next_rstate,
				axi_rvalid,
				axi_rready,
//				axi_rlen,
				wr_last,
				axi_rd_rresp,
				axi_rd_last,
				axi_rd_rvalid,
				axi_rd_rready,
                wr_len_ren,
				wr_len_empty,
				wr_data_empty,
				axi_infor_empty,
				rd_rdata_wen,
				rd_rdata_full,
				rd_rdata_afull
				})
);
*/
endmodule