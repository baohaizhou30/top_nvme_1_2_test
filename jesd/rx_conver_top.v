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
//   2   8   6   1  12   0
//////////////////////////////////////////////////////////////////////////////////


module rx_conver_top (
	input                		rx_clk			, //368.64 M
	input                		tx_clk			, //245.76 M
	input                		resetn			,

	input [3:0]      rx_start_of_frame			,
	input [3:0]      rx_end_of_frame			,
	input [3:0]      rx_start_of_multiframe		,
	input [3:0]      rx_end_of_multiframe		,
	input [7:0]      rx_frame_error     		,

    input    [63:0]      		lane_data		,
	input                  		in_valid		,

	output  reg [127:0] tx_data					,
	output  reg		    tx_valid				,

	input 	[7:0]      	rx_tx_enable    		,
	input          		rx_power_trigger		,
	input 	[15:0]      rx_meter_point			,

	output 	   			rx_sum_square_vld		,
	output [63:0]   	rx_sum_square			,
	
	input				rst_sync				,
	output reg [16:0]	jesd_rx_err

);

wire [ 191:0]   out_data			;
wire            out_valid    		;

reg [191:0] 	tx_data_tmp  		;

reg 			rd_pro_flag			;

wire 			rx_cross_fifo_ren	;
wire [191:0] 	rx_cross_fifo_rdata	;
wire 			rx_cross_fifo_empty	;
wire 			rx_cross_fifo_full	;

/****************re_align******************/
reg 	valid_align		;
always @(posedge rx_clk) begin
	if(!resetn)
		valid_align <= 1'b0;
	else if(!rst_sync)
		valid_align <= 1'b0;
	else if(in_valid && rx_start_of_multiframe[0])
		valid_align <= 1'b1;
end


sample_assembly sample_assembly_u
(
	.clk				(rx_clk			),
	.resetn				(resetn	& rst_sync	),
	.lane_data			(lane_data		),
	.in_valid			(valid_align	),
	.out_data			(out_data		), //sample*(qi-qi-qi-qi)
	.out_valid			(out_valid		)
);

//distribute antenna data
assign rx_cross_fifo_ren = !(rx_cross_fifo_empty | rd_pro_flag);

always @(posedge tx_clk) begin
	rd_pro_flag <= rx_cross_fifo_ren;
end

always @(posedge tx_clk) begin
	if(rx_cross_fifo_ren)
		tx_data_tmp <= rx_cross_fifo_rdata;
	else
		tx_data_tmp <= tx_data_tmp >> 96; 
end

always @(posedge tx_clk) begin
	tx_valid <= rx_cross_fifo_ren | rd_pro_flag;

	tx_data <= {
				
				tx_data_tmp[95:84]		,
//				{4{tx_data_tmp[95]}}	,
				4'b0,
				tx_data_tmp[83:72]		,
//				{4{tx_data_tmp[83]}}	,
				4'b0,

				tx_data_tmp[71:60]		,
//				{4{tx_data_tmp[71]}}	,
				4'b0,
				tx_data_tmp[59:48]		,
//				{4{tx_data_tmp[59]}}	,
				4'b0,

				tx_data_tmp[47:36]		,
//				{4{tx_data_tmp[47]}}	,
				4'b0,
				tx_data_tmp[35:24]		,
//				{4{tx_data_tmp[35]}}	,
				4'b0,

				tx_data_tmp[23:12]		,
//				{4{tx_data_tmp[23]}}	,
				4'b0,
				tx_data_tmp[11:0]		,
//				{4{tx_data_tmp[11]}}
				4'b0
				};
end


dis_fifo_16x192b rx_cross_fifo
(
	.rst			(!resetn				),
	
	.wr_clk			(rx_clk					),
	.wr_en			(out_valid				),
	.din			(out_data				),
	.full			(rx_cross_fifo_full		),

	.rd_clk			(tx_clk					),
	.rd_en			(rx_cross_fifo_ren		),
	.dout			(rx_cross_fifo_rdata	),
	.empty			(rx_cross_fifo_empty	)
);

/************************Power measurement ****************/

reg  [3:0] 	rx_sel_enable		;
wire [3:0] 	rx_sel_en			;
reg [31:0]  power_meter_data	;
always @(posedge tx_clk) begin
	rx_sel_enable <= rx_tx_enable[7:4];
end
always @(posedge tx_clk) begin
	power_meter_data <= rx_sel_en[0] ? tx_data[31:0] :
					    rx_sel_en[1] ? tx_data[63:32] :
					    rx_sel_en[2] ? tx_data[95:64] : tx_data[127:96];
end

xpm_cdc_array_single #(
	.DEST_SYNC_FF	(4	),
	.INIT_SYNC_FF	(0	),
	.SIM_ASSERT_CHK	(0	),
	.SRC_INPUT_REG	(0	),
	.WIDTH			(4	) 
)
power_meter_sel (
	.dest_out	(rx_sel_en		),

	.dest_clk	(tx_clk			),
	.src_clk	(0				),
	.src_in		(rx_sel_enable	)
);

