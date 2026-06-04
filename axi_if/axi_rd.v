
//////////////////////////////////////////////////////////////////////////////////
// Company:     HLT
//
// Tools version	:	Vivado 2019.2
// 2021/3/4	zkj		v1.0	Initilized
//////////////////////////////////////////////////////////////////////////////////


module axi_rd (

	input               	clk				, //250M
	input               	rst_n			,

//read section
	input [7:0]  			s_axi_arlen		,
	input [2:0]  			s_axi_arsize	,
	input [1:0]  			s_axi_arburst	,
	input        			s_axi_arlock	,
	input [3:0]  			s_axi_arcache	,
	input [2:0]  			s_axi_arprot	,
	input        			s_axi_arvalid	,
	input [20:0] 			s_axi_araddr	,
	output        			s_axi_arready	,

	output [127 :0]  		s_axi_rdata		,
	output [1:0]  			s_axi_rresp		,
	output 	       			s_axi_rlast		,
	output        			s_axi_rvalid	,
	input        			s_axi_rready	,

//ant1-2
	output	wire  [127:0]   i_dina_l      	,
    output  wire            i_wea_l       	,

    output              	i_rdena_l     	,
    output	reg  [14:0]    	i_addra_l     	,

	input  wire            	o_douta_vld_l 	,
    input  wire  [127:0]   	o_douta_l		,
	
//ant3-4
	output	wire  [127:0]   i_dina_h      	,
    output  wire            i_wea_h       	,

    output              	i_rdena_h     	,
    output	reg  [14:0]    	i_addra_h     	,

	input  wire            	o_douta_vld_h 	,
    input  wire  [127:0]   	o_douta_h		
);

localparam		PRE_NUM		=	2	;

assign i_wea_l = 1'b0;
assign i_dina_l = 128'b0;
assign i_wea_h = 1'b0;
assign i_dina_h = 128'b0;

localparam  	IDLE        	= 5'b0_0001	,
				RD_GAP          = 5'b0_0010	,
				RESP_DLY        = 5'b0_0100	,
				BUFF_WR         = 5'b0_1000	,
				RD_RESP       	= 5'b1_0000	;

localparam  	IDLE_BIT        = 0			,
				RD_GAP_BIT      = 1			,
				RESP_DLY_BIT    = 2			,
				BUFF_WR_BIT     = 3			,
				RD_RESP_BIT     = 4			;

reg  [4:0] 		cur_state			;
reg  [4:0] 		last_state			;
reg  [4:0] 		next_state			;

reg 			rd_buffer_wen		;
reg  [8:0]		rd_buffer_waddr	= 0	;
reg  [127:0]	rd_buffer_wdata		;
wire [8:0]		rd_buffer_raddr		;
wire [127:0]	rd_buffer_rdata		;

wire [15:0] 	four_dword_addr		;
reg  [15:0]		rd_addr_temp		; //0:ant1/2,1:ant3/4
reg  [15:0]		cur_raddr		= 1	;

reg  [8:0]		raddr_temp0			;
reg  [8:0]		raddr_temp1			;

reg  [7:0]		rd_total_len	= 0	;

reg				rd_buffer_vld_r		;
reg				rd_buffer_vld_2r	;

reg 			rd_buffer_vld		;
reg [127:0] 	rd_buffer_data		;

reg 			rd_vld				;

reg [11:0]		rd_diff_cnt			;
reg [3:0]		beat_cnt			;

always @(posedge clk) begin
	if(s_axi_arvalid && cur_state[IDLE_BIT])
		rd_addr_temp <= s_axi_araddr[19:4];
end
assign four_dword_addr = s_axi_araddr[19:4];

assign s_axi_arready = cur_state[IDLE_BIT];

always @(posedge clk) begin
	if(!rst_n) begin
		cur_state	<= IDLE;
		last_state 	<= IDLE;
	end
	else begin
		cur_state 	<= next_state;
		last_state 	<= cur_state;
	end
