
//////////////////////////////////////////////////////////////////////////////////
// Company:     HLT
//
// Tools version	:	Vivado 2019.2
// 2021/3/5	zkj		v1.0	Initilized
//////////////////////////////////////////////////////////////////////////////////


module axi_wr (

	input               	clk				, //250M
	input               	rst_n			,

//write section	
	input [7:0]  			s_axi_awlen		,
	input [2:0]  			s_axi_awsize	,
	input [1:0]  			s_axi_awburst	,
	input        			s_axi_awlock	,
	input [3:0]  			s_axi_awcache	,
	input [2:0]  			s_axi_awprot	,
	input        			s_axi_awvalid	,
	output        			s_axi_awready	,
	input [20:0] 			s_axi_awaddr	,

	input [15 :0]  			s_axi_wstrb		,
	input        			s_axi_wlast		,
	input        			s_axi_wvalid	,
	input [127 :0]  		s_axi_wdata		,
	output        			s_axi_wready	,

	input        			s_axi_bready	,
	output [1:0]  			s_axi_bresp		,
	output  reg      		s_axi_bvalid	,

//ant1-2
	output	reg  [127:0]   	i_dina_l      	,
    output  reg            	i_wea_l       	,

    output  wire            i_rdena_l     	,
    output	reg  [14:0]    	i_addra_l     	,

	input  wire            	o_douta_vld_l 	,
    input  wire  [127:0]   	o_douta_l		,

//ant3-4
	output	reg  [127:0]   	i_dina_h      	,
    output  reg            	i_wea_h       	,

    output  wire            i_rdena_h     	,
    output	reg  [14:0]   	i_addra_h     	,

	input  wire            	o_douta_vld_h 	,
    input  wire  [127:0]   	o_douta_h		

);

assign i_rdena_l = 1'b0;
assign i_rdena_h = 1'b0;

localparam  	IDLE        	= 2'b01	,
				DATA          	= 2'b10	;

localparam  	IDLE_BIT        = 0		,
				DATA_BIT      	= 1		;

reg [1:0] 		cur_state			;
reg [1:0] 		last_state			;
reg [1:0] 		next_state			;

//reg [7:0] 		wr_total_len		;
reg 	 		low_high_sel		;

reg				wr_vld				;
reg	[127:0]		wr_data				;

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
			if(s_axi_awvalid)
				next_state = DATA;
			else
				next_state = IDLE; 
		end
		cur_state[DATA_BIT]: begin
			if(s_axi_wvalid && s_axi_wlast)
				next_state = IDLE;
			else
				next_state = DATA; 
		end
		default: next_state = IDLE;
	endcase
end

assign s_axi_awready = cur_state[IDLE_BIT];
assign s_axi_wready = cur_state[DATA_BIT];

always @(posedge clk) begin
	if(s_axi_bvalid && s_axi_bready)
		s_axi_bvalid <= 1'b0;
	else if(s_axi_bready)
		s_axi_bvalid <= 1'b1;
end
assign s_axi_bresp = 2'b0;


always @(posedge clk) begin
	if(s_axi_awvalid && cur_state[IDLE_BIT]) begin
		low_high_sel <= s_axi_awaddr[19];
//		wr_total_len <= s_axi_awlen;
	end
end


always @(posedge clk) begin
	wr_vld <= s_axi_wvalid & s_axi_wready;
	wr_data <= s_axi_wdata;
end

always @(posedge clk) begin
	i_wea_l <= wr_vld & !low_high_sel;
	i_wea_h <= wr_vld & low_high_sel;
end
always @(posedge clk) begin
	i_dina_l <= wr_data;
	i_dina_h <= wr_data;
end

always @(posedge clk) begin
	if(s_axi_awvalid && cur_state[IDLE_BIT])
		i_addra_l <= s_axi_awaddr[18:4];
	else if(i_wea_l)
		i_addra_l <= i_addra_l + 1'b1;
end
always @(posedge clk) begin
	if(s_axi_awvalid && cur_state[IDLE_BIT])
		i_addra_h <= s_axi_awaddr[18:4];
	else if(i_wea_h)
		i_addra_h <= i_addra_h + 1'b1;
end



endmodule

