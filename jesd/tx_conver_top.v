//////////////////////////////////////////////////////////////////////////////////
// Company:     HLT
// Author:      zkj
// Configuration:
//   version: 1
//   input_octets_per_lane: 4
//   output_sample_octets: 0
//   output_data_octets: 
//   sample_pad_lsbs: 0
// Supported modes:
//   L   M   F   S  N'  CF
//   4   8   3   1  12   0
//////////////////////////////////////////////////////////////////////////////////


module tx_conver_top (
	input                rx_clk					, //491.52 M
	input                tx_clk					, //368.64 M
	input                resetn					,

	input                tx_tready		        ,
	input [3:0]          tx_start_frame		    ,
	input [3:0]          tx_start_multiframe	,

//from DPD
	input   [127:0]      s_axis_tdata			, //[23:12]:Q,[11:0]:I
	input                s_axis_tvalid			,
	input  [31:0]        s_axis_tuser			,
	input                s_axis_tlast			,
	output               s_axis_tready			,

	output  [127:0]    	tx_data					,

	input [3:0]			test_valid				,
	input [7:0] 		chan_num				,
	output reg [127:0] 	pwr_tx_data				

);

reg   [95:0]    antx_data			;
reg             in_valid			;
wire  [383:0]   out_data			;
wire            out_valid   		;

wire 			tx_cross_fifo_ren	;
wire [383:0] 	tx_cross_fifo_rdata	;
wire 			tx_cross_fifo_empty	;
wire 			tx_cross_fifo_full	;

reg [383:0] 	tx_data_tmp  [3:0]	;
reg 			rd_pro_flag			;
reg [2:0] 		rd_pro_step			;

wire 		    tx_vld   			;

//debug signal
wire  				m_axis_data_tvalid	;
wire  [31:0]		m_axis_data_tdata	;
reg  [31:0]			dds_tdata			;
reg  				dds_vld				;

wire  				d_data_tvalid		;
wire  [31:0]		d_data_tdata		;

//wire [3:0]		test_valid			;
//wire [7:0] 		chan_num			;
reg	[3:0]			test_valid_r		;

reg 				frame_aglin_flag	;

reg [95:0] 			sin_cos_data		;

reg [95:0]			iq_normal_data		;
reg 				iq_normal_vld		;

assign  s_axis_tready = 1'b1;

//intercept high 12bit
always @(posedge rx_clk) begin
	iq_normal_vld <= s_axis_tvalid;
	iq_normal_data <= {	s_axis_tdata[127:116],s_axis_tdata[111:100],
						s_axis_tdata[95:84],s_axis_tdata[79:68],
						s_axis_tdata[63:52],s_axis_tdata[47:36],
						s_axis_tdata[31:20],s_axis_tdata[15:4]};
end

always @(posedge rx_clk) begin
	if(test_valid_r[0]) begin
		in_valid  <= dds_vld;
		antx_data  <= sin_cos_data;
	end
	else begin
		in_valid  <= iq_normal_vld;
		antx_data  <= iq_normal_data;
	end
		
end


tx_antx_conver tx_antx_conver_u
(
	.clk			(rx_clk 	),
	.resetn			(resetn		),
	.antx_data		(antx_data	),
	.in_valid		(in_valid	),
	.out_data		(out_data	),
	.out_valid  	(out_valid	)
);

//distribute antenna data
//assign tx_cross_fifo_ren = (!tx_cross_fifo_empty & !rd_pro_flag & frame_aglin_flag) | (tx_start_frame[0] & !tx_cross_fifo_empty & !frame_aglin_flag & tx_start_multiframe[0]);
assign tx_cross_fifo_ren = (!tx_cross_fifo_empty & !rd_pro_flag & frame_aglin_flag) | (!tx_cross_fifo_empty & !frame_aglin_flag & tx_start_multiframe[0]);

always @(posedge tx_clk) begin
	if(!resetn)
		frame_aglin_flag <= 1'b0;
	else if(tx_cross_fifo_empty)
		frame_aglin_flag <= 1'b0;
	else if(!tx_cross_fifo_empty && tx_start_multiframe[0])
		frame_aglin_flag <= 1'b1;
end
always @(posedge tx_clk) begin
	if(!resetn)
		rd_pro_flag <= 1'b0;
	else if(tx_cross_fifo_ren)
		rd_pro_flag <= 1'b1;
	else if(rd_pro_step[1])
		rd_pro_flag <= 1'b0;
end
always @(posedge tx_clk) begin
	if(tx_cross_fifo_ren)
		rd_pro_step <= 3'b001;
	else
		rd_pro_step <= rd_pro_step << 1'b1;
end

always @(posedge tx_clk) begin
	if(tx_cross_fifo_ren) begin
		tx_data_tmp[0] <= tx_cross_fifo_rdata[95:0];
		tx_data_tmp[1] <= tx_cross_fifo_rdata[191:96];
		tx_data_tmp[2] <= tx_cross_fifo_rdata[287:192];
		tx_data_tmp[3] <= tx_cross_fifo_rdata[383:288];
	end
	else begin
		tx_data_tmp[0] <= tx_data_tmp[0] >> 32; 
		tx_data_tmp[1] <= tx_data_tmp[1] >> 32; 
		tx_data_tmp[2] <= tx_data_tmp[2] >> 32; 
		tx_data_tmp[3] <= tx_data_tmp[3] >> 32; 
	end
