	
	

module dma_axi_rd #
(
	parameter 		CTL_SIG_CMD       	= 1, //control command for read or write
											 //00:fixed
											 //01:incr
											 //10:wrap
											 //11:reserved
	parameter 		CTL_SIG_WIDTH       = 4, //Control signal width
											 //'b100   16
											 //'b101   32
											 //'b110   64
											 //'b111   128
	parameter 		C_AXI_ID_WIDTH      = 6, // The AXI id width used for read and write
											 // This is an integer between 1-16
    parameter 		C_AXI_ADDR_WIDTH    = 49,// This is AXI address width for all 
											 // SI and MI slots
    parameter 		C_AXI_DATA_WIDTH    = 128,// Width of the AXI write and read data
	
    parameter 		BURST_NUM    	= 256
)
(
	input 					clk    				, //245.76
	input 					rst_n				,

	input					rd_comp_set			,
	output reg				rd_comp_clr			,

	input					tm_enable			,
	input					tm_once_mode		,
	input 		[63:0]		tm_trans_num		,
	input 		[31:0]		tm_gap_cycle		,
	input					tm_skip_32b_mode	,

//addr section
	output reg 	[48:0]		axi_araddr			,
	output 		[1:0]		axi_arburst			,
	output 		[3:0]		axi_arcache			,
	output 		[5:0]		axi_arid			,
	output reg  [7:0]		axi_arlen			,
	output 					axi_arlock			,
	output 		[2:0]		axi_arprot			,
	output 		[3:0]		axi_arqos			,
	input 					axi_arready			,
	output 		[2:0]		axi_arsize			,
	output 					axi_aruser			,
	output reg				axi_arvalid			,
//data section
	input 		[127:0]		axi_rdata			,
	input 		[5:0]		axi_rid				,
	input 					axi_rlast			,
	output 					axi_rready			,
	input 		[1:0]		axi_rresp			,
	input 					axi_rvalid			,

	output reg	[127:0]		m_axis_mm2s_tdata	,
	output 		[15:0]		m_axis_mm2s_tkeep	, //4096B align,all:16'hffff
	output reg				m_axis_mm2s_tlast	,
	input 					m_axis_mm2s_tready	,
	output reg				m_axis_mm2s_tvalid	
);

/*******************************************************/
/*******************************************************/
/*******************************************************/

localparam		BURST_LESS = BURST_NUM-1	;
localparam		BYTES_NUM = BURST_NUM*16	;
localparam [48:0]	TM_ADDR_LOOP_START = 49'h6FD00000;
localparam [48:0]	TM_ADDR_LOOP_END = 49'h7DF00000;
localparam [48:0]	TM_ADDR_LOOP_LAST = TM_ADDR_LOOP_END - BYTES_NUM;
localparam [8:0]	TM_SKIP_8K_LAST_BEAT = 9'd511	;
localparam [8:0]	TM_SKIP_HEAD_BEATS = 9'd2	;

localparam 	   	AXI_RIDLE    	 = 4'b0001	,
				AXI_RDADDR   	 = 4'b0010	,
                AXI_RDLEN     	 = 4'b0100	,
                AXI_RDWAIT     	 = 4'b1000	;
	
localparam 		RIDLE_BIT    	 = 0		,
				RADDR_BIT    	 = 1		,
                RLEN_BIT     	 = 2		,
                RDWAIT_BIT     	 = 3		;

reg [3:0] 		cur_rstate			;
reg [3:0] 		next_rstate			;

reg 			tm_enable_r			;

reg [1:0]		pp_fir_cnt			;
reg [2:0]		pp_once_cnt			;
reg 			pp_slot				;
reg [3:0] 		wait_cnt			;

reg [2:0] 		rd_bk_cnt			;
reg [63:0]		offset_addr 		;
reg				tm_once_done		;
wire			tm_once_last		;
reg				tm_gap_pending		;
reg				tm_gap_active		;
reg [31:0]		tm_gap_cnt			;
wire			tm_trans_valid		;
wire			tm_read_start		;
wire			tm_addr_loop_last	;
reg [8:0]		tm_skip_8k_beat_cnt	;
wire			tm_skip_beat		;
wire			axi_rsend			;

