`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
//                                                                              //
//  Author: myj   myj@alinx.com                                                 //
//          ALINX(shanghai) Technology Co.,Ltd                                  //
//     WEB: http://www.alinx.cn/                                                //
//                                                                              //
//////////////////////////////////////////////////////////////////////////////////
//                                                                              //
// Copyright (c) 2019,ALINX(shanghai) Technology Co.,Ltd                        //
//                    All rights reserved                                       //
//                                                                              //
// This source file may be used and distributed without restriction provided    //
// that this copyright statement is not removed from the file and that any      //
// derivative work contains the original copyright notice and the associated    //
// disclaimer.                                                                  //
//                                                                              //
//////////////////////////////////////////////////////////////////////////////////

//================================================================================
//   Description:  udp read and write control module
//				   There are two mode in this module, one is loopback mode, when 
//				   received data from others, then send out received data; Another
//				   mode is speed mode, in this mode, send full speed data
//================================================================================
//  Revision History:
//  Date          By            Revision    Change Description
//--------------------------------------------------------------------------------
//  2019/8/27     myj          1.0         Original
//********************************************************************************/


module udp_read_write_ctrl
(

	input						rx_axis_aclk,
	input						rx_axis_areset,
	input						tx_axis_aclk,
	input						tx_axis_areset,
	output reg[7:0]             telemetry_rd_addr_o,
    input [63:0]                telemetry_din_i, 
	input	[7:0]				ten_gb_ethernet_mode_i,		//push button to switch mode
	/* udp tx axis interface */			
	output reg    [63:0]   		udp_tx_axis_tdata  ,
	output reg    [7:0]    		udp_tx_axis_tkeep  ,
	output reg             		udp_tx_axis_tvalid ,
	output reg             		udp_tx_axis_tlast  ,
	input               		udp_tx_axis_tready ,
	/* udp rx axis interface */			
	input     [63:0]    		udp_rx_axis_tdata  ,
	input     [7:0]     		udp_rx_axis_tkeep  ,
	input               		udp_rx_axis_tvalid ,
	input               		udp_rx_axis_tlast  ,
	input               		udp_rx_axis_tusr,
	////RF to ten_G
	input     [64:0]            ten_g_tx_fifo_data_i,
    input     [13:0]            ten_g_tx_fifo_data_count_i,
    input                       ten_g_tx_fifo_empty_i,
    output                      ten_g_tx_fifo_rd_en_o,
    //DDR to tenG
    input     [64:0]            ten_g_tx_ddr_fifo_data_i,
    input                       ten_g_tx_ddr_fifo_data_valid_i,
    input                       ten_g_tx_ddr_fifo_empty_i,
    input  [10:0]               ten_g_tx_ddr_fifo_data_count_i,
    output                      ten_g_tx_ddr_fifo_rd_en_o,
    input                       tg_ddr_tx_comp_itg,
    
    input     [31:0]            tx_packet_len_i,
    input                       udp_active_i,
    output reg                  telemetry_on_o
    );

wire				empty ;				//fifo empty 
reg 				fifo_rden ;			//fifo read enable
wire [73:0]			fifo_rdata ;		//fifo read data
reg [63:0]			udp_cnt ;	//udp data counter
reg [15:0]			tlm_cnt ;	//telemetry counter
reg [15:0]         ddr_wt_cnt;
/* sync fifo for udp rx  */	
/* axis_fifo  udp_axis_fifo
(
	.clk      (axis_aclk),
    .srst     (~axis_aresetn),
    .din      ({udp_rx_axis_tdata,udp_rx_axis_tkeep,udp_rx_axis_tvalid,udp_rx_axis_tlast}),
    .wr_en    (udp_rx_axis_tvalid),
    .rd_en    (fifo_rden),
    .dout     (fifo_rdata),
    .full     (),
    .empty    (empty)
); */


localparam IDLE=4'd1, TELEMETRY_PRE=4'd2, TELEMETRY_POST=4'd3,TELEMETRY=4'd4,RF_WORKING0=4'd5,RF_WORKING1=4'd6,DDR_WORKING0=4'd7,DDR_WORKING1=4'd8;

reg [3:0] state=IDLE;
/* In loopback mode, fifo not empty and tready valid, then read out data */

reg [31:0] telemetry_interval;  

//wire [31:0] vio_tlm_cnt_value;
//vio_tlm_cnt vio_tlm_cnt (
//  .clk(tx_axis_aclk),                // input wire clk
//  .probe_out0(vio_tlm_cnt_value)  // output wire [31 : 0] probe_out0
//);
localparam TELEMETRY_COUNTER_MAX=32'd156256752 - 32'd190;  //128+62=190
//wire [31:0] TELEMETRY_COUNTER_MAX = vio_tlm_cnt_value - 32'd190;

reg clear_telemetry_flag=1'b0;
 reg telemetry_flag=1'b0;
always @(posedge tx_axis_aclk) begin
    if (~tx_axis_areset) begin
        telemetry_interval<=0;
        telemetry_flag=1'b0;
    end    
    else 
	begin
		if(telemetry_interval<TELEMETRY_COUNTER_MAX && telemetry_flag==1'b0) telemetry_interval<=telemetry_interval+1;
		else begin
		   telemetry_interval<=0;
		end
		if(clear_telemetry_flag) telemetry_flag<=1'b0;
		else if(telemetry_interval>=TELEMETRY_COUNTER_MAX)	telemetry_flag<=1'b1;
	end
end  
reg [31:0] speed_test_interval;  
reg [31:0] speed_test_tx_flag;  
always @(posedge tx_axis_aclk) begin
    if (~tx_axis_areset) begin
        speed_test_interval<=0;speed_test_tx_flag<=1'b0;
    end    
    else 
	begin
		if(speed_test_interval<32'd1228800) begin speed_test_interval<=speed_test_interval+1;speed_test_tx_flag<=1'b1;end
		else begin
		   speed_test_interval<=0;speed_test_tx_flag<=1'b1;
		end
	end
end 


/* udp tx data switch in different mode */
/* UDP mode */
//bit[0]:telemtry enable
//bit[1]:loopback enable
//bit[2]:SPEED_TEST_ENABLE
//bit[3]:DATA_ENABLE
wire    telemetry_required=(ten_gb_ethernet_mode_i[0]==1'b1 && telemetry_flag==1'b1 && udp_active_i);
wire    loop_back_required=(ten_gb_ethernet_mode_i[1]==1'b1 && udp_active_i);
wire    speed_test_required=(ten_gb_ethernet_mode_i[2]==1'b1 && speed_test_tx_flag==1'b1 && udp_active_i);
wire    rf_data_tx_required=(ten_gb_ethernet_mode_i[3]==1'b1)&&(ten_g_tx_fifo_data_count_i>=tx_packet_len_i)&& udp_active_i;
wire    ddr_data_tx_required=(ten_gb_ethernet_mode_i[4]==1'b1)&&(ten_g_tx_ddr_fifo_data_count_i>=(tx_packet_len_i-1))&& udp_active_i;
//wire    ddr_data_tx_required=(ten_gb_ethernet_mode_i[4]==1'b1)&&(!ten_g_tx_ddr_fifo_empty_i)&& udp_active_i;

localparam SPEED_TEST_MODE        = 8'h02;
localparam TELEMTRY_MODE	     = 8'h04;
localparam WORKING_MODE	         = 8'h08;
reg data_tx_in_process;
assign ten_g_tx_fifo_rd_en_o = (state == RF_WORKING0);
assign ten_g_tx_ddr_fifo_rd_en_o = (state == DDR_WORKING0);
always @(posedge tx_axis_aclk ) begin
   if (~tx_axis_areset) begin
     state<=IDLE;      
     udp_tx_axis_tvalid <= 1'b0;     
     clear_telemetry_flag<=1'b0;
     tlm_cnt<=0;
     udp_cnt<=0;
     ddr_wt_cnt<=0;
	 data_tx_in_process<=1'b0;
   end  
   else begin
      case(state)
         IDLE:begin
            if(rf_data_tx_required) begin state<=RF_WORKING0;udp_cnt<=0;data_tx_in_process<=1'b1;end
            else if(ddr_data_tx_required) begin state<=DDR_WORKING0;udp_cnt<=0;data_tx_in_process<=1'b1;end
            else if(telemetry_required) begin state<=TELEMETRY_PRE;data_tx_in_process<=1'b0;end         
            else data_tx_in_process<=1'b0;
            telemetry_rd_addr_o<=0;
            udp_tx_axis_tvalid <= 1'b0;
            udp_tx_axis_tlast <=1'b0;
            udp_tx_axis_tdata <= 64'd0;
            udp_tx_axis_tkeep <= 8'd0 ;
            clear_telemetry_flag<=1'b0;  
            telemetry_on_o<=1'b0;          
         end
         TELEMETRY_PRE:begin
            telemetry_on_o<=1'b1; 
            if(tlm_cnt < 128) begin
                tlm_cnt <= tlm_cnt + 1;
            end
            else begin
                tlm_cnt <= 0;
                telemetry_rd_addr_o<=telemetry_rd_addr_o+1;
                state<=TELEMETRY;
            end
         end
         TELEMETRY:begin 
            data_tx_in_process<=1'b0;
            udp_tx_axis_tdata  <= telemetry_din_i;
            udp_tx_axis_tkeep  <= 8'hff ;
            udp_tx_axis_tvalid <= (telemetry_rd_addr_o<=8'd128);   
//            if (udp_tx_axis_tvalid & udp_tx_axis_tready)	telemetry_rd_addr_o <= telemetry_rd_addr_o + 1 ;
            if (udp_tx_axis_tready)	telemetry_rd_addr_o <= telemetry_rd_addr_o + 1 ;            
            clear_telemetry_flag<=(telemetry_rd_addr_o >= 8'd63);                         
            if (telemetry_rd_addr_o >= 8'd128) begin
                udp_tx_axis_tlast  <= 1'b1  ;                
                state<=TELEMETRY_POST;
            end    
            else begin
                udp_tx_axis_tlast  <= 1'b0;
            end     
         end  
         TELEMETRY_POST:begin
            telemetry_on_o<=1'b1; 
            udp_tx_axis_tvalid <= 1'b0;
            udp_tx_axis_tlast <=1'b0;
            udp_tx_axis_tdata <= 64'd0;
            udp_tx_axis_tkeep <= 8'd0 ;
            clear_telemetry_flag<=1'b0; 
            if(tlm_cnt < 128) begin
                tlm_cnt <= tlm_cnt + 1;
            end
            else begin
                tlm_cnt <= 0;
                state<=IDLE;
            end
         end   
         RF_WORKING0:begin  //184*8
            //yyyymmdd,hhhhmmss,counter.            
            udp_tx_axis_tkeep  <= 8'hff ;
            if(!ten_g_tx_fifo_empty_i) begin 
                udp_tx_axis_tdata<=ten_g_tx_fifo_data_i[63:0];                
                udp_tx_axis_tlast  <= ten_g_tx_fifo_data_i[64];
                udp_tx_axis_tvalid <=1'b1;                                   
                if(ten_g_tx_fifo_data_i[64] & udp_tx_axis_tvalid & udp_tx_axis_tready) begin             
                     state<=  RF_WORKING1;
                end
            end
            else begin
                udp_tx_axis_tvalid <=1'b0;
            end            
         end     
         RF_WORKING1:begin
            state<=IDLE;            
            udp_tx_axis_tvalid <=1'b0;
            udp_tx_axis_tlast  <= 1'b0;   
         end   
         DDR_WORKING0:begin  //184*8        
            udp_tx_axis_tkeep  <= 8'hff ;
            if(!ten_g_tx_ddr_fifo_empty_i) begin 
                udp_tx_axis_tdata  <={ten_g_tx_ddr_fifo_data_i[64],ten_g_tx_ddr_fifo_data_i[62:0]};                
                udp_tx_axis_tlast  <=ten_g_tx_ddr_fifo_data_i[64];
                udp_tx_axis_tvalid <=ten_g_tx_ddr_fifo_data_valid_i; 
                if(ten_g_tx_ddr_fifo_data_i[64] & udp_tx_axis_tready) begin             
                     state<=  DDR_WORKING1;
                end
            end
            else begin
                udp_tx_axis_tvalid <=1'b0;
            end        
         end
         DDR_WORKING1:begin
            if(ddr_wt_cnt < 128) begin
                ddr_wt_cnt <= ddr_wt_cnt + 1;
            end
            else begin
                ddr_wt_cnt <= 0;
                state<=IDLE;
            end;            
            udp_tx_axis_tvalid <=1'b0;
            udp_tx_axis_tlast  <= 1'b0;   
         end 
//         DDR_WORKING0:begin  //184*8        
//            udp_tx_axis_tkeep  <= 8'hff ;
//            udp_tx_axis_tdata  <=ten_g_tx_ddr_fifo_data_i[63:0];                
//            udp_tx_axis_tlast  <=ten_g_tx_ddr_fifo_data_i[64];
//            udp_tx_axis_tvalid <=ten_g_tx_ddr_fifo_data_valid_i;
//            if(tg_ddr_tx_comp_itg)begin
//                state<=IDLE;
//            end        
//         end
         default:begin
            state<=IDLE; 
             udp_tx_axis_tdata <= 64'd0;
             udp_tx_axis_tkeep <= 8'd0 ;
             udp_tx_axis_tvalid <= 1'b0 ;
             udp_tx_axis_tlast  <= 1'b0 ;
         end
      endcase
   end
end  

/*
ila2x64 ila_tg_tx_ddr (
.clk(tx_axis_aclk), // input wire clk
.probe0(udp_tx_axis_tdata), // input wire [0:0]  probe0  
.probe1({state,udp_tx_axis_tlast,udp_tx_axis_tvalid,tg_ddr_tx_comp_itg,ten_g_tx_ddr_fifo_empty_i, udp_tx_axis_tready, ten_g_tx_ddr_fifo_data_count_i, ddr_wt_cnt}) // input wire [0:0]  probe1
);
*/
endmodule
