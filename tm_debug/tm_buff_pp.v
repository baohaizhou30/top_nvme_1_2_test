

module tm_buff_pp
(
	input 				clk    				, //245.76
	input 				radio_clk    		, //122.88
	input 				rst_n				,

	input [127:0]		m_axis_mm2s_tdata	,
	input [15:0]		m_axis_mm2s_tkeep	, //4096B align,all:16'hffff
	input 				m_axis_mm2s_tlast	,
	output 				m_axis_mm2s_tready	,
	input 				m_axis_mm2s_tvalid	,

	output reg [31:0]	pp_data				,
	output reg			pp_data_vld			,

	output 		 		tm0_fifo_empty		,
	output reg [3:0]	data_cnt			,
	input				rd_vld				,
	input				tm_half_rate_mode	,

//debug
	input				pp_slot				

);

wire [127:0]			m_axis_buff_tdata	;
wire [15:0]				m_axis_buff_tkeep	;
wire 					m_axis_buff_tlast	;
wire					m_axis_buff_tready	;
wire 					m_axis_buff_tvalid	;

reg [127:0] 			tm0_fifo_wdata		;
reg 		 			tm0_fifo_wen		;
wire 		 			tm0_fifo_full		;
wire 		 			tm0_fifo_afull		;

wire [127:0] 			tm0_fifo_rdata		;
wire 		 			tm0_fifo_ren		;

reg [3:0]	data_cnt_next	;
reg [127:0]	ping_data_tmp	;
reg			half_rate_gap	;

ulram_128bx2048_axis ulram_axis_fifo_u
(
	.s_axis_aresetn		(rst_n					),
	.s_axis_aclk		(clk					),
	.s_axis_tvalid		(m_axis_mm2s_tvalid		),
	.s_axis_tready		(m_axis_mm2s_tready		),
	.s_axis_tdata		(m_axis_mm2s_tdata		),
	.s_axis_tkeep		(m_axis_mm2s_tkeep		),
	.s_axis_tlast		(m_axis_mm2s_tlast		),

	.m_axis_tvalid		(m_axis_buff_tvalid		),
	.m_axis_tready		(m_axis_buff_tready		),
	.m_axis_tdata		(m_axis_buff_tdata		),
	.m_axis_tkeep		(m_axis_buff_tkeep		),
	.m_axis_tlast		(m_axis_buff_tlast		)
//	.axis_wr_data_count	(				),
//	.axis_rd_data_count  (				)
);

assign m_axis_buff_tready = !tm0_fifo_afull;
always @(posedge clk) begin
	tm0_fifo_wen <= m_axis_buff_tvalid & m_axis_buff_tready;
	tm0_fifo_wdata <= m_axis_buff_tdata;
end

dis_w128x16_r32_f tm0_fifo
(
	.wr_clk	 		(clk				),
	.rst	 		(!rst_n				),

	.wr_en	 		(tm0_fifo_wen		),
	.din	 		(tm0_fifo_wdata		),
	.full	 	    (tm0_fifo_full		),
	.almost_full	(tm0_fifo_afull		),

	.rd_clk	 		(radio_clk			),
	.rd_en	 		(tm0_fifo_ren		),
	.dout	 		(tm0_fifo_rdata		),
	.empty	 		(tm0_fifo_empty		)
);

assign tm0_fifo_ren = !(tm0_fifo_empty || (|data_cnt_next) || half_rate_gap) && rd_vld ;


always @(posedge radio_clk) begin
	if(!rst_n) begin
		data_cnt 		<= 4'b0;
		data_cnt_next 	<= 4'b0;
		ping_data_tmp 	<= 128'b0;
		pp_data 		<= 32'b0;
		pp_data_vld 	<= 1'b0;
		half_rate_gap 	<= 1'b0;
	end
	else begin
		data_cnt 	<= 4'b0;
		pp_data_vld <= 1'b0;

		if(tm0_fifo_ren) begin
			data_cnt 		<= 4'b0001;
			data_cnt_next 	<= 4'b0010;
			ping_data_tmp 	<= {32'b0, tm0_fifo_rdata[127:32]};
			pp_data 		<= tm0_fifo_rdata[31:0];
			pp_data_vld 	<= 1'b1;
			half_rate_gap 	<= tm_half_rate_mode;
		end
		else if(half_rate_gap) begin
			half_rate_gap <= 1'b0;
		end
		else if(|data_cnt_next) begin
			data_cnt 		<= data_cnt_next;
			data_cnt_next 	<= data_cnt_next << 1;
			ping_data_tmp 	<= ping_data_tmp >> 32;
			pp_data 		<= ping_data_tmp[31:0];
			pp_data_vld 	<= 1'b1;
			half_rate_gap 	<= tm_half_rate_mode;
		end
		else begin
			half_rate_gap <= 1'b0;
		end
	end
end


/****************************************************/
/*
reg corss_empty_r;
reg corss_empty_2r;

reg fifo_empty_r;
reg fifo_empty_2r;

reg rd_vld_r;
reg rd_vld_2r;
always @(posedge clk) begin
	corss_empty_r <= pp_data_vld;
	corss_empty_2r <= corss_empty_r;

	fifo_empty_r <= tm0_fifo_empty;
	fifo_empty_2r <= fifo_empty_r;

	rd_vld_r <= rd_vld;
	rd_vld_2r <= rd_vld_r;
end

ila_axis ila_tm_buff
(
    .clk    (clk),
    .probe0    ({m_axis_mm2s_tdata[63:0],m_axis_buff_tdata[63:0]}),
    .probe1    ({tm0_fifo_full,tm0_fifo_afull,tm0_fifo_wen,m_axis_mm2s_tvalid,m_axis_mm2s_tready,
				m_axis_mm2s_tlast,m_axis_buff_tlast,m_axis_buff_tvalid,m_axis_buff_tready,corss_empty_2r
				,fifo_empty_2r,rd_vld_2r,pp_slot})
);
*/

endmodule
