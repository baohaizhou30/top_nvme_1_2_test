
//////////////////////////////////////////////////////////////////////////////////
// Company:     HLT
//
// Tools version	:	Vivado 2019.2
// 2021/2/21	zkj		v1.0	Initilized
//////////////////////////////////////////////////////////////////////////////////


module up_dn_sw (

	input               clk				, //122.88M
	input               rst_n			,

	input [1:0]         mode_type		, //[0]: test mode,[1]normal mode

	input [15:0]       	sw_point		,
	input [7:0]       	fb_mode			,
	input [11:0]       	orx_cal_sel		,
	input [7:0]       	rx_tx_enable	,

	input               dn_up_flag		,
	input               up_dn_flag		,

	output	reg			rx_0_en			,
	output	reg			rx_1_en			,
	output	reg			rx_2_en			,
	output	reg			rx_3_en			,

	output	reg			tx_0_en			,
	output	reg			tx_1_en			,
	output	reg			tx_2_en			,
	output	reg			tx_3_en			,

	output				orx_0_ctrl		,
	output				orx_1_ctrl		,
	output				orx_2_ctrl		,
	output				orx_3_ctrl		,

	//gpio
	output				orx_1_enable	,
	output				orx_3_enable	,
	output				orx_1_select	,
	output				orx_3_select	,

//feedback
	output              fb_ctr_0		,
	output              fb_ctr_1		,
	output              fb_ctr_2		,

//power amplifier interface
	output reg          txvon_0			,
	output reg          rxvon_0			,
	output reg          txvon_1			,
	output reg          rxvon_1			,
	output reg          txvon_2			,
	output reg          rxvon_2			,
	output reg          txvon_3			,
	output reg          rxvon_3			,
	
	output reg [9:0] 	last_state		

);

localparam		US_2			= 246	,		
				US_10			= 1228	;		


localparam  	IDLE        	= 13'b0_0000_0000_0001	,
				FREE	        = 13'b0_0000_0000_0010	,
				SW_DLY          = 13'b0_0000_0000_0100	,
				DU_STOP       	= 13'b0_0000_0000_1000	,
				SW1_TIME       	= 13'b0_0000_0001_0000	,
				UP_STAR         = 13'b0_0000_0010_0000	,
				UD_WAIT         = 13'b0_0000_0100_0000	,
				UP_STOP         = 13'b0_0000_1000_0000	,
				SW2_TIME       	= 13'b0_0001_0000_0000	,
				DU_STAR       	= 13'b0_0010_0000_0000	,
				MODE_SW       	= 13'b0_0100_0000_0000	,
				TEST	        = 13'b0_1000_0000_0000	,
				SW_WAIT	        = 13'b1_0000_0000_0000	;

localparam  	IDLE_BIT        = 0					,
				FREE_BIT        = 1					,
				SW_DLY_BIT      = 2					,
				DU_STOP_BIT     = 3					,
				SW1_TIME_BIT    = 4					,
				UP_STAR_BIT     = 5					,
				UD_WAIT_BIT     = 6					,
				UP_STOP_BIT     = 7					,
				SW2_TIME_BIT    = 8					,
				DU_STAR_BIT     = 9					,
				MODE_SW_BIT     = 10				,
				TEST_BIT        = 11				,
				SW_WAIT_BIT     = 12				;

reg [13:0] 		cur_state			;
reg [13:0] 		next_state			;

reg [15:0] 		point_cnt			;

reg [7:0] 		rx_tx_enable_r		;
reg [7:0] 		rx_tx_enable_2r		;
reg				enable_sw_flag		;
reg				orx_0_ctrl_reg		;

assign orx_0_ctrl = orx_cal_sel[0];
assign orx_1_ctrl = orx_cal_sel[1];
assign orx_2_ctrl = orx_cal_sel[2];
assign orx_3_ctrl = orx_cal_sel[3];

//assign orx_1_enable = orx_cal_sel[0];
//assign orx_1_select = orx_cal_sel[1];
//assign orx_3_enable = orx_cal_sel[2];
//assign orx_3_select = orx_cal_sel[3];

assign orx_1_enable = orx_cal_sel[4];
assign orx_1_select = orx_cal_sel[5];
assign orx_3_enable = orx_cal_sel[6];
assign orx_3_select = orx_cal_sel[7];

