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
	input [15:0] 		        srx_cfg_vld		,
	input [7:0] 			    srx_cfg_user	,

//srx in data
	output   [63:0]    			axis_srx_tdata	,
	output  		    		axis_srx_tvalid	,
	input  		    			axis_srx_tready	, //to be determined how to use
	output reg [7:0]		    axis_srx_tuser	,

//srx ctrl data
	input   [7:0]    			srx_ctrl_tdata	,
	input       				srx_ctrl_tvalid	,
	output  reg	     			srx_ctrl_tready	,

	output  reg [2:0]  			fb_ctrl	 		,

	input		  				orx_0_flag		,
	input [7:0] 		  		tx_orx_map		,
	input		  				fre_modfy_flag	,
	output  reg		  			orx_1_ctrl		,
	output  reg		  			orx_1_enable	,
	output  reg		  			orx_3_enable	,
	output  reg		  			orx_1_select	,
	output  reg		  			orx_3_select	,
	
	input						rst_sync		,
	output	reg 				pwr_sts_flag	,
	output	reg 	[7:0]		pwr_sts_infor	,
	output	reg 	[31:0]		pwr_orx_data	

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

/**************************re_align****************************/
reg 	valid_align		;
always @(posedge rx_clk) begin
	if(!resetn)
		valid_align <= 1'b0;
	else if(!rst_sync)
		valid_align <= 1'b0;
	else if(in_valid && rx_start_of_multiframe[0])
		valid_align <= 1'b1;
end


orx orx_u
(
	.clk				(rx_clk		),
	.resetn				(resetn & rst_sync	),
	.lane_data			(lane_data	),
	.in_valid			(valid_align),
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
	orx_wen <= rd_pro_flag | conver_fifo_ren;
	orx_fifo_wen <= orx_wen;

	//128->2*64: swap
	orx_wdata <= {
						tx_data_tmp[47:36]		, //sample n
						4'b0,
						tx_data_tmp[35:24]		,
						4'b0,

						tx_data_tmp[23:12]		,
						4'b0,
						tx_data_tmp[11:0]		,
						4'b0,

						tx_data_tmp[95:84]		, //sample n+1
						4'b0,
						tx_data_tmp[83:72]		,
						4'b0,

						tx_data_tmp[71:60]		,
						4'b0,
						tx_data_tmp[59:48]		,
						4'b0
						};
	orx_fifo_wdata <= orx_wdata;
end

/****************antenna select************/
//localparam		XRX_DLY_NUM	=	1000	;
localparam		XRX_DLY_NUM	=	250	;


reg [9:0]		ant_sw_cnt				;
wire 			fb_sel					;
wire 			fre_flag				;
reg 			fre_flag_r				;
reg 			fre_period_flag		= 0	;

reg [2:0]		fb_ctrl_tmp				;
reg [2:0]		fb_ctrl_tmp_r			;

xpm_cdc_single #(
	.DEST_SYNC_FF	(4	),
	.INIT_SYNC_FF	(0	), 
	.SIM_ASSERT_CHK	(0	),
	.SRC_INPUT_REG	(0	)
)
normol_reflect_flag (
	.dest_out	(fb_sel			),
	.dest_clk	(tx_clk			),
	.src_clk	(0),
	.src_in		(orx_0_flag		)
);

xpm_cdc_single #(
	.DEST_SYNC_FF	(4	),
	.INIT_SYNC_FF	(0	), 
	.SIM_ASSERT_CHK	(0	),
	.SRC_INPUT_REG	(0	)
)
normol_fre_flag (
	.dest_out	(fre_flag		),
	.dest_clk	(tx_clk			),
	.src_clk	(0),
	.src_in		(fre_modfy_flag	)
);

always @(posedge tx_clk) begin
	if(srx_ctrl_tvalid)
		ant_sw_cnt <= ant_sw_cnt + 1'b1;
	else
		ant_sw_cnt <= 'd0;
