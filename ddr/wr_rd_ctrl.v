

module wr_rd_ctrl #
(
	parameter 					CTL_SIG_CMD       		= 1,	//01:incr
	parameter 					CTL_SIG_WIDTH       	= 4,	//Control signal width,bytess in transfer,
																//'b100   16
																//'b101   32
																//'b110   64
																//'b111   128

	parameter 					C_AXI_ID_WIDTH       	= 6,
    parameter 					C_AXI_ADDR_WIDTH     	= 49,
    parameter 					C_AXI_DATA_WIDTH     	= 128
)
(
	input                				x2_clk				, //245.76M
	input                				x2_rstn				,
	input                				x4_clk				,
	input                				x4_rstn				,
			
	input                				aclk				, //300M
	input                				arst_n				, 	
			
	input								init_phy_complete	, //~init_calib_complete

//write

	output 	reg							wr_pro_comp			,
	input 								wr_flag				,
	input                               wr_stop             , //host stop cmd
	input 	[31:0]						wr_addr				,
	input 	[39:0]						wr_len				,
	input 	[31:0]						wr_test				,
	input 	[31:0]						wr_chan_sel			,

    input        	 	 	            rx_ant0_flag  		,
    input   [031:0] 			        rx_filter_data    	,
	input 								rx_vld				,
	input 	[63:0]						rx_data				,
	input 								rx_vld_5_8			,
	input 	[63:0]						rx_data_5_8			,
	input 								rx_vld_1_2			,
	input 	[63:0]						rx_data_1_2			,
	input 								ps_rf_en			,
	input 	[31:0]						ps_rf_data		    ,

	input								wr_info_ren			,
	//output [63:0]						wr_info_rdata		,
	output [71:0]						wr_info_rdata		,
	output								wr_info_empty		,

	input 								wr_data_ren			,
	output [255:0]						wr_data_rdata		,
	output								wr_data_empty		,

//read	

	output reg							rd_pro_comp			,					
	input 								rd_flag				,
	input 	[31:0]						rd_addr				,
	input 	[27:0]						rd_len				,
	input 	[31:0]						ps_trans_addr		,

	input 								rd_info_ren			,
	output [63:0] 						rd_info_rdata		,
	output 								rd_info_empty		,

	output								rd_data_ren			,
	input [255:0]						rd_data_rdata		,
	input								rd_data_empty		,
	
	// AXI write address channel signals
   input                            	axi_wready			, 
   output 	  [C_AXI_ID_WIDTH-1:0]  	axi_wid				, 
   output reg [C_AXI_ADDR_WIDTH-1:0] 	axi_waddr			, 
   output reg [7:0]                    	axi_wlen			, 
   output [2:0]                        	axi_wsize			, 
   output [1:0]                        	axi_wburst			, 
   output [1:0]                        	axi_wlock			, 
   output [3:0]                        	axi_wcache			, 
   output [3:0]                        	axi_wqos			, 
   output 	                        	axi_wuser			, 
   output [2:0]                        	axi_wprot			, 
   output                           	axi_wvalid			, 

// AXI write data channel signals
   input                               	axi_wd_wready		,
   output [C_AXI_DATA_WIDTH-1:0]    	axi_wd_data			, 
   output [C_AXI_DATA_WIDTH/8-1:0]     	axi_wd_strb			, 
   output                            	axi_wd_last			, 
   output                            	axi_wd_valid		, 

// AXI write response channel signals
   input  [C_AXI_ID_WIDTH-1:0]         	axi_wd_bid			, 
   input  [1:0]                        	axi_wd_bresp		, 
   input                               	axi_wd_bvalid		,
   output                           	axi_wd_bready ,
   
   input [31:0] lat_i,
   input [31:0] lon_i,
   input [31:0] hae_i,
   input [31:0] nsat_i,
   input [31:0] yyyymmdd_i,
   input [31:0] hhhhmmss_i,
   input [31:0] one_second_counter_i,
   input [31:0] cap_freq_i,
   input [31:0] interval_max_i,
   input [31:0] time_sample_counter_i,
   input  [1:0] decim_set_ok_i,
   input  nvme_test_mode_i
);

/**********************************************************************/
/*******************************write section**************************/
/**********************************************************************/
reg				wr_trigr				;
reg				wr_trigr_r				;
wire			wr_trigr_pos			;
wire			wr_trigr_pos_			;

