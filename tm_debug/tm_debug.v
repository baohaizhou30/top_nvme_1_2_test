

module tm_debug
(
	input 				clk    				, //245.76
	input 				radio_clk    		, //122.88
	input 				rst_n				,

	input				tri_10ms			, //for align
	input	[15:0]		tm_adv_point		, //compensation for path delay
	input				tm_start_flag		, //ensure 10ms alignment every time
	input				tm_half_rate_mode	,
	output reg	    	tm_pp_vld			,

	input [127:0]		m_axis_mm2s_tdata	,
	input [15:0]		m_axis_mm2s_tkeep	, //4096B align,all:16'hffff
	input 				m_axis_mm2s_tlast	,
	output 				m_axis_mm2s_tready	,
	input 				m_axis_mm2s_tvalid	,

	output reg			out_vld				,
	output reg [31:0]	out_data			,
	
	input  				tri_mms2			,
	input  				tri_s2mm			

);

wire [127:0]		ping_axis_tdata		;
wire [15:0]			ping_axis_tkeep		;
wire 				ping_axis_tlast		;
wire				ping_axis_tready	;
wire 				ping_axis_tvalid	;

wire [127:0]		pong_axis_tdata		;
wire [15:0]			pong_axis_tkeep		;
wire 				pong_axis_tlast		;
wire				pong_axis_tready	;
wire 				pong_axis_tvalid	;

reg				    pp_slot				;

wire [31:0]			ping_data			;
wire 				ping_data_vld		;
wire [31:0]			pong_data			;
wire 				pong_data_vld		;

wire 				ping_fifo_empty		;
wire 				pong_fifo_empty		;

reg 				pp_cross_start_r	;
reg 				pp_cross_start		;
wire [3:0]			ping_shift			;
wire [3:0]			pong_shift			;

reg  [4:0] 		cur_state			;
//reg  [4:0] 		last_state			;
reg  [4:0] 		next_state			;

reg [1:0] 		pp_rd_vld			;
reg [11:0] 		trans_cnt			;
reg [11:0] 		trans_cnt_r			;

wire			ping_turn_shift		;
wire			pong_turn_shift		;

assign ping_turn_shift = tm_half_rate_mode ? ping_shift[3] : ping_shift[2];
assign pong_turn_shift = tm_half_rate_mode ? pong_shift[3] : pong_shift[2];

/****************************************/
/****************************************/
assign m_axis_mm2s_tready = pp_slot ? pong_axis_tready : ping_axis_tready;

assign ping_axis_tdata = m_axis_mm2s_tdata;
assign ping_axis_tkeep = m_axis_mm2s_tkeep;
assign ping_axis_tlast = m_axis_mm2s_tlast;
assign ping_axis_tvalid = m_axis_mm2s_tvalid & !pp_slot;

assign pong_axis_tdata = m_axis_mm2s_tdata;
assign pong_axis_tkeep = m_axis_mm2s_tkeep;
assign pong_axis_tlast = m_axis_mm2s_tlast;
assign pong_axis_tvalid = m_axis_mm2s_tvalid & pp_slot;



always @(posedge clk) begin
	pp_cross_start_r <= tm_start_flag;
	pp_cross_start <= pp_cross_start_r;
end
always @(posedge clk) begin
	if(!rst_n) //pp_cross_start
		pp_slot <= 1'b0;
	else if(m_axis_mm2s_tvalid && m_axis_mm2s_tready && m_axis_mm2s_tlast)
		pp_slot <= ~pp_slot;
end


tm_buff_pp tm_buff_ping
(
	.clk    				(clk    				), //245.76
	.radio_clk    			(radio_clk    			), //122.88
	.rst_n					(rst_n					),

	.m_axis_mm2s_tdata		(ping_axis_tdata		),
	.m_axis_mm2s_tkeep		(ping_axis_tkeep		), 
	.m_axis_mm2s_tlast		(ping_axis_tlast		),
	.m_axis_mm2s_tready		(ping_axis_tready		),
	.m_axis_mm2s_tvalid		(ping_axis_tvalid		),

	.pp_data				(ping_data				),
	.pp_data_vld		    (ping_data_vld			),

	.tm0_fifo_empty		    (ping_fifo_empty		),
	.data_cnt		    	(ping_shift				),
	.rd_vld		    	     (pp_rd_vld[0]				),
	.tm_half_rate_mode	     (tm_half_rate_mode		),

//debug
	.pp_slot		    	     (pp_slot				)
);