end
always @(*) begin
	case(1'b1)
		cur_state[IDLE_BIT]: begin
			if(s_axi_arvalid && (cur_raddr == four_dword_addr))
				next_state = RD_RESP;
			else if(s_axi_arvalid)
				next_state = RD_GAP;
			else
				next_state = IDLE; 
		end
		cur_state[RD_GAP_BIT]: begin
			next_state = RESP_DLY; 
		end
		cur_state[RESP_DLY_BIT]: begin
			if(!rd_buffer_vld_2r && rd_buffer_vld_r)
				next_state = BUFF_WR;
			else
				next_state = RESP_DLY; 
		end
		cur_state[BUFF_WR_BIT]: begin
			next_state = RD_RESP; 
		end
		
		cur_state[RD_RESP_BIT]: begin
			if(!(|rd_total_len) && s_axi_rready) //rd_total_len == 'd0
				next_state = IDLE;
			else
				next_state = RD_RESP; 
		end
		default: next_state = IDLE;
	endcase
end

/************************* resp axi_rd **********************/
always @(posedge clk) begin
	if(!rst_n) begin
		raddr_temp0 <= 9'd1;
		raddr_temp1 <= 9'd0;
	end
	else if(cur_state[RD_GAP_BIT]) begin
		raddr_temp0 <= 9'd1;
		raddr_temp1 <= 9'd0;
	end
	else if(cur_state[RD_RESP_BIT] && s_axi_rready) begin
		raddr_temp0 <= raddr_temp0 + 1'b1;
		raddr_temp1 <= raddr_temp0;
	end	
end

always @(posedge clk) begin
	if(s_axi_arvalid && cur_state[IDLE_BIT])
		rd_total_len <= s_axi_arlen;
	else if(cur_state[RD_RESP_BIT] && s_axi_rready)
		rd_total_len <= rd_total_len - 1;
end

assign rd_buffer_raddr = (cur_state[RD_RESP_BIT] & s_axi_rready) ? raddr_temp0 : raddr_temp1;

assign s_axi_rresp = 2'b0;
assign s_axi_rvalid = cur_state[RD_RESP_BIT];
assign s_axi_rdata = rd_buffer_rdata;

//always @(posedge clk) begin
//	if(cur_state[RD_RESP_BIT] && (rd_total_len == 'd1) && s_axi_rready)
//		s_axi_rlast <= 1'b1;
//	else
//		s_axi_rlast <= 1'b0;
//end
assign s_axi_rlast = cur_state[RD_RESP_BIT] & next_state[IDLE_BIT];
/************************* bufffer write **********************/
always @(posedge clk) begin
	rd_buffer_vld_r <=rd_buffer_vld;
	rd_buffer_vld_2r <=rd_buffer_vld_r;
end

always @(posedge clk) begin
	if(o_douta_vld_l)
		rd_buffer_data <= o_douta_l;
	else
		rd_buffer_data <= o_douta_h;
end
always @(posedge clk) begin
	rd_buffer_wdata <= rd_buffer_data;
end
always @(posedge clk) begin
	rd_buffer_vld <= o_douta_vld_h | o_douta_vld_l; //rereading will be intermittent
	rd_buffer_wen <= rd_buffer_vld;
end

always @(posedge clk) begin
	if(!rd_buffer_vld_r && rd_buffer_vld && cur_state[RESP_DLY_BIT]) //rewrite from address 0
		rd_buffer_waddr <= 'd0;
	else if(rd_buffer_wen)
		rd_buffer_waddr <= rd_buffer_waddr + 1'b1;
end

/************************* ultra RAM read **********************/
always @(posedge clk) begin
	if(cur_state[RD_GAP_BIT])
		rd_diff_cnt <= PRE_NUM;
	else if(&beat_cnt && rd_vld && cur_state[RD_RESP_BIT] && last_state[IDLE_BIT])
		rd_diff_cnt <= rd_diff_cnt;
	else if(cur_state[RD_RESP_BIT] && last_state[IDLE_BIT])
		rd_diff_cnt <= rd_diff_cnt + 1'b1;
	else if(&beat_cnt && rd_vld)
		rd_diff_cnt <= rd_diff_cnt - 1'b1;
end

always @(posedge clk) begin
	if(cur_state[RD_GAP_BIT]) begin
		i_addra_l <= rd_addr_temp[14:0];
		i_addra_h <= rd_addr_temp[14:0];
	end
	else if(rd_vld) begin
		i_addra_l <= i_addra_l + 1'b1;
		i_addra_h <= i_addra_h + 1'b1;
	end
end
always @(posedge clk) begin
	if(cur_state[RD_GAP_BIT] || (&beat_cnt && rd_vld) && (rd_diff_cnt == 'd1))
		rd_vld <= 1'b0;
	else if(rd_diff_cnt > 'd0)
		rd_vld <= 1'b1;
end
always @(posedge clk) begin
	if(cur_state[RD_GAP_BIT])
		beat_cnt <= 'd0;
	else if(rd_vld)
		beat_cnt <= beat_cnt + 1'b1;
end

assign i_rdena_l = rd_vld & !rd_addr_temp[15];
assign i_rdena_h = rd_vld & rd_addr_temp[15];

//assign i_rdena_l = rd_vld & rd_addr_temp[15];
//assign i_rdena_h = rd_vld & ~rd_addr_temp[15];


//determine whether the data needs to be regained
always @(posedge clk) begin
	if(!rst_n)
	    cur_raddr <= 'd1;
	else if(s_axi_arvalid && cur_state[IDLE_BIT])
		cur_raddr <= four_dword_addr;
	else if(cur_state[RD_RESP_BIT] && s_axi_rready)
		cur_raddr <= cur_raddr + 1'b1;
end

bk_1r1w_512x128b rd_buffer_ram
(
  .clka			(clk				),
  .wea			(rd_buffer_wen 		),
  .addra		(rd_buffer_waddr 	),
  .dina			(rd_buffer_wdata 	),

  .clkb			(clk 				),
  .addrb		(rd_buffer_raddr 	),
  .doutb		(rd_buffer_rdata 	)
);


//	ila_axi_rd ila_axi_rd (
//	.clk(clk), // input wire clk
//	.probe0 (i_rdena_l      ), // input wire [0:0]  probe0  
//	.probe1 (i_addra_l      ), // input wire [14:0]  probe1 
//	.probe2 (o_douta_vld_l  ), // input wire [0:0]  probe2 
//	.probe3 (o_douta_l      ), // input wire [127:0]  probe3 
//	.probe4 (i_rdena_h      ), // input wire [0:0]  probe4 
//	.probe5 (i_addra_h      ), // input wire [14:0]  probe5 
//	.probe6 (o_douta_vld_h  ), // input wire [0:0]  probe6 
//	.probe7 (o_douta_h    ), // input wire [127:0]  probe7 
//	.probe8 (s_axi_rdata    ), // input wire [127:0]  probe8 
//	.probe9 (rd_addr_temp   ), // input wire [1:0]  probe9 
//	.probe10(s_axi_rlast    ), // input wire [0:0]  probe10 
//	.probe11(s_axi_rvalid   ), // input wire [0:0]  probe11 
//	.probe12(s_axi_rready   ), // input wire [0:0]  probe12
//    .probe13(s_axi_arvalid   ), // input wire [0:0]  probe11 
//	.probe14(s_axi_araddr   ) // input wire [0:0]  probe12	
//);



endmodule

