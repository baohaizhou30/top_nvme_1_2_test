//////////////////////////////////////////////////////////////////////////////////
// Company:     HLT
// Author:      zkj
// Description: This module converts lane data to interleaved sample data
// Configuration:
//   version: 1
//   input_octets_per_lane: 4
//   output_sample_octets: 0
//   output_data_octets: 24
//   sample_pad_lsbs: 0
// Supported modes:
//   L   M   F   S  N'  CF
//   2   4   6   2  12   0
//////////////////////////////////////////////////////////////////////////////////


module orx_conver_top (
	input                		rx_clk			, //368.64 M
	input                		conver_clk		, //245.76 M
	input                		tx_clk			, //491.52 M
	input                		resetn			,

    input    [  63:0]      		lane_data		,
	input                  		in_valid		,

//observe the signal
	input [3:0]      rx_start_of_frame			,
	input [3:0]      rx_end_of_frame			,
	input [3:0]      rx_start_of_multiframe		,
	input [3:0]      rx_end_of_multiframe		,
	input [7:0]      rx_frame_error     		,

	input  			    		recv_en			,
	input 					    srx_cfg_vld		,
	input [7:0] 			    srx_cfg_user	,

//srx in data
	output   [31:0]    			axis_srx_tdata	,
	output  		    		axis_srx_tvalid	,
	input  		    			axis_srx_tready	, //to be determined how to use
	output  [7:0]		    	axis_srx_tuser	,

//srx ctrl data
	input   [7:0]    			srx_ctrl_tdata	,
	input       				srx_ctrl_tvalid	,
	output  reg     			srx_ctrl_tready	

);

wire [191:0]    out_data			;
wire            out_valid    		;

reg [191:0] 	tx_data_tmp  		;

reg 			rd_pro_flag			;

wire 			conver_fifo_ren		;
wire [191:0] 	conver_fifo_rdata	;
wire 			conver_fifo_empty	;
wire 			conver_fifo_full	;

reg 			orx_wen				;
reg [127:0]		orx_wdata			;

reg 			orx_fifo_wen		;
reg [127:0]		orx_fifo_wdata		;
wire 			orx_fifo_full		;
wire 			orx_fifo_ren		;
wire [63:0]		orx_fifo_rdata		;
wire 			orx_fifo_empty		;

orx orx_u
(
	.clk				(rx_clk		),
	.resetn				(resetn		),
	.lane_data			(lane_data	),
	.in_valid			(in_valid	),
	.out_data			(out_data	), //sample*(qi-qi)
	.out_valid			(out_valid	)
);

//distribute antenna data
assign conver_fifo_ren = !(conver_fifo_empty | rd_pro_flag);

always @(posedge conver_clk) begin
	rd_pro_flag <= conver_fifo_ren;
end

always @(posedge conver_clk) begin
	if(conver_fifo_ren)
		tx_data_tmp <= conver_fifo_rdata;
	else
		tx_data_tmp <= tx_data_tmp >> 96; 
end

//clock domain conversion
always @(posedge conver_clk) begin
	//orx_fifo_wen <= (rd_pro_flag | conver_fifo_ren) & recv_en;
	orx_wen <= rd_pro_flag | conver_fifo_ren;
	orx_fifo_wen <= orx_wen;

	//128->2*64: swap
	orx_wdata <= {
						tx_data_tmp[47:36]		, //sample n
						{4{tx_data_tmp[47]}}	,
						tx_data_tmp[35:24]		,
						{4{tx_data_tmp[35]}}	,

						tx_data_tmp[23:12]		,
						{4{tx_data_tmp[23]}}	,
						tx_data_tmp[11:0]		,
						{4{tx_data_tmp[11]}}    ,

						tx_data_tmp[95:84]		, //sample n+1
						{4{tx_data_tmp[95]}}	,
						tx_data_tmp[83:72]		,
						{4{tx_data_tmp[83]}}	,

						tx_data_tmp[71:60]		,
						{4{tx_data_tmp[71]}}	,
						tx_data_tmp[59:48]		,
						{4{tx_data_tmp[59]}}	
						};
	orx_fifo_wdata <= orx_wdata;
end

//antenna select
reg [7:0] info_reg	;
always @(posedge tx_clk) begin
	if(!resetn)
		srx_ctrl_tready <= 1'b0;
	else
		srx_ctrl_tready <= 1'b1;
end
always @(posedge tx_clk) begin
	if(srx_ctrl_tvalid)
		info_reg <= srx_ctrl_tdata; //[2:0]:antenna num
end

assign orx_fifo_ren = !orx_fifo_empty;

assign axis_srx_tdata 	= info_reg[0] ? orx_fifo_rdata[63:32] : orx_fifo_rdata[31:0];
assign axis_srx_tvalid 	= orx_fifo_ren & recv_en;
assign axis_srx_tuser 	= srx_cfg_vld ? srx_cfg_user : {5'b0,info_reg[2:0]};


dis_fifo_16x192b conver_cross_fifo
(
	.rst			(!resetn				),
	
	.wr_clk			(rx_clk					),
	.wr_en			(out_valid				),
	.din			(out_data				),
	.full			(conver_fifo_full		),

	.rd_clk			(conver_clk				),
	.rd_en			(conver_fifo_ren		),
	.dout			(conver_fifo_rdata		),
	.empty			(conver_fifo_empty		)
);


dis_fifo_128x128b_64b orx_cross_fifo
(
	.rst			(!resetn				),
	
	.wr_clk			(conver_clk				),
	.wr_en			(orx_fifo_wen			),
	.din			(orx_fifo_wdata			),
	.full			(orx_fifo_full			),

	.rd_clk			(tx_clk					),
	.rd_en			(orx_fifo_ren			),
	.dout			(orx_fifo_rdata			),
	.empty			(orx_fifo_empty			)
);

ila_trx ila_rx
(
    .clk    (tx_clk),
    .probe0    (orx_fifo_rdata),
    .probe1    ({orx_fifo_ren,orx_fifo_empty})
);

endmodule