tm_buff_pp tm_buff_pong
(
	.clk    				(clk    				), //245.76
	.radio_clk    			(radio_clk    			), //122.88
	.rst_n					(rst_n					),

	.m_axis_mm2s_tdata		(pong_axis_tdata		),
	.m_axis_mm2s_tkeep		(pong_axis_tkeep		), 
	.m_axis_mm2s_tlast		(pong_axis_tlast		),
	.m_axis_mm2s_tready		(pong_axis_tready		),
	.m_axis_mm2s_tvalid		(pong_axis_tvalid		),

	.pp_data				(pong_data				),
	.pp_data_vld		    (pong_data_vld			),
	
	.tm0_fifo_empty		    (pong_fifo_empty		),
	.data_cnt		    	(pong_shift				),
	.rd_vld		    	     (pp_rd_vld[1]				),
	.tm_half_rate_mode	     (tm_half_rate_mode		)
);


/****************************************/
/****************************************/
localparam		PERIOD_10MS_NUM			= 1228800;

reg [23:0] 	period_cnt;
reg 		start_flag	;
always @(posedge radio_clk) begin
	if(tri_10ms)
		period_cnt <= tm_adv_point;
	else if(period_cnt == PERIOD_10MS_NUM)
		period_cnt <= period_cnt;
	else
		period_cnt <= period_cnt + 1'b1;
end
always @(posedge radio_clk) begin
	if(period_cnt == PERIOD_10MS_NUM - 1)
		start_flag <= 1'b1;
	else
		start_flag <= 1'b0;
end

/****************************************/
/****************************************/
localparam  	IDLE        	= 5'b0_0001	,
				START         	= 5'b0_0010	,
				RD_VLD         	= 5'b0_0100	,
				PING        	= 5'b0_1000	,
				PONG         	= 5'b1_0000	;

localparam  	IDLE_BIT        = 0			,
				START_BIT      	= 1			,
				RD_VLD_BIT      = 2			,
				PING_BIT    	= 3			,
				PONG_BIT     	= 4			;

always @(posedge radio_clk) begin
	if(!rst_n) begin
		cur_state	<= IDLE;
//		last_state 	<= IDLE;
	end
	else begin
		cur_state 	<= next_state;
//		last_state 	<= cur_state;
	end
