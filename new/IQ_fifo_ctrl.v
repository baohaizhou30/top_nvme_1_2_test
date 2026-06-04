`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/03/31 20:43:56
// Design Name: 
// Module Name: IQ_fifo_ctrl
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module IQ_fifo_ctrl(
    input                				x4_clk				,
	input                				x4_rstn				,

//write
	input 	[31:0]						wr_test				,
	input 	[31:0]						wr_chan_sel			,

    input        	 	 	            rx_ant0_flag  		,
    input   [031:0] 			        rx_filter_data    	,
	input 								rx_vld				,
	input 	[63:0]						rx_data				,

	input 								wr_data_ren			,
	output [31:0]						wr_data_rdata		,
	output								wr_data_empty		,
	output [13:0]                       iq_fifo_rd_data_count_o,
	
	input  [31:0]                       lat_i,
    input  [31:0]                       lon_i,
    input  [31:0]                       hae_i,
    input  [31:0]                       nsat_i,
    input  [31:0]                       yyyymmdd_i,
    input  [31:0]                       hhhhmmss_i,
    input  [31:0]                       one_second_counter_i,
    input  [31:0]                       cap_freq_i,
    input  [31:0]                       time_sample_counter_i,
    input                               frame_head_ok_i
    );
    
/**********************************************************************/
/*******************************write section**************************/
/**********************************************************************/
reg            wr_stop                 ;
reg			    wr_flag				    ;
reg				wr_trigr				;
reg				wr_trigr_r				;
wire			wr_trigr_pos			;
wire			wr_trigr_pos_			;
reg				wr_pro_comp			   ;
reg [3:0]       rx_flag                ;
reg             fisrt_sample_flag       ;
reg [39:0]		wr_len = 40'h4000		;
	
reg				wr_pro_vld	= 0			;
reg	[39:0]		wr_pro_cnt				;
reg	[39:0]		wr_pro_cnt_r				;
reg [3:0]       wr_stp_cnt;
reg [39:0]		wr_total_num			;
reg [39:0]		wr_total_num_r			;
reg	[255:0]		wr_pro_data				;
	
reg				wr_buff_vld				;
reg [7:0]       wr_buff_vld_cnt         ;
reg             wr_frame_head_vld       ;
reg [255:0]     wr_frame_head_reg       ;
reg [2:0]       wr_vld_r_cnt            ;
reg [31:0]      frame_seq               ;
//reg	[63:0]		wr_info_wdata			;
reg	[71:0]		wr_info_wdata			;
reg				wr_info_wen				;
wire			wr_info_full			;

reg	[255:0]		wr_data_wdata			;
reg				wr_data_wen				;
wire			wr_data_full			;
wire			wr_data_afull			;

reg 			rx_vld_r				;
reg 	[31:0]	rx_data_r				;

always @(posedge x4_clk) begin
    if(iq_fifo_rd_data_count_o == 0) begin
        wr_flag <= 1'b1;
    end
    else begin
        wr_flag <= 1'b0;
    end
end

always @(posedge x4_clk) begin
	if(wr_chan_sel[7:0] >= 8'd2) begin
		if(wr_trigr_pos)
			rx_vld_r <= 1'b0;
		else if(rx_ant0_flag & wr_pro_vld) //Ensure that the first point is the data of ant0
			rx_vld_r <= 1'b1;
	end
	else begin
	   
		  rx_vld_r <= rx_vld;
	end
end
always @(posedge x4_clk) begin
	if(wr_chan_sel[7:0] >= 8'd2) //RX0-1-2-3
		rx_data_r <= rx_filter_data;
	else if(wr_chan_sel[7:0] == 8'd1) //ORX1
		rx_data_r <= rx_data[63:32];
	else                              //ORX0
		rx_data_r <= rx_data[31:0];
end

always @(posedge x4_clk) begin
    rx_flag[0] 	<= rx_ant0_flag     ;
	rx_flag[1] 	<= rx_flag[0]		;
	rx_flag[2] 	<= rx_flag[1]		;
	rx_flag[3] 	<= rx_flag[2]		;
end

always @(posedge x4_clk) begin
	wr_trigr 	<= wr_flag		;
	wr_trigr_r 	<= wr_trigr		;
end
assign wr_trigr_pos = !wr_trigr_r & wr_trigr	;

wire rx_flag_sel = (wr_chan_sel[2])? rx_flag[0] : ((wr_chan_sel[3])? rx_flag[1] : ((wr_chan_sel[4])? rx_flag[2] : rx_flag[3]));
wire wr_vld_r = (wr_chan_sel[7:0] > 8'd2)? rx_vld_r&rx_flag_sel : rx_vld_r;

//Logic: when capturing, wr_pro_vld is valid
always @(posedge x4_clk) begin
	if(wr_trigr_pos) begin
		wr_pro_vld <= 1'b1;
	end
	else if(wr_vld_r && (wr_pro_cnt == wr_total_num_r)) begin
		wr_pro_vld <= 1'b0;
	end 
end

//Logic:When wr_trigr_pos, wr_total_num updates
always @(posedge x4_clk) begin
    if(wr_trigr_pos) begin
        if(frame_head_ok_i) begin
            wr_total_num <= wr_len - {8'b0, wr_len[39:8]}; //{wr_len,1'b0}  ; 单位：4Byte
            wr_total_num_r<= wr_len - {8'b0, wr_len[39:8]} - 1;
		end
		else  begin
		    wr_total_num <= wr_len; //{wr_len,1'b0}  ; 单位：4Byte
            wr_total_num_r<= wr_len - 1;
		end
	end
end

wire [31:0] wr_total_frame_num = {3'b0,wr_len[39:11]};

//Logic: wr_pro_cnt update
always @(posedge x4_clk) begin
    if(wr_stop && (&wr_buff_vld_cnt[7:0]))  //when stop, set to wr_total_num_r
        wr_pro_cnt <= wr_total_num_r;
	else if(wr_vld_r && (wr_pro_cnt == wr_total_num_r)) //have cap wr_total_num_r ,finish
		wr_pro_cnt <= 0;
	else if(wr_pro_vld & wr_vld_r & fisrt_sample_flag) //when the second sample comming, increase
		wr_pro_cnt <= wr_pro_cnt + 1'b1;
	wr_pro_cnt_r <= wr_pro_cnt;
end

//for test
reg [31:0]	increa_data			    ;

//Logic:fisrt_sample_flag update
always @(posedge x4_clk) begin
	if(wr_trigr_pos)   //start capturing, reset to zero
		fisrt_sample_flag<=1'b0;
	else if(wr_pro_vld && wr_vld_r && (!fisrt_sample_flag)) //first sample comming, set to 1
        fisrt_sample_flag <= 1'b1;
end
wire wr_pro_cnt_incre = (wr_pro_cnt == wr_pro_cnt_r)? 0 : 1;

//Logic: wr_buff_vld update
always @(posedge x4_clk) begin
	wr_buff_vld <= wr_pro_vld & rx_vld_r & (&wr_pro_cnt[2:0]) & wr_pro_cnt_incre; //when required sample comming, wr_pro_cnt increase 8, valid next clk make sure rx_data_r update to wr_pro_data
end

//Logic: wr_pro_data update
always @(posedge x4_clk) begin
	if(wr_vld_r && wr_test[0])
		wr_pro_data <= {increa_data,wr_pro_data[255:32]};
	else if(wr_vld_r & wr_pro_vld) begin
//		wr_pro_data <= {rx_data_r,wr_pro_data[255:32]};
            wr_pro_data <= {wr_pro_cnt[31:0],wr_pro_data[255:32]};     //when a required sample comming, update high 32 bit
		end
end

//Logic: wr_buff_vld_cnt update
always @(posedge x4_clk) begin
    if(wr_trigr_pos)begin       //when cap trigger, wr_buff_vld_cnt reset to 255;
        wr_buff_vld_cnt <= 8'hFF;
    end
    else if((&wr_buff_vld_cnt[7:0]) & wr_vld_r & wr_pro_vld)      //when wr_buff_vld_cnt up to 255(a frame complete, 8192 Byte), wr_buff_vld_cnt reset to 0, make sure only count 255 times
        wr_buff_vld_cnt <= 0;
    else if((&wr_vld_r_cnt[2:0]) & wr_vld_r & wr_pro_vld)        //when a 32 Byte buffer write into DDR, wr_buff_vld_cnt increase
        wr_buff_vld_cnt <= wr_buff_vld_cnt+1;
end

//Logic: wr_vld_r_cnt update
always @(posedge x4_clk) begin
    if(wr_trigr_pos) wr_vld_r_cnt <= 0;        //when cap trigger, wr_vld_r_cnt reset to 0;
    else if(wr_vld_r & wr_pro_vld) wr_vld_r_cnt <= wr_vld_r_cnt +1;     //when a required sample comming and when capturing, wr_vld_r_cnt increase
end

//Logic: only valid in 1 - N-1 frame
reg frame_head_flag;
always @(posedge x4_clk) begin
    if(wr_trigr_pos)begin       //when cap trigger, wr_vld_r_cnt set to 1, enabling inserting framehead;
        frame_head_flag <= 1'b1;
    end
    else if(wr_total_frame_num == frame_seq) begin  //when last framehead have inserted, wr_vld_r_cnt reset to 0, disabling inserting framehead;
        frame_head_flag <= 1'b0;
    end
end

//Logic:frame_seq,wr_data_wen,wr_data_wdata,wr_info_wdata, wr_info_wen
always @(posedge x4_clk) begin
    if((&wr_buff_vld_cnt[7:0]) && (wr_vld_r_cnt==0) &&wr_vld_r && wr_pro_vld && frame_head_flag && (!wr_stop) && frame_head_ok_i)begin
        wr_frame_head_reg 	<= {32'h0000_0000, 32'd8160, one_second_counter_i, hhhhmmss_i, yyyymmdd_i, wr_chan_sel, frame_seq, 32'h011190EB}	;
    end
    else if((wr_buff_vld_cnt==0) && (wr_vld_r_cnt==3) &&wr_vld_r && wr_pro_vld && frame_head_flag && (!wr_stop) && frame_head_ok_i)begin
        wr_data_wen 	<= 1'b1	;
        wr_data_wdata 	<= wr_frame_head_reg	;
        frame_seq <= frame_seq + 1;
    end
    else if(wr_trigr_pos)begin
        frame_seq <= 0;
    end
    else begin
        wr_data_wen 	<= wr_buff_vld	;
        wr_data_wdata 	<= wr_pro_data	;
	end
end

always @(posedge x4_clk) begin
	if(wr_trigr_pos)
		wr_pro_comp <= 1'b0;
	else if(wr_vld_r && (wr_pro_cnt == wr_total_num_r))
		wr_pro_comp <= 1'b1;
end


blk_ic_256w_1024d_32r_f wr_data_fifo
(     
	.wr_clk         (x4_clk				),
	.rd_clk         (x4_clk				),
	.rst            (!x4_rstn           ),
	.din            (wr_data_wdata		),
	.wr_en          (wr_data_wen		),
	.rd_en          (wr_data_ren		),
	.dout           (wr_data_rdata		),
	.full           (wr_data_full		),
	.empty          (wr_data_empty		),
	.almost_full    (wr_data_afull   	),
	.rd_data_count  (iq_fifo_rd_data_count_o)
);
endmodule