assign fb_ctr_0 = fb_mode[1];
assign fb_ctr_1 = fb_mode[0];
assign fb_ctr_2 = fb_mode[4];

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
			if(mode_type[1])
				next_state = FREE;
			else if(mode_type[0])
				next_state = TEST;
			else
				next_state = IDLE; 
		end
		cur_state[FREE_BIT]: begin
			if(dn_up_flag)
				next_state = SW_DLY;
			else
				next_state = FREE; 
		end
		cur_state[SW_DLY_BIT]: begin
			if(point_cnt == US_2)
				next_state = DU_STOP;
			else
				next_state = SW_DLY; 
		end
		cur_state[DU_STOP_BIT]: begin
			next_state = SW1_TIME; 
		end
		cur_state[SW1_TIME_BIT]: begin
			if(point_cnt == US_10)
				next_state = UP_STAR;
			else
				next_state = SW1_TIME; 
		end
		cur_state[UP_STAR_BIT]: begin
			next_state = UD_WAIT; 
		end
		cur_state[UD_WAIT_BIT]: begin
			if(up_dn_flag)
				next_state = UP_STOP;
			else
				next_state = UD_WAIT; 
		end
		cur_state[UP_STOP_BIT]: begin
			next_state = SW2_TIME; 
		end
		cur_state[SW2_TIME_BIT]: begin
			if(point_cnt == sw_point)
				next_state = DU_STAR;
			else
				next_state = SW2_TIME; 
		end
		cur_state[DU_STAR_BIT]: begin
			if(mode_type[1])
				next_state = FREE;
			else
				next_state = MODE_SW;
		end
		cur_state[MODE_SW_BIT]: begin //avoid tx_0_en/txvon_0 switching too fast
			if(point_cnt == US_10)
				next_state = SW_WAIT;
			else
				next_state = MODE_SW;
		end
		
		cur_state[TEST_BIT]: begin
			if(!mode_type[0] || enable_sw_flag)
				next_state = SW_WAIT;
			else
				next_state = TEST;
		end
		cur_state[SW_WAIT_BIT]: begin
			if(point_cnt == US_10)
				next_state = IDLE;
			else
				next_state = SW_WAIT;
		end
		default: next_state = IDLE;
	endcase
end

always @(posedge clk) begin
	rx_tx_enable_r <= rx_tx_enable;
	rx_tx_enable_2r <= rx_tx_enable_r;
end
always @(posedge clk) begin
	if(|(rx_tx_enable_2r ^ rx_tx_enable_r))
		enable_sw_flag <= 1'b1;
	else
		enable_sw_flag <= 1'b0;
end

always @(posedge clk) begin
	if(cur_state[SW_DLY_BIT] || cur_state[SW1_TIME_BIT] || cur_state[SW2_TIME_BIT] || cur_state[SW_WAIT_BIT] || cur_state[MODE_SW_BIT])
		point_cnt <= point_cnt + 1'b1;
	else
		point_cnt <= 'd0;
end