end
always @(*) begin
	case(1'b1)
		cur_state[IDLE_BIT]: begin
			if(!ping_fifo_empty && start_flag && pp_cross_start)
				next_state = START;
			else
				next_state = IDLE;
		end
		cur_state[START_BIT]: begin
			next_state = RD_VLD;
		end
		cur_state[RD_VLD_BIT]: begin
			next_state = PING;
		end
		cur_state[PING_BIT]: begin
			if(trans_cnt_r[11] && ping_shift[3])
				next_state = PONG;
			else
				next_state = PING;
		end
		cur_state[PONG_BIT]: begin
			if(ping_fifo_empty && trans_cnt_r[11] && pong_shift[3])
				next_state = IDLE;
			else if(trans_cnt_r[11] && pong_shift[3])
				next_state = PING;
			else
				next_state = PONG;
		end
		default: next_state = IDLE;
	endcase
end

always @(posedge radio_clk) begin
	if(cur_state[IDLE_BIT])
		pp_rd_vld <= 2'b0;
	else if(cur_state[START_BIT] || trans_cnt[11] && pong_turn_shift)
		pp_rd_vld <= 2'b01;
	else if(trans_cnt[11] && ping_turn_shift)
		pp_rd_vld <= 2'b10;
end
always @(posedge radio_clk) begin
	if(cur_state[IDLE_BIT] || trans_cnt[11] && (ping_turn_shift || pong_turn_shift))
		trans_cnt <= 'd0;
	else if(cur_state[PING_BIT] && ping_shift[0] || cur_state[PONG_BIT] && pong_shift[0])
		trans_cnt <= trans_cnt + 1'b1;
end
always @(posedge radio_clk) begin
	trans_cnt_r <= trans_cnt;
end

always @(posedge radio_clk) begin
	if(!rst_n)
		out_vld <= 1'b0;
	else begin
		case(cur_state[PONG_BIT:PING_BIT])
			2'b01: out_vld <= ping_data_vld;
			2'b10: out_vld <= pong_data_vld;
			default: out_vld <= 1'b0;
		endcase
	end
end
always @(posedge radio_clk) begin
	if(!rst_n)
		out_data <= 32'b0;
	else begin
		case(cur_state[PONG_BIT:PING_BIT])
			2'b01: out_data <= ping_data_vld ? ping_data : 32'b0;
			2'b10: out_data <= pong_data_vld ? pong_data : 32'b0;
			default: out_data <= 32'b0;
		endcase
	end
end

/*****************************************/
/************debug section****************/
/*****************************************/
/*

reg pp_slot_r;
wire pp_pos;
wire pp_neg;
reg turn_pp_flag;
always @(posedge clk) begin
	pp_slot_r <= pp_slot;
end
assign pp_pos = !pp_slot_r & pp_slot;
assign pp_neg = pp_slot_r & !pp_slot;
always @(posedge clk) begin
	if(pp_pos || pp_neg)
		turn_pp_flag <= 1'b1;
	else
		turn_pp_flag <= 1'b0;
end

reg start_tri_flag;
reg fir_tri_flag;
reg [31:0] gap_time;
reg [15:0] trans_num;
always @(posedge clk) begin
	if(!rst_n)
		start_tri_flag <= 1'b0;
	else if(m_axis_mm2s_tvalid)
		start_tri_flag <= 1'b1;
end
always @(posedge clk) begin
	if(!start_tri_flag && m_axis_mm2s_tvalid || turn_pp_flag)
		gap_time <= 'd0;
	else
		gap_time <= gap_time + 1'b1;
end
always @(posedge clk) begin
	if(!rst_n)
		trans_num <= 'd1;
	else if(m_axis_mm2s_tvalid && m_axis_mm2s_tready && m_axis_mm2s_tlast)
		trans_num <= 'd1;
	else if(m_axis_mm2s_tvalid && m_axis_mm2s_tready)
		trans_num <= trans_num + 1'b1;
end

always @(posedge clk) begin
	if(!rst_n)
		fir_tri_flag <= 1'b0;
	else if(m_axis_mm2s_tvalid && m_axis_mm2s_tready && m_axis_mm2s_tlast)
		fir_tri_flag <= 1'b0;
	else if(m_axis_mm2s_tvalid)
		fir_tri_flag <= 1'b1;
end

ila_axis ila_buff_in
(
    .clk    (clk),
    .probe0    ({m_axis_mm2s_tdata[63:0],gap_time,trans_num}),
    .probe1    ({m_axis_mm2s_tkeep,m_axis_mm2s_tlast,m_axis_mm2s_tready,m_axis_mm2s_tvalid,
				tri_mms2,tri_s2mm,turn_pp_flag,pp_slot,fir_tri_flag
				})
);
*/

always @(posedge radio_clk) begin
	if(trans_cnt[11] && (ping_shift[2] || pong_shift[2]))
		tm_pp_vld <= 1'b1;
	else
		tm_pp_vld <= 1'b0;
end

/*
reg 		empty_flag	;
reg [15:0] 	pp_num = 0	; 
always @(posedge radio_clk) begin
	if(cur_state[PING_BIT] && !(|ping_shift) || cur_state[PONG_BIT] && !(|pong_shift))
		empty_flag <= 1'b1;
	else
		empty_flag <= 1'b0;
end
always @(posedge radio_clk) begin
	if(tm_pp_vld)
		pp_num <= pp_num + 1'b1;
end

reg [15:0] radio_cnt;
always @(posedge radio_clk) begin
	if(cur_state[START_BIT] || tm_pp_vld)
		radio_cnt <= 'd0;
	else
		radio_cnt <= radio_cnt + 1'b1;
end
*/
ila_tmaxis ila_tm_dbg
(
    .clk    (radio_clk),
    .probe0    ({out_data,pp_num,radio_cnt}),
    .probe1    ({cur_state,ping_shift,pong_shift,trans_cnt,out_vld,tri_10ms,
				 pp_rd_vld,ping_fifo_empty,pong_fifo_empty,start_flag,tm_pp_vld,empty_flag,rst_n,pp_cross_start
				})
);



endmodule