reg [3:0]       rx_flag                ;
reg             fisrt_sample_flag       ;
	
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
reg [31:0]      wr_chan                 ;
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
	if(wr_chan_sel[7:0] >= 8'd2) begin
		if(wr_trigr_pos)
			rx_vld_r <= 1'b0;
		else if(rx_ant0_flag & wr_pro_vld) //Ensure that the first point is the data of ant0
			rx_vld_r <= 1'b1;
		wr_chan  <= wr_chan_sel;
	end
	else begin
	      wr_chan  <= wr_chan_sel+1;
		  rx_vld_r <= (decim_set_ok_i[0]) ? rx_vld_5_8 : ((decim_set_ok_i[1]) ? rx_vld_1_2 : rx_vld);
	end
end
always @(posedge x4_clk) begin
	if(wr_chan_sel[31])
	    rx_data_r <= ps_rf_data;
	else if(wr_chan_sel[7:0] >= 8'd2) //RX0-1-2-3
		rx_data_r <= rx_filter_data;
	else if(wr_chan_sel[7:0] == 8'd1) //ORX1
		rx_data_r <= (decim_set_ok_i[0]) ? rx_data_5_8[63:32] : ((decim_set_ok_i[1]) ? rx_data_1_2[63:32] : rx_data[63:32]);
	else                              //ORX0
		rx_data_r <= (decim_set_ok_i[0]) ? rx_data_5_8[31:0] : ((decim_set_ok_i[1]) ? rx_data_1_2[31:0] : rx_data[31:0]);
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
        wr_total_num <= wr_len - {8'b0, wr_len[39:8]}; //{wr_len,1'b0}  ; ��λ��4Byte
        wr_total_num_r<= wr_len - {8'b0, wr_len[39:8]} - 1;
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
wire time_stamp_flag=(interval_max_i!=0);
wire wr_pro_cnt_incre = (wr_pro_cnt == wr_pro_cnt_r)? 0 : 1;

//Logic: wr_buff_vld update
always @(posedge x4_clk) begin
	//wr_buff_vld <= wr_pro_vld & rx_vld_r & (&wr_pro_cnt[2:0]) & wr_pro_cnt_incre; //when required sample comming, wr_pro_cnt increase 8, valid next clk make sure rx_data_r update to wr_pro_data
    wr_buff_vld <= wr_pro_vld & (&wr_pro_cnt[2:0]) & wr_pro_cnt_incre;
end

//Logic: wr_pro_data update
always @(posedge x4_clk) begin
	if(wr_vld_r && wr_test[0])
		wr_pro_data <= {increa_data,wr_pro_data[255:32]};
	else if(wr_vld_r & wr_pro_vld) begin
	    if(nvme_test_mode_i) wr_pro_data <= {wr_pro_cnt[31:0],wr_pro_data[255:32]};
		else    wr_pro_data <= {rx_data_r,wr_pro_data[255:32]};
//            wr_pro_data <= {wr_pro_cnt[31:0],wr_pro_data[255:32]};     //when a required sample comming, update high 32 bit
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
    if((&wr_buff_vld_cnt[7:0]) && (wr_vld_r_cnt==0) &&wr_vld_r && wr_pro_vld && frame_head_flag && (!wr_stop))begin
        wr_frame_head_reg 	<= {32'h0000_0000, 32'd8160, one_second_counter_i, hhhhmmss_i, yyyymmdd_i, wr_chan, frame_seq, 32'h011190EB}	;
        wr_data_wen 	<= wr_buff_vld	;
        wr_data_wdata 	<= wr_pro_data	;
    end
    else if((wr_buff_vld_cnt==0) && (wr_vld_r_cnt==3) &&wr_vld_r && wr_pro_vld && frame_head_flag && (!wr_stop))begin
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
	
	
	//wr_info_wdata	<= {4'b0,wr_len(28bit),wr_addr};
	wr_info_wdata	<= {(wr_len),wr_addr};
	//wr_info_wen		<= wr_pro_vld & rx_vld_r & (wr_pro_cnt == 28'd511); //only once
	wr_info_wen		<=	wr_trigr_pos; //only once
end
/*
localparam S_IDLE=3'd1;
localparam S_FIRST=3'd2;
localparam S_DATA=3'd3;
reg [2:0] data_state;
wire time_stamp_flag=(interval_max_i!=0);
always @(posedge x4_clk or negedge x4_rstn) begin
   if(~x4_rstn) begin
     data_state<=S_IDLE;
   end
   else begin
      case(data_state)
      S_IDLE:begin         
         if(wr_trigr_pos) data_state<=time_stamp_flag?S_FIRST:S_DATA;
      end
      S_FIRST:begin
         if(wr_buff_vld) data_state<=S_DATA;
         wr_data_wdata 	<= {cap_freq_i,one_second_counter_i,clk_counter_i,hhhhmmss_i,yyyymmdd_i,hae_i,lon_i,32'h011190EB};
      end
      S_DATA:begin
         if(!wr_pro_vld) data_state<=S_IDLE;
         wr_data_wdata 	<= wr_pro_data	;
      end
      default:begin
          data_state<=S_IDLE;
      end
      endcase
   end
	wr_data_wen 	<= wr_buff_vld	;		
	wr_info_wdata	<= {4'b0,wr_len,wr_addr};	
	wr_info_wen		<=	wr_trigr_pos; //only once
end
*/
always @(posedge x4_clk) begin
	if(wr_trigr_pos)
		wr_pro_comp <= 1'b0;
	else if(wr_vld_r && (wr_pro_cnt == wr_total_num_r))
		wr_pro_comp <= 1'b1;
end

dist_ic_72w_16d_72r_f wr_info_fifo
(
    .wr_clk         (x4_clk				),
    .rd_clk         (aclk				),
    .rst            ((!arst_n)&wr_stop	),
    .din            (wr_info_wdata		), 
    .wr_en          (wr_info_wen		),   
    .rd_en          (wr_info_ren		),   
    .dout           (wr_info_rdata		), 
    .full           (wr_info_full		),
    .empty          (wr_info_empty		)  
);

blk_ic_256w_256d_128r_f wr_data_fifo
(     
	.wr_clk         (x4_clk				),
	.rd_clk         (aclk				),
	.rst            (!arst_n            ),
	.din            (wr_data_wdata		),
	.wr_en          (wr_data_wen		),
	.rd_en          (wr_data_ren		),
	.dout           (wr_data_rdata		),
	.full           (wr_data_full		),
	.empty          (wr_data_empty		),
	.almost_full    (wr_data_afull   	)
);
/*
ila_trx ddr_wr_ila
(
    .clk    (x4_clk),
    .probe0    ({
				wr_data_wdata[31:0],
				wr_pro_data[31:0],
				wr_pro_cnt,
				frame_seq,
				wr_total_frame_num
				}),
    .probe1    ({wr_trigr_pos,
                 wr_flag,
                 wr_trigr,
                 wr_trigr_r,
				wr_data_wen,
				wr_buff_vld,
				wr_info_wen,
				wr_pro_comp,
				wr_pro_vld,
				wr_data_full,
				rx_vld_r,
				rx_vld_5_8,
				wr_vld_r,
				rx_ant0_flag,
				wr_buff_vld_cnt,
				wr_vld_r_cnt,
				rx_flag_sel,
				fisrt_sample_flag,
				wr_stop,
				frame_head_flag,
				wr_pro_cnt_incre,
				decim_set_ok_i,
				wr_chan_sel[7:0],
				rx_vld
				})
);
*/
/**********************************************************************/
/*******************************read section**************************/
/**********************************************************************/
reg				rd_trigr				;
reg				rd_trigr_r				;
reg				rd_trigr_pos			;

reg	[63:0]		rd_info_wdata			;
reg				rd_info_wen				;
wire			rd_info_full			;

always @(posedge x2_clk) begin
	rd_trigr 		<= rd_flag					;
	rd_trigr_r 		<= rd_trigr					;
	rd_trigr_pos 	<= !rd_trigr_r & rd_trigr	;
end

always @(posedge x2_clk) begin
	rd_info_wdata	<= {4'b0,rd_len,rd_addr};
	rd_info_wen		<= rd_trigr_pos;
end

/****************************************************************/
reg [7:0]			trans_num					;

reg					rd_slot	 			= 0		;
reg [38:0]			total_wlen					;	

localparam 	   		AXI_WIDLE    	 = 5'b00001	,
					AXI_WAIT	   	 = 5'b00010	,
					AXI_WDADDR   	 = 5'b00100	,
					AXI_WDATA     	 = 5'b01000	,
					AXI_WRESP     	 = 5'b10000	;

localparam 			WIDLE_BIT    	 = 0		,
					WAIT_BIT    	 = 1		,
					WADDR_BIT    	 = 2		,
					WDATA_BIT     	 = 3		,
					WRESP_BIT     	 = 4		;

reg [4:0] 			cur_state			;
reg [4:0] 			next_state			;


always @(posedge x2_clk) begin
	if(!x2_rstn)
		cur_state <= AXI_WIDLE;
	else
		cur_state <= next_state;
end
always @(*) begin
	case(1'b1)
		cur_state[WIDLE_BIT]: begin
			if(rd_trigr_pos)
				next_state = AXI_WAIT ;
			else
				next_state = AXI_WIDLE;
		end
		cur_state[WAIT_BIT]: begin
			if(!rd_data_empty)
				next_state = AXI_WDADDR ;
			else
				next_state = AXI_WAIT;
		end
		cur_state[WADDR_BIT]: begin
			if(axi_wready)
				next_state = AXI_WDATA;
			else
				next_state = AXI_WDADDR;
		end
		cur_state[WDATA_BIT]: begin
			if(axi_wd_wready && axi_wd_last)
				next_state = AXI_WRESP;
			else
				next_state = AXI_WDATA;
		end
		cur_state[WRESP_BIT]: begin
			if(axi_wd_bvalid && (total_wlen > 9'd256))
				next_state = AXI_WDADDR;
			else if(axi_wd_bvalid)
				next_state = AXI_WIDLE;
			else
				next_state = AXI_WRESP;
		end
		default: next_state = AXI_WIDLE;
	endcase
end


//step1
always @(posedge x2_clk) begin
	if(rd_info_wen)
		axi_waddr <= ps_trans_addr			;
	else if(axi_wd_bvalid && axi_wd_bready)
		axi_waddr <= axi_waddr + 16'h1000	;
end
assign axi_wvalid = cur_state[WADDR_BIT];

assign axi_wid = 6'd0;
assign axi_wsize = CTL_SIG_WIDTH;
assign axi_wburst = CTL_SIG_CMD; //2'b01,INCR

always @(posedge x2_clk) begin
	if(rd_trigr_pos)
		total_wlen <= rd_len[27:1];
	else if(cur_state[WRESP_BIT] && next_state[WADDR_BIT])
		total_wlen <= total_wlen - 9'd256; //256*16=4K
end
always @(posedge x2_clk) begin
	if(total_wlen < 9'd256)
		axi_wlen <= total_wlen[7:0] - 1'b1;
	else
		axi_wlen <= 8'd255;
end


assign axi_wlock = 2'b0;
assign axi_wcache = 4'b0;
assign axi_wprot = 3'b0;
assign axi_wqos = 4'b0;
assign axi_wuser = 1'b0;

//step2
always @(posedge x2_clk) begin
	if(rd_trigr_pos)
		trans_num <= 'd0				;
	else if(axi_wd_valid && axi_wd_wready)
		trans_num <= trans_num + 1	;
end

assign rd_data_ren = !rd_data_empty & rd_slot & axi_wd_wready;
always @(posedge x2_clk) begin
	if(!x2_rstn)
		rd_slot <= 1'b0;
	else if(axi_wd_valid && axi_wd_wready)
		rd_slot <= !rd_slot;
end

assign axi_wd_strb = 16'hffff;
assign axi_wd_data = rd_slot ? rd_data_rdata[255:128] : rd_data_rdata[127:0];
assign axi_wd_valid = cur_state[WDATA_BIT] & !rd_data_empty;
assign axi_wd_last = (trans_num >= axi_wlen);


//step3
//always @(posedge x2_clk) begin
//	if(axi_wd_bvalid && axi_wd_bready)
//		axi_wd_bready <= 1'b0;
//	else if(cur_state[WRESP_BIT])
//		axi_wd_bready <= 1'b1;
//end
assign axi_wd_bready = cur_state[WRESP_BIT];
always @(posedge x2_clk) begin
	if(rd_trigr_pos)
		rd_pro_comp <= 1'b0;
	else if(cur_state[WRESP_BIT] && next_state[WIDLE_BIT])
		rd_pro_comp <= 1'b1;
end
dist_ic_64w_16d_64r_f rd_info_fifo
(
    .wr_clk         (x2_clk				),
    .rd_clk         (aclk				),
    .rst            (!arst_n			),
    .din            (rd_info_wdata		), 
    .wr_en          (rd_info_wen		),   
    .rd_en          (rd_info_ren		),   
    .dout           (rd_info_rdata		), 
    .full           (rd_info_full		),
    .empty          (rd_info_empty		)  
);
///*
ila_trx ddr_rd_ila
(
    .clk    (x2_clk),
    .probe0    ({
				total_wlen,
				trans_num,
				axi_waddr,
				axi_wd_data[31:0]
				}),
    .probe1    ({
				axi_wvalid,
				axi_wready,
				rd_data_ren,
				rd_slot,
				rd_trigr_pos,
				cur_state			,
                next_state			,
				rd_data_empty,
				rd_pro_comp,
				axi_wd_valid,
				axi_wd_wready,
				axi_wd_last,
				axi_wd_bready,
				axi_wd_bvalid,
				axi_wd_bresp
				})
);
//*/

endmodule


