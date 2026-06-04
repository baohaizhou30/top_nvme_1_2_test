

/*

*/
`timescale 1ns/100ps



module axi_rd_sim();


parameter   CLOCK_TIME      	= 4; //250M

reg             	rst_n = 0;
reg             	clk_250 = 0;

always #(CLOCK_TIME/2) clk_250  = ~clk_250;

initial
begin
    rst_n = 1'b0;
	clk_250 = 1'b0;
    #(20*CLOCK_TIME)
    rst_n = 1'b1;
end


wire [7:0]  			s_axi_arlen		;
wire [2:0]  			s_axi_arsize	;
wire [1:0]  			s_axi_arburst	;
wire        			s_axi_arlock	;
wire [3:0]  			s_axi_arcache	;
wire [2:0]  			s_axi_arprot	;
wire        			s_axi_arvalid	;
wire [20:0] 			s_axi_araddr	;
wire         			s_axi_arready	;

wire  [127 :0]  		s_axi_rdata		;
wire  [1:0]  			s_axi_rresp		;
wire  	       			s_axi_rlast		;
wire         			s_axi_rvalid	;
wire        			s_axi_rready	;


wire  [127:0]   	i_dina_l      	;
wire            	i_wea_l       	;

wire             	i_rdena_l     	;
wire  [14:0]    	i_addra_l     	;

reg            		o_douta_vld_l 	;
wire  [127:0]   		o_douta_l		;

wire  [127:0]   	i_dina_h      	;
wire            	i_wea_h       	;

wire             	i_rdena_h     	;
wire  [14:0]    	i_addra_h     	;

reg            		o_douta_vld_h 	;
wire  [127:0]   		o_douta_h		;

assign s_axi_arburst = 2'd1;
assign s_axi_arlen = 8'hf;
assign s_axi_arsize = 3'd4;
assign s_axi_arlock = 1'b0;
assign s_axi_arcache = 4'h3;
assign s_axi_arprot = 3'd2;

axi_rd axi_rd_u
(
	.clk			(clk_250		), //250M
	.rst_n			(rst_n			),

	.s_axi_arlen	(s_axi_arlen	),
	.s_axi_arsize	(s_axi_arsize	),
	.s_axi_arburst	(s_axi_arburst	),
	.s_axi_arlock	(s_axi_arlock	),
	.s_axi_arcache	(s_axi_arcache	),
	.s_axi_arprot	(s_axi_arprot	),
	.s_axi_arvalid	(s_axi_arvalid	),
	.s_axi_araddr	(s_axi_araddr	),
	.s_axi_arready	(s_axi_arready	),

	.s_axi_rdata	(s_axi_rdata	),
	.s_axi_rresp	(s_axi_rresp	),
	.s_axi_rlast	(s_axi_rlast	),
	.s_axi_rvalid	(s_axi_rvalid	),
	.s_axi_rready	(s_axi_rready	),

	.i_dina_l      	(i_dina_l      	),
    .i_wea_l       	(i_wea_l       	),

    .i_rdena_l     	(i_rdena_l     	),
    .i_addra_l     	(i_addra_l     	),

	.o_douta_vld_l 	(o_douta_vld_l 	),
    .o_douta_l		(o_douta_l		),

	.i_dina_h      	(i_dina_h      	),
    .i_wea_h       	(i_wea_h       	),

    .i_rdena_h     	(i_rdena_h     	),
    .i_addra_h     	(i_addra_h     	),

	.o_douta_vld_h 	(o_douta_vld_h 	),
    .o_douta_h		(o_douta_h		)

);

localparam  	IDLE        	= 4'b0001	,
				RD_ADDR	        = 4'b0010	,
				RD_RESP       	= 4'b0100	,
				WAIT	       	= 4'b1000	;

localparam  	IDLE_BIT        = 0			,
				RD_ADDR_BIT     = 1			,
				RD_RESP_BIT     = 2			,
				WAIT_BIT    	= 3			;

reg  [3:0] 		cur_state			;
reg  [3:0] 		last_state			;
reg  [3:0] 		next_state			;			
				
wire		start_flag	;
reg [8:0]	rst_dly_cnt	;

reg [3:0] 	wait_cnt	;

wire 	gap_flag	;
assign gap_flag = 1'b0;

always @(posedge clk_250) begin
	if(!rst_n)
		rst_dly_cnt <= 'd0;
	else if(!rst_dly_cnt[8])
		rst_dly_cnt <= rst_dly_cnt + 1'b1;
end
assign start_flag = &rst_dly_cnt[7:0];

always @(posedge clk_250) begin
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
			if(start_flag)
				next_state = RD_ADDR;
			else
				next_state = IDLE; 
		end
		cur_state[RD_ADDR_BIT]: begin
			if(s_axi_arready)
				next_state = RD_RESP;
			else
				next_state = RD_ADDR; 
		end
		
		cur_state[RD_RESP_BIT]: begin
			if(s_axi_rvalid && s_axi_rlast && gap_flag)
				next_state = RD_ADDR;
			else if(s_axi_rvalid && s_axi_rlast)
				next_state = WAIT;
			else
				next_state = RD_RESP; 
		end
		
		cur_state[WAIT_BIT]: begin
			if(&wait_cnt)
				next_state = RD_ADDR;
			else
				next_state = WAIT; 
		end
		default: next_state = IDLE;
	endcase
end

always @(posedge clk_250) begin
	if(cur_state[WAIT_BIT])
		wait_cnt <= wait_cnt + 1'b1;
	else
		wait_cnt <= 'd0;
end

assign s_axi_arvalid = cur_state[RD_ADDR_BIT];
assign s_axi_rready = cur_state[RD_RESP_BIT];


reg [18:0] 	rd_raddr		;
reg 		slot		;
reg [1:0] 	slot_cnt	;
always @(posedge clk_250) begin
	if(!rst_n)
		slot_cnt <= 'd0;
	else if(s_axi_rvalid && s_axi_rlast && s_axi_rready)
		slot_cnt <= slot_cnt + 1'b1;
end
always @(posedge clk_250) begin
	if(!rst_n)
		slot <= 1'b0;
	else if(s_axi_rvalid && s_axi_rlast && s_axi_rready && &slot_cnt)
		slot <= !slot;
end
always @(posedge clk_250) begin
	if(cur_state[IDLE_BIT])
		rd_raddr <= 'd0;
	else if(cur_state[RD_RESP_BIT] && next_state[RD_ADDR_BIT])
		rd_raddr <= rd_raddr + 256;
end
assign  s_axi_araddr = {1'b0,slot,rd_raddr};


reg 		i_rdena_l0_r		;
reg 		i_rdena_l1_r		;
reg 		i_rdena_l2_r		;
reg 		i_rdena_l3_r		;
reg 		i_rdena_l4_r		;

reg 		i_rdena_h0_r		;
reg 		i_rdena_h1_r		;
reg 		i_rdena_h2_r		;
reg 		i_rdena_h3_r		;
reg 		i_rdena_h4_r		;

reg [31:0] 	data_tmp			;
wire [31:0] data_tmp0			;
wire [31:0] data_tmp1			;
wire [31:0] data_tmp2			;

always @(posedge clk_250) begin
	i_rdena_l0_r <= i_rdena_l;
	i_rdena_l1_r <= i_rdena_l0_r;
	i_rdena_l2_r <= i_rdena_l1_r;
	i_rdena_l3_r <= i_rdena_l2_r;
	i_rdena_l4_r <= i_rdena_l3_r;
	o_douta_vld_l <= i_rdena_l4_r;
end

always @(posedge clk_250) begin
	if(!rst_n)
		data_tmp <= 'd0;
	else if(o_douta_vld_l || o_douta_vld_h)
		data_tmp <= data_tmp + 4;
end
assign data_tmp0 = data_tmp + 1;
assign data_tmp1 = data_tmp + 2;
assign data_tmp2 = data_tmp + 3;

assign o_douta_l = {data_tmp2,data_tmp1,data_tmp0,data_tmp};
assign o_douta_h = {data_tmp2,data_tmp1,data_tmp0,data_tmp};


always @(posedge clk_250) begin
	i_rdena_h0_r <= i_rdena_h;
	i_rdena_h1_r <= i_rdena_h0_r;
	i_rdena_h2_r <= i_rdena_h1_r;
	i_rdena_h3_r <= i_rdena_h2_r;
	i_rdena_h4_r <= i_rdena_h3_r;
	o_douta_vld_h <= i_rdena_h4_r;
end
		

endmodule