sum_of_abs sum_of_abs_u
(
	.clk			(tx_clk				),

	.trigger_flag	(rx_power_trigger	),
	.trigger_num	(rx_meter_point		),

	.data_in		(power_meter_data	),

	.abs_sqr_vld	(rx_sum_square_vld	),
	.abs_sqr_sum	(rx_sum_square		)
);

/************************ debug *********************/
reg [5:0] 	in_valid_cnt		;
reg [3:0] 	end_multif_flag		;
reg 	 	unalign_flag		;

reg [15:0]	error_cnt			;

always @(posedge rx_clk) begin
	if(!resetn)
		in_valid_cnt <= 5'd0;
	else if(!rst_sync)
		in_valid_cnt <= 5'd0;
	else if(valid_align && (in_valid_cnt == 6'd47))
		in_valid_cnt <= 5'd0;
	else if(valid_align)
		in_valid_cnt <= in_valid_cnt + 1'b1;
end

always @(posedge rx_clk) begin
	end_multif_flag <= rx_end_of_multiframe;
end
always @(posedge rx_clk) begin
	if(!resetn)
		unalign_flag <= 1'b0;
	else if(!rst_sync)
		unalign_flag <= 1'b0;
	else if(valid_align && (in_valid_cnt == 6'd47) && !end_multif_flag[3])
		unalign_flag <= 1'b1;
end

always @(posedge rx_clk) begin
	if(!resetn)
		error_cnt <= 16'd0;
	else if(!rst_sync)
		error_cnt <= 16'd0;
	else if(|rx_frame_error)
		error_cnt <= error_cnt + 1'b1;
end
always @(posedge rx_clk) begin
	jesd_rx_err <= {unalign_flag,error_cnt};
end

/*
ila_trx ila_rx_jesd
(
    .clk    (rx_clk),
    .probe0    (lane_data),
    .probe1    ({in_valid,
				valid_align,
                rx_start_of_frame,
                rx_end_of_frame,
                rx_start_of_multiframe,
                rx_end_of_multiframe,
                rx_frame_error,
				in_valid_cnt,
				unalign_flag,
				rst_sync,
				resetn
				})
);
*/
/*********** debug section ***************/

ila_trx ila_rx
(
    .clk    (tx_clk),
    .probe0    (tx_data_tmp[95:0]),
    .probe1    ({rx_cross_fifo_ren,rx_cross_fifo_empty,rd_pro_flag})
);

endmodule

/********************rx power meters *********************/
/*********************************************************/
/********************rx power meters *********************/
module sum_of_abs (

	input               clk				,

	input          		trigger_flag	,
	input [15:0]       	trigger_num		,

	input [31:0]       	data_in			,

	output reg 	   		abs_sqr_vld		,			
	output reg [63:0]   abs_sqr_sum		
);

reg 		trigger_flag_r		;
reg 		trigger_flag_2r		;
reg 		trigger_vld		= 0	;
reg [15:0]	trigger_cnt			;

reg [15:0]	in_i			;
reg [15:0]	in_q			;
reg [14:0]	abs_i			;
reg [14:0]	abs_q			;

reg [29:0]	sqr_i			;
reg [29:0]	sqr_q			;

reg [30:0]	abs_sum			;
reg 		abs_sqr_flag	;

always @(posedge clk) begin
	trigger_flag_r <= trigger_flag;
	trigger_flag_2r <= trigger_flag_r;
end
always @(posedge clk) begin
	in_i <= data_in[15:0];
	in_q <= data_in[31:16];
	
	abs_i <= abs16(in_i);
	abs_q <= abs16(in_q);
end

always @(posedge clk) begin
	sqr_i <= abs_i * abs_i;
	sqr_q <= abs_q * abs_q;
	
	abs_sum <= sqr_i + sqr_q;
end

always @(posedge clk) begin
	if(!trigger_flag_2r && trigger_flag_r)
		abs_sqr_sum <= 'd0;
	else if(trigger_vld)
		abs_sqr_sum <= abs_sqr_sum + abs_sum;
end

always @(posedge clk) begin
	if(!trigger_flag_2r && trigger_flag_r)
		trigger_vld <= 1'b1;
	else if(trigger_vld && (trigger_cnt == trigger_num))
		trigger_vld <= 1'b0;
end
always @(posedge clk) begin
	if(!trigger_flag_2r && trigger_flag_r)
		trigger_cnt <= 'd1;
	else if(trigger_vld)
		trigger_cnt <= trigger_cnt + 1'b1;
end

always @(posedge clk) begin
	if(trigger_vld && (trigger_cnt == trigger_num))
		abs_sqr_flag <= 1'b1;
	else
		abs_sqr_flag <= 1'b0;
end
always @(posedge clk) begin
	abs_sqr_vld <= abs_sqr_flag;
end

function [14:0]  abs16;
input [15:0] data;
     if(data[15])
		abs16 = 1 + (~data[14:0]);
     else
		abs16 = data[14:0];
endfunction


endmodule