end

assign tx_data = tx_vld ? {tx_data_tmp[3][31:0],tx_data_tmp[2][31:0],tx_data_tmp[1][31:0],tx_data_tmp[0][31:0]} : 128'd0;
assign tx_vld = |rd_pro_step;


dis_fifo_16x384b tx_cross_fifo
(
	.rst			(!resetn				),
	
	.wr_clk			(rx_clk				    ),
	.wr_en			(out_valid				),
	.din			(out_data				),
	.full			(tx_cross_fifo_full		),

	.rd_clk			(tx_clk					),
	.rd_en			(tx_cross_fifo_ren		),
	.dout			(tx_cross_fifo_rdata	),
	.empty			(tx_cross_fifo_empty	)
);

/************************debug section****************/
reg [7:0] 		chan_num_sel	;

reg [11:0] 		ch0_i			;
reg [11:0] 		ch0_q			;

reg [11:0] 		bd_sig0_i		;
reg [11:0] 		bd_sig0_q		;

reg [13:0]		rom_raddr		;
wire [31:0]		rom_rdout		;
reg [63:0]		rom_dout_tmp	;

reg signed [10:0]		dual_dds_i		;
reg signed [10:0]		dual_dds_q		;

reg [9:0]		dual_dds_i_r	;
reg [9:0]		dual_dds_q_r	;

always @(posedge rx_clk) begin
	test_valid_r <= test_valid;
	chan_num_sel <= chan_num;

	dds_tdata <= m_axis_data_tdata;
	dds_vld <= m_axis_data_tvalid;
	
end

always @(posedge rx_clk) begin
	ch0_i  <= test_valid_r[1] ? {dual_dds_i_r[9],dual_dds_i_r[9],dual_dds_i_r[9:0]} : bd_sig0_i;
	ch0_q  <= test_valid_r[1] ? {dual_dds_q_r[9],dual_dds_q_r[9],dual_dds_q_r[9:0]} : bd_sig0_q;
end
always @(posedge rx_clk) begin
	sin_cos_data  <= {ch0_q,ch0_i,ch0_q,ch0_i,ch0_q,ch0_i,ch0_q,ch0_i};
end

dds_sincos dds_sincos_u
(
	.aclk					(rx_clk				),
	.aresetn				(resetn				),

	.m_axis_data_tvalid		(m_axis_data_tvalid	),
	.m_axis_data_tdata		(m_axis_data_tdata	)
);
dds_sincos_d dds_sincos_d_u
(
	.aclk					(rx_clk				),
	.aresetn				(resetn				),

	.m_axis_data_tvalid		(d_data_tvalid		),
	.m_axis_data_tdata		(d_data_tdata		)
);
wire signed [9:0] data_i		;
wire signed [9:0] data_q		;
wire signed [9:0] d_data_i		;
wire signed [9:0] d_data_q		;

assign d_data_i = chan_num_sel[0] ? d_data_tdata[25:16]	: 10'b0	;
assign d_data_q = chan_num_sel[0] ? d_data_tdata[9:0]	: 10'b0	;
assign data_i = dds_tdata[25:16]		;
assign data_q = dds_tdata[9:0]			;
always @(posedge rx_clk) begin
	dual_dds_i <= d_data_i + data_i;
	dual_dds_q <= d_data_q + data_q;
end
always @(posedge rx_clk) begin
	dual_dds_i_r <= chan_num_sel[0] ? dual_dds_i[10:1] : dual_dds_i[9:0];
	dual_dds_q_r <= chan_num_sel[0] ? dual_dds_q[10:1] : dual_dds_q[9:0];
end

/*
ila_trx ila_tx_rd
(
    .clk    	(tx_clk		),
    .probe0    ({tx_cross_fifo_rdata[95:0]}),
    .probe1    ({tx_cross_fifo_ren,rd_pro_flag,tx_cross_fifo_empty,tx_tready,tx_start_frame,tx_start_multiframe})
);
*/
/******wideband signal**********/
always @(posedge rx_clk) begin
	if(!resetn)
		rom_raddr <= 'd0;
	else 
		rom_raddr <= rom_raddr + 1'b1;
end
always @(posedge rx_clk) begin
//	rom_dout_tmp <= {32'b0,rom_rdout};
	rom_dout_tmp <= {32'b0,32'b0};
end

always @(posedge rx_clk) begin
	bd_sig0_i <= chan_num_sel[1] ? rom_dout_tmp[63:52] : rom_dout_tmp[31:20];
	bd_sig0_q <= chan_num_sel[1] ? rom_dout_tmp[47:36] : rom_dout_tmp[15:4];
end

/************************pwr sts******************************/
always @(posedge rx_clk) begin
	pwr_tx_data <= s_axis_tdata;
end




endmodule

