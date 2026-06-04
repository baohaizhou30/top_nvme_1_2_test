`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: RFseek
// Engineer: Bao Haizhou
// 
// Create Date: 2025/12/30 11:39:13
// Design Name: 
// Module Name: tg_ddr_wr_rd_ctrl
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

module tg_ddr_wr_rd_ctrl #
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
	input                				tx_clk				, 
	input                				tx_rstn				,
	input                				rx_clk				,
	input                				rx_rstn				,
			
	input                				aclk				, //300M
	input                				arst_n				, 	
			
	input								init_phy_complete	, //~init_calib_complete

//write

	output 	reg							wr_pro_comp			,
	input 								wr_flag				,
	input 	[31:0]						wr_addr				,
	input 	[39:0]						wr_len				,
	input 	[31:0]						wr_test				,
	input 	[31:0]						wr_chan_sel			,

    input        	 	 	            rx_ant0_flag  		,
    input   [031:0] 			        rx_filter_data    	,
	input 								rx_vld				,
	input 	[63:0]						rx_data				,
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
    //To Ten GB Eth
    output reg  [64:0]                 ten_g_tx_ddr_fifo_data_o,
    output reg                         ten_g_tx_ddr_fifo_data_valid_o,
    output                              ten_g_tx_ddr_fifo_empty_o,
    input                               ten_g_tx_ddr_fifo_rd_en_i,
    input [10:0]                        ten_g_tx_ddr_fifo_data_count_i,
    input [63:0]                        ten_g_rx_ddr_fifo_data_i,
    input                               ten_g_rx_ddr_fifo_data_valid_i,
    
    input                               tg_ddr_tx_start,
    input [31:0]                        tg_ddr_tx_len,
    input [31:0]                        tg_ddr_tx_addr,
    output reg							tg_ddr_tx_comp,
    input                               tg_ddr_rx_start,
    input [39:0]                        tg_ddr_rx_len,
    input [31:0]                        tg_ddr_rx_addr,
    output reg							tg_ddr_rx_comp,

	input 								rd_info_ren			,
	output [63:0] 						rd_info_rdata		,
	output 								rd_info_empty		,

	output								rd_data_ren			,
	input [63:0]						rd_data_rdata		,
	input								rd_data_empty		
);

/**********************************************************************/
/*******************************write section**************************/
/**********************************************************************/
reg				wr_trigr				;
reg				wr_trigr_r				;
wire			wr_trigr_pos			;

reg [3:0]       rx_flag                ;
	
reg				wr_pro_vld	= 0			;
reg	[39:0]		wr_pro_cnt				;
reg	[39:0]		wr_pro_cnt_r				;
reg [3:0]       wr_stp_cnt;
wire[39:0]		wr_total_num			;
reg	[255:0]		wr_pro_data				;
	
reg				wr_buff_vld				;

//reg	[63:0]		wr_info_wdata			;
reg	[71:0]		wr_info_wdata			;
reg				wr_info_wen				;
wire			wr_info_full			;

reg	[63:0]		wr_data_wdata			;
reg				wr_data_wen				;
wire			wr_data_full			;
wire			wr_data_afull			;

reg 			rx_vld_r				;
reg 	[31:0]	rx_data_r				;

assign wr_total_num = tg_ddr_rx_len; //{wr_len,1'b0}  ; µ¥Î»£º4Byte
assign tg_ddr_rx_comp = ~wr_pro_vld;
always @(posedge rx_clk) begin
	if((wr_pro_cnt == (wr_total_num - 1'b1)))
		wr_pro_vld <= 1'b0;
	else if(wr_trigr_pos)
		wr_pro_vld <= 1'b1;
end

always @(posedge rx_clk) begin
	if((wr_pro_cnt == (wr_total_num - 1'b1)))
		wr_pro_cnt <= 'd0;
	else if(wr_pro_vld && wr_data_wen)
		wr_pro_cnt <= wr_pro_cnt + 1'b1;
	wr_pro_cnt_r <= wr_pro_cnt;
end

always @(posedge rx_clk) begin
	wr_trigr 	<= wr_flag		;
	wr_trigr_r 	<= wr_trigr		;
end
assign wr_trigr_pos = !wr_trigr_r & wr_trigr	;

always @(posedge rx_clk) begin
	wr_data_wen 	<= ten_g_rx_ddr_fifo_data_valid_i	;
	wr_data_wdata 	<= ten_g_rx_ddr_fifo_data_i	;
	//wr_info_wdata	<= {4'b0,wr_len(28bit),wr_addr};
	wr_info_wdata	<= {tg_ddr_rx_len,tg_ddr_rx_addr};
	//wr_info_wen		<= wr_pro_vld & rx_vld_r & (wr_pro_cnt == 28'd511); //only once
	wr_info_wen		<=	wr_trigr_pos; //only once
end
/*
localparam S_IDLE=3'd1;
localparam S_FIRST=3'd2;
localparam S_DATA=3'd3;
reg [2:0] data_state;
wire time_stamp_flag=(interval_max_i!=0);
always @(posedge rx_clk or negedge rx_rstn) begin
   if(~rx_rstn) begin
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
always @(posedge rx_clk) begin
	if(wr_trigr_pos)
		wr_pro_comp <= 1'b0;
	else if((wr_pro_cnt == (wr_total_num - 1'b1)))
		wr_pro_comp <= 1'b1;
end

dist_ic_72w_16d_72r_f wr_info_fifo
(
    .wr_clk         (rx_clk				),
    .rd_clk         (aclk				),
    .rst            (!arst_n			),
    .din            (wr_info_wdata		), 
    .wr_en          (wr_info_wen		),   
    .rd_en          (wr_info_ren		),   
    .dout           (wr_info_rdata		), 
    .full           (wr_info_full		),
    .empty          (wr_info_empty		)  
);

wire [10 : 0] wr_data_count;
blk_ic_64w_2048d_64r_f wr_data_fifo
(     
	.wr_clk         (rx_clk				),
	.rd_clk         (aclk				),
	.rst            (!arst_n			),
	.din            (wr_data_wdata		),
	.wr_en          (wr_data_wen		),
	.rd_en          (wr_data_ren		),
	.dout           (wr_data_rdata		),
	.full           (wr_data_full		),
	.empty          (wr_data_empty		),
	.almost_full    (wr_data_afull   	),
	.rd_data_count  (wr_data_count      )  // output wire [10 : 0] rd_data_count
);
/*
ila_trx ddr_wr_ila
(
    .clk    (rx_clk),
    .probe0    ({
				wr_info_wdata,
				wr_pro_data[31:0],
				wr_pro_cnt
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
				wr_vld_r,
				rx_ant0_flag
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

always @(posedge tx_clk) begin
	//rd_trigr 		<= rd_flag					;
	rd_trigr 		<= tg_ddr_tx_start					;
	rd_trigr_r 		<= rd_trigr					;
	rd_trigr_pos 	<= (!rd_trigr_r) & rd_trigr	;
end

always @(posedge tx_clk) begin
	rd_info_wdata	<= {tg_ddr_tx_len, tg_ddr_tx_addr};
	rd_info_wen		<=  rd_trigr_pos;
end

/****************************************************************/
reg [31:0]			trans_num					;

localparam IDLE=4'd1, READ=4'd2, READEND=4'd3;

reg [2:0] state=IDLE;

always @(posedge tx_clk) begin
	if(!tx_rstn)
		state <= IDLE;
	else begin
        case(state)
            IDLE: begin
                if(rd_trigr_pos) begin
                    tg_ddr_tx_comp <= 0;
                    state <= READ;
                 end
            end
            READ: begin
                if(trans_num>=(tg_ddr_tx_len)) begin
                    state <= READEND;
                end
            end
            READEND: begin
                tg_ddr_tx_comp <= 1;
                state <= IDLE;
            end
            default: state <= IDLE;
        endcase
	end
end

//Counting trans Bytes
always @(posedge tx_clk) begin
	if(rd_trigr_pos)
		trans_num <= 2				; //make sure when first rd_data_ren, trans_num_cnt is 1
	else if(rd_data_ren)
		trans_num <= trans_num + 2	;
end

wire [31:0] trans_num_cnt = (trans_num > 0)? trans_num-1 : trans_num; 
//assign rd_data_ren = !rd_data_empty & rd_slot & axi_wd_wready;
assign rd_data_ren = (!rd_data_empty) & (state == READ) & ten_g_tx_ddr_fifo_rd_en_i;
assign ten_g_tx_ddr_fifo_empty_o = rd_data_empty;
assign ten_g_tx_ddr_fifo_data_valid_o = rd_data_ren;
assign ten_g_tx_ddr_fifo_data_o = {(&trans_num_cnt[10:0]) ,rd_data_rdata};
wire ten_g_tx_ddr_fifo_data_last = (&trans_num_cnt[10:0]);
//dist_ic_64w_16d_64r_f rd_info_fifo
//(
//    .wr_clk         (tx_clk				),
//    .rd_clk         (aclk				),
//    .rst            (!arst_n			),
//    .din            (rd_info_wdata		), 
//    .wr_en          (rd_info_wen		),   
//    .rd_en          (rd_info_ren		),   
//    .dout           (rd_info_rdata		), 
//    .full           (rd_info_full		),
//    .empty          (rd_info_empty		)  
//);

blk_mem_gen_tgddrinfor blk_tgddrinfor (
  .clka(tx_clk),    // input wire clka
  .wea(rd_trigr_pos),      // input wire [0 : 0] wea
  .addra(0),  // input wire [0 : 0] addra
  .dina(rd_info_wdata),    // input wire [63 : 0] dina
  .clkb(aclk),    // input wire clkb
  .addrb(0),  // input wire [0 : 0] addrb
  .doutb(rd_info_rdata)  // output wire [63 : 0] doutb
);

byt_cdc_dff
  sync_u0(
  // clock and reset
  .clk   (aclk),
  .srst  (~arst_n),
  // control signals
  .sin   (~rd_info_wen),
  .sout  (rd_info_empty),
  .sout_q());
/*
ila_trx ddr_rd_ila
(
    .clk    (tx_clk),
    .probe0    ({
				trans_num,
				trans_num_cnt,
				ten_g_tx_ddr_fifo_data_o
				}),
    .probe1    ({
				rd_data_ren,
				rd_data_empty,
				rd_pro_comp,
				tg_ddr_tx_comp,
				tg_ddr_tx_start,
				rd_trigr,
				rd_trigr_r,
				rd_trigr_pos,
				rd_info_wen,
				state,
				ten_g_tx_ddr_fifo_data_count_i,
				ten_g_tx_ddr_fifo_data_last
				})
);
*/

endmodule