always @(posedge clk) begin
	case(1'b1)
		cur_state[IDLE_BIT],cur_state[SW_WAIT_BIT]: begin
			tx_0_en	<= 1'b0;
			tx_1_en <= 1'b0;
			tx_2_en <= 1'b0;
			tx_3_en <= 1'b0;

			txvon_0 <= 1'b0;
			txvon_1 <= 1'b0;
			txvon_2 <= 1'b0;
			txvon_3 <= 1'b0;

			rx_0_en	<= 1'b0;
			rx_1_en <= 1'b0;
			rx_2_en <= 1'b0;
			rx_3_en <= 1'b0;

			rxvon_0 <= 1'b0;
			rxvon_1 <= 1'b0;
			rxvon_2 <= 1'b0;
			rxvon_3 <= 1'b0;
			
			orx_0_ctrl_reg <= 1'b0;
		end
		cur_state[FREE_BIT],cur_state[SW_DLY_BIT]: begin
			tx_0_en	<= rx_tx_enable[0];
			tx_1_en <= rx_tx_enable[1];
			tx_2_en <= rx_tx_enable[2];
			tx_3_en <= rx_tx_enable[3];

			txvon_0 <= rx_tx_enable[0];
			txvon_1 <= rx_tx_enable[1];
			txvon_2 <= rx_tx_enable[2];
			txvon_3 <= rx_tx_enable[3];

			rx_0_en	<= 1'b0;
			rx_1_en <= 1'b0;
			rx_2_en <= 1'b0;
			rx_3_en <= 1'b0;

			rxvon_0 <= 1'b0;
			rxvon_1 <= 1'b0;
			rxvon_2 <= 1'b0;
			rxvon_3 <= 1'b0;
			
			orx_0_ctrl_reg <= 1'b1;
		end
		cur_state[DU_STOP_BIT],cur_state[SW1_TIME_BIT]: begin
			tx_0_en	<= 1'b0;
			tx_1_en <= 1'b0;
			tx_2_en <= 1'b0;
			tx_3_en <= 1'b0;

			txvon_0 <= 1'b0;
			txvon_1 <= 1'b0;
			txvon_2 <= 1'b0;
			txvon_3 <= 1'b0;
		end
		cur_state[UP_STAR_BIT],cur_state[UD_WAIT_BIT]: begin
			rx_0_en	<= rx_tx_enable[4];
			rx_1_en <= rx_tx_enable[5];
			rx_2_en <= rx_tx_enable[6];
			rx_3_en <= rx_tx_enable[7];

			rxvon_0 <= rx_tx_enable[4];
			rxvon_1 <= rx_tx_enable[5];
			rxvon_2 <= rx_tx_enable[6];
			rxvon_3 <= rx_tx_enable[7];
			
			orx_0_ctrl_reg <= 1'b0;
		end
		cur_state[UP_STOP_BIT],cur_state[SW2_TIME_BIT]: begin
			rx_0_en	<= 1'b0;
			rx_1_en <= 1'b0;
			rx_2_en <= 1'b0;
			rx_3_en <= 1'b0;

			rxvon_0 <= 1'b0;
			rxvon_1 <= 1'b0;
			rxvon_2 <= 1'b0;
			rxvon_3 <= 1'b0;
		end 
		cur_state[DU_STAR_BIT],cur_state[MODE_SW_BIT]: begin
			tx_0_en	<= rx_tx_enable[0];
			tx_1_en <= rx_tx_enable[1];
			tx_2_en <= rx_tx_enable[2];
			tx_3_en <= rx_tx_enable[3];

			txvon_0 <= rx_tx_enable[0];
			txvon_1 <= rx_tx_enable[1];
			txvon_2 <= rx_tx_enable[2];
			txvon_3 <= rx_tx_enable[3];
			
			orx_0_ctrl_reg <= 1'b1;
		end
		
		cur_state[TEST_BIT]: begin
			tx_0_en	<= rx_tx_enable[0];
			tx_1_en <= rx_tx_enable[1];
			tx_2_en <= rx_tx_enable[2];
			tx_3_en <= rx_tx_enable[3];

			txvon_0 <= rx_tx_enable[0];
			txvon_1 <= rx_tx_enable[1];
			txvon_2 <= rx_tx_enable[2];
			txvon_3 <= rx_tx_enable[3];

			rx_0_en	<= rx_tx_enable[4];
			rx_1_en <= rx_tx_enable[5];
			rx_2_en <= rx_tx_enable[6];
			rx_3_en <= rx_tx_enable[7];

			rxvon_0 <= rx_tx_enable[4];
			rxvon_1 <= rx_tx_enable[5];
			rxvon_2 <= rx_tx_enable[6];
			rxvon_3 <= rx_tx_enable[7];
			
			//orx_0_ctrl_reg <= |rx_tx_enable[3:0] ? 1'b1 : 1'b0;
		end
		default: begin
			tx_0_en	<= tx_0_en;
			tx_1_en <= tx_1_en;
			tx_2_en <= tx_2_en;
			tx_3_en <= tx_3_en;

			txvon_0 <= txvon_0;
			txvon_1 <= txvon_1;
			txvon_2 <= txvon_2;
			txvon_3 <= txvon_3;

			rx_0_en	<= rx_0_en;
			rx_1_en <= rx_1_en;
			rx_2_en <= rx_2_en;
			rx_3_en <= rx_3_en;

			rxvon_0 <= rxvon_0;
			rxvon_1 <= rxvon_1;
			rxvon_2 <= rxvon_2;
			rxvon_3 <= rxvon_3;

			orx_0_ctrl_reg <= orx_0_ctrl_reg;
		end
	endcase
end


endmodule