end
always @(posedge tx_clk) begin
	if(ant_sw_cnt == XRX_DLY_NUM) //about 2us
		srx_ctrl_tready <= 1'b1;
	else
		srx_ctrl_tready <= 1'b0;
end

assign orx_fifo_ren = !orx_fifo_empty;
assign axis_srx_tvalid 	= orx_fifo_ren & fb_sel & axis_srx_tready;

always @(posedge tx_clk) begin
	//if(srx_ctrl_tvalid && srx_ctrl_tready)
		//axis_srx_tuser <= {5'b0,srx_ctrl_tdata[2:0]}; //[2:0]:antenna num
	axis_srx_tuser <= 8'b0;
end
//assign axis_srx_tdata 	= fb_sel ? orx_fifo_rdata[63:0] : 64'b0 ;
assign axis_srx_tdata 	= orx_fifo_rdata[63:0] ;


/***** Meet the changes of 9026 frequency point modification ****/
always @(posedge tx_clk) begin
	fre_flag_r <= fre_flag;
end

always @(posedge tx_clk) begin
	fb_ctrl_tmp_r <= fb_ctrl_tmp;
end

always @(posedge tx_clk) begin
	if(fb_ctrl_tmp_r[1:0] != fb_ctrl_tmp[1:0]) begin
		if(fre_flag_r) //Executed when the channel is switched
			fre_period_flag <= 1'b1;
		else
			fre_period_flag <= 1'b0;
	end
	else
		fre_period_flag <= fre_period_flag;
end

/******************************orx selecet**************************/
//PA selecet
wire 		vswr_flag			;
reg 		srx_ctrl_tvalid_r	;
reg 		srx_ctrl_tvalid_2r	;

always @(posedge tx_clk) begin
	srx_ctrl_tvalid_r <= srx_ctrl_tvalid;
	srx_ctrl_tvalid_2r <= srx_ctrl_tvalid_r;
end

assign vswr_flag = (srx_ctrl_tdata[7:4] == 4'd2) ? 1'b0 : 1'b1;
always @(posedge tx_clk) begin
	if(srx_ctrl_tvalid_r && !srx_ctrl_tvalid_2r)
		fb_ctrl_tmp <= {vswr_flag,srx_ctrl_tdata[1:0]};
end

always @(posedge tx_clk) begin
	if(fre_period_flag) begin
		orx_1_ctrl 	 	<= tx_orx_map[1];
        fb_ctrl 		<= {tx_orx_map[4],tx_orx_map[1:0]};
		
		orx_1_enable <= !tx_orx_map[1];
		orx_1_select <= tx_orx_map[0];
		orx_3_enable <= tx_orx_map[1];
		orx_3_select <= tx_orx_map[0];
	end
	else begin
		fb_ctrl 		<= fb_ctrl_tmp_r;
		
		orx_1_ctrl 		<= fb_ctrl_tmp_r[1];

		orx_1_enable 	<= !fb_ctrl_tmp_r[1];
		orx_3_enable 	<= fb_ctrl_tmp_r[1];

		orx_1_select 	<= fb_ctrl_tmp_r[0];
		orx_3_select 	<= fb_ctrl_tmp_r[0];
	end
end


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

/****************power sts***********************/
always @(posedge tx_clk) begin
	if(srx_ctrl_tvalid && srx_ctrl_tready)
		pwr_sts_infor <= srx_ctrl_tdata[7:0];
end
always @(posedge tx_clk) begin
	pwr_sts_flag <= srx_ctrl_tvalid & srx_ctrl_tready;

	pwr_orx_data <= axis_srx_tdata;
end


/*********************debug section**********************/

ila_trx ila_rx_jesd
(
    .clk    (tx_clk),
    .probe0    (axis_srx_tdata),
    .probe1    ({axis_srx_tvalid,
				orx_fifo_empty,
				axis_srx_tready,
				fb_sel
				})
);



endmodule