assign tm_trans_valid = (tm_trans_num != 64'b0);
assign tm_once_last = cur_rstate[RLEN_BIT] && ((offset_addr + BYTES_NUM) >= tm_trans_num);
assign tm_read_start = tm_enable && !tm_enable_r && tm_trans_valid && !(tm_once_mode && tm_once_done);
assign tm_addr_loop_last = (axi_araddr >= TM_ADDR_LOOP_LAST);
assign tm_skip_beat = tm_skip_32b_mode && (tm_skip_8k_beat_cnt < TM_SKIP_HEAD_BEATS);
assign axi_rsend = axi_rvalid && !tm_skip_beat;

always @(posedge clk) begin
	if(!rst_n)
		pp_fir_cnt <= 2'b0;
	else if(!tm_enable_r)
		pp_fir_cnt <= 2'b0;
	else if(rd_comp_clr && !pp_fir_cnt[1])
		pp_fir_cnt <= pp_fir_cnt + 1'b1;
end

always @(posedge clk) begin
	if(!rst_n)
		pp_once_cnt <= 3'b0;
	else if(cur_rstate[RLEN_BIT])
		pp_once_cnt <= pp_once_cnt + 1'b1;
end
always @(posedge clk) begin
	if(cur_rstate[RLEN_BIT] && &pp_once_cnt)
		rd_comp_clr <= 1'b1;
	else
		rd_comp_clr <= 1'b0;
end

always @(posedge clk) begin
	if(!rst_n)
		cur_rstate <= AXI_RIDLE;
	else
		cur_rstate <= next_rstate;
end

always @(*) begin
	case(1'b1)
		cur_rstate[RIDLE_BIT]: begin
			if(tm_enable_r && tm_trans_valid && !tm_gap_pending && !tm_gap_active && (!pp_fir_cnt[1] || pp_fir_cnt[1] && rd_comp_set))
				next_rstate = AXI_RDADDR ;
			else
				next_rstate = AXI_RIDLE;
		end
		cur_rstate[RADDR_BIT]: begin
			if(axi_arvalid && axi_arready)
				next_rstate = AXI_RDLEN;
			else
				next_rstate = AXI_RDADDR;
		end
		cur_rstate[RLEN_BIT]: begin
			next_rstate = AXI_RDWAIT;
		end
		cur_rstate[RDWAIT_BIT]: begin
			if(wait_cnt[3])
				next_rstate = AXI_RIDLE;
			else
				next_rstate = AXI_RDWAIT;
		end
		default: next_rstate = AXI_RIDLE;
	endcase
end

always @(posedge clk) begin
	if(!rst_n)
		axi_arvalid <= 1'b0;
	else if(axi_arvalid && axi_arready)
		axi_arvalid <= 1'b0;
	else if(cur_rstate[RADDR_BIT])
		axi_arvalid <= 1'b1;
end	

//ping-pong paired operations for subsequent read operations
always @(posedge clk) begin
	if(!rst_n)
		pp_slot <= 1'b0;
	else if(rd_comp_clr)
		pp_slot <= ~pp_slot;
end
always @(posedge clk) begin
	if(!rst_n)
		tm_once_done <= 1'b0;
	else if(!tm_once_mode || !tm_enable)
		tm_once_done <= 1'b0;
	else if(tm_once_last)
		tm_once_done <= 1'b1;
end
always @(posedge clk) begin
	if(!rst_n) begin
		tm_gap_pending <= 1'b0;
		tm_gap_active <= 1'b0;
		tm_gap_cnt <= 32'b0;
	end
	else if(!tm_enable_r || tm_once_mode || (tm_gap_cycle == 32'b0)) begin
		tm_gap_pending <= 1'b0;
		tm_gap_active <= 1'b0;
		tm_gap_cnt <= 32'b0;
	end
	else if(tm_once_last) begin
		tm_gap_pending <= 1'b1;
		tm_gap_active <= 1'b0;
		tm_gap_cnt <= 32'b0;
	end
	else if(tm_gap_pending && cur_rstate[RIDLE_BIT]) begin
		tm_gap_pending <= 1'b0;
		tm_gap_active <= 1'b1;
		tm_gap_cnt <= 32'b0;
	end
	else if(tm_gap_active) begin
		if(tm_gap_cnt >= tm_gap_cycle - 1'b1) begin
			tm_gap_active <= 1'b0;
			tm_gap_cnt <= 32'b0;
		end
		else
			tm_gap_cnt <= tm_gap_cnt + 1'b1;
	end
end
always @(posedge clk) begin
	if(!rst_n)
		tm_enable_r <= 1'b0;
	else if(!tm_trans_valid)
		tm_enable_r <= 1'b0;
	else if(tm_once_mode && tm_once_last)
		tm_enable_r <= 1'b0;
	else if(!tm_enable && rd_comp_clr && pp_slot)
		tm_enable_r <= 1'b0;
	else if(tm_enable && !(tm_once_mode && tm_once_done))
		tm_enable_r <= 1'b1;
end

//always @(posedge clk) begin
//	tm_enable_r <= tm_enable;
//end
always @(posedge clk) begin
	if(!rst_n)
		offset_addr <= 64'b0;
	else if(tm_read_start || tm_once_last)
		offset_addr <= 64'b0;
	else if(cur_rstate[RLEN_BIT])
		offset_addr <= offset_addr + BYTES_NUM;
end
always @(posedge clk) begin
	if(!rst_n)
		axi_araddr <= TM_ADDR_LOOP_START;
	else if(tm_read_start)
		axi_araddr <= TM_ADDR_LOOP_START;
	else if(cur_rstate[RLEN_BIT])
		axi_araddr <= tm_addr_loop_last ? TM_ADDR_LOOP_START : axi_araddr + BYTES_NUM;
end

always @(posedge clk) begin
	axi_arlen <= BURST_LESS;
end

assign axi_arburst = CTL_SIG_CMD; //2'b01,INCR
assign axi_arsize = CTL_SIG_WIDTH;//3'b011,64b
// Not supported and hence assigned zeros
assign axi_arlock    = 1'b0;
assign axi_arcache   = 4'b0;
assign axi_arqos     = 4'b0;
assign axi_arprot    = 3'b0;
assign axi_arid      = 6'b0;
assign axi_aruser    = 1'b0;


always @(posedge clk) begin
	if(cur_rstate[RLEN_BIT])
		wait_cnt <= 4'b0001;
	else if(cur_rstate[RDWAIT_BIT])
		wait_cnt <= wait_cnt << 1;
end
/*******************************************************/
/*******************************************************/
/*******************************************************/
assign axi_rready = 1'b1;
	

always @(posedge clk) begin
	if(!rst_n)
		rd_bk_cnt <= 3'b0;
	else if(axi_rvalid && axi_rlast)
		rd_bk_cnt <= rd_bk_cnt + 1'b1;
end
always @(posedge clk) begin
	if(!rst_n || tm_read_start)
		tm_skip_8k_beat_cnt <= 9'b0;
	else if(axi_rvalid) begin
		if(tm_skip_8k_beat_cnt == TM_SKIP_8K_LAST_BEAT)
			tm_skip_8k_beat_cnt <= 9'b0;
		else
			tm_skip_8k_beat_cnt <= tm_skip_8k_beat_cnt + 1'b1;
	end
end
always @(posedge clk) begin
	m_axis_mm2s_tvalid <= axi_rsend;
	m_axis_mm2s_tdata <= axi_rdata;
end
always @(posedge clk) begin
	if(axi_rsend && axi_rlast && &rd_bk_cnt)
		m_axis_mm2s_tlast <= 1'b1;
	else
		m_axis_mm2s_tlast <= 1'b0;
end


assign m_axis_mm2s_tkeep = 16'hffff;

/*******************************************************/
/***********************debug**************************/
/*******************************************************/
reg 		ready_err	;
reg 		cycle_flag	;
reg [9:0]	trans_once_num;

always @(posedge clk) begin
	if(axi_rvalid && axi_rlast)
		trans_once_num <= 'd0;
	else if(axi_rvalid)
		trans_once_num <= trans_once_num + 1'b1;
end

always @(posedge clk) begin
	if(m_axis_mm2s_tvalid && !m_axis_mm2s_tready)
		ready_err <= 1'b1;
end
always @(posedge clk) begin
	if(cur_rstate[RLEN_BIT] && ((offset_addr + BYTES_NUM) >= tm_trans_num))
		cycle_flag <= 1'b1;
	else
		cycle_flag <= 1'b0;
end
reg [15:0] rd_diff_cnt;
always @(posedge clk) begin
    if(axi_rlast && axi_rvalid && cur_rstate[RLEN_BIT])
        rd_diff_cnt <= rd_diff_cnt;
    else if(cur_rstate[RLEN_BIT])
        rd_diff_cnt <= rd_diff_cnt + 1'b1;
    else if(axi_rlast && axi_rvalid)
        rd_diff_cnt <= rd_diff_cnt - 1'b1;
end

///*
ila_tmaxis ila_dmard
(
    .clk    (clk),
    .probe0    ({axi_araddr[31:0],axi_rdata[63:0],trans_once_num,rd_diff_cnt}),
    .probe1    ({cur_rstate,tm_enable_r,rd_comp_set,rd_comp_clr,
				axi_arvalid,axi_rresp,axi_rvalid,axi_rlast,pp_fir_cnt,pp_once_cnt,
				rd_bk_cnt,axi_arready,ready_err,m_axis_mm2s_tlast,m_axis_mm2s_tlast
				})
);
//*/

endmodule
