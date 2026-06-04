`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/04/12 19:51:44
// Design Name: 
// Module Name: time_match_sample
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


module time_match_sample(
    input clk,rst,
    input [31:0] utcymd_match_i,
    input [31:0] utcymd_i,
    input [31:0] utchms_match_i,
    input [31:0] utchms_i,
    output reg 	 wr_flag_time_sample_o,
    output reg [31:0]   wr_addr_time_sample_o,
    output [31:0] time_sample_round_counter_o,
    input [27:0]   wr_len_i, //how many bytes to sample in a period
    input posedge_rfpps_i,
    input [31:0] time_sample_interval_i, //period in clk4x
    input [31:0] one_second_counter_i,   //from GNSS.
    input time_sample_valid_i,// poseedge enable this module to work, zero resets the module.
    input time_sample_rst_i,
    input pps_sync_required_i    
    );
bit [31:0] interval_counter;
bit [31:0] utcymd_match;
bit [31:0] utchms_match;
typedef enum bit[2:0] {IDLE=1, WAIT_FOR_BEGIN=2,DATA_CAP=3,WAIT_CAP_START=4,WAIT_PPS=5} state_s;
state_s state=IDLE;
bit [31:0] time_sample_round_counter;
assign time_sample_round_counter_o=time_sample_round_counter;
wire interval_finish=(interval_counter>=time_sample_interval_i);
wire start_cap=(interval_counter==0);
bit [31:0] remain_counter;
bit [2:0] time_sample_valid_d;
always_ff @(posedge clk or posedge rst) begin
    if(rst) begin
       time_sample_valid_d<=3'd0;
    end
    else begin
       time_sample_valid_d<={time_sample_valid_d[1:0],time_sample_valid_i};
    end
end    
wire strobe_sampling=(time_sample_valid_d[2]==1'b0)&&(time_sample_valid_d[1]==1'b1);
wire disable_fsm=(time_sample_valid_d[0]==1'b0);
/*
always_ff @(posedge clk or posedge rst) begin
    if(rst) begin
        interval_counter<=0;
        remain_counter<=491520000;
    end
    else begin      
       if(one_second_counter_i==0) begin interval_counter<=0; remain_counter<=491520000;end
       else if((interval_counter>=time_sample_interval_i) && (remain_counter>=time_sample_interval_i)) interval_counter<=0;
       else begin 
           interval_counter<=interval_counter+1;
           remain_counter<=remain_counter-1;
       end
    end
end  
*/ 
always_ff @(posedge clk or posedge rst) begin
    if(rst) begin
        interval_counter<=0;
    end
    else begin 
        if(time_sample_rst_i) interval_counter<=0;
        else begin
            if((interval_counter>=time_sample_interval_i)) interval_counter<=0;
           else begin 
               interval_counter<=interval_counter+1;
           end
        end
    end
end    
always_ff @(posedge clk or posedge rst) begin
    if(rst) begin
        wr_flag_time_sample_o<=0;   
        time_sample_round_counter<=0;
        state<=IDLE;
        utcymd_match<=0;
        utchms_match<=0;
    end
    else begin
        case(state)
        IDLE:begin
           if(strobe_sampling) begin
               state<=WAIT_FOR_BEGIN;
               utcymd_match <= utcymd_match_i;
               utchms_match <= utchms_match_i;
               time_sample_round_counter<=0;      
            end
             wr_flag_time_sample_o <= 0;
         end
         WAIT_FOR_BEGIN:begin
             if(disable_fsm) state<=IDLE;
             else if(utcymd_match_i==0 && utchms_match_i==0) begin 
                      state<=pps_sync_required_i?WAIT_PPS:WAIT_CAP_START;
             end
             else if(utcymd_i==utcymd_match && utchms_i==utchms_match) begin
                state<=WAIT_CAP_START;
             end
             wr_flag_time_sample_o <= 0;
         end
         WAIT_PPS:begin
            if(disable_fsm) state<=IDLE;
            else if(posedge_rfpps_i) state<=DATA_CAP;
         end
         WAIT_CAP_START:begin
             if(disable_fsm) state<=IDLE;
             else if(start_cap) begin
                   state<=DATA_CAP;
             end
             wr_flag_time_sample_o <= 0;
         end
         DATA_CAP:begin
              wr_flag_time_sample_o <= 1;             
              if(disable_fsm) state<=IDLE; 
              else state<=WAIT_CAP_START;
              time_sample_round_counter<=time_sample_round_counter+1; 
         end            
         default:begin  
             state<=IDLE; 
             wr_flag_time_sample_o<=0; 
         end
     endcase
     end
end 
/*
ila12x32 ila_time_match_sample(
    .clk(clk), // input wire clk
	.probe0(utcymd_match_i), // input wire [31:0]  probe0  
	.probe1(utcymd_i), // input wire [31:0]  probe1 
	.probe2(utchms_match_i), // input wire [31:0]  probe2 
	.probe3(utchms_i), // input wire [31:0]  probe3 
	.probe4(time_sample_round_counter), // input wire [31:0]  probe4 
	.probe5({wr_len_i, posedge_rfpps_i,wr_flag_time_sample_o, time_sample_strobe_i, state, pps_sync_required_i}), // input wire [31:0]  probe5 
	.probe6(time_sample_interval_i), // input wire [31:0]  probe6 
	.probe7(one_second_counter_i), // input wire [31:0]  probe7 
	.probe8(time_sample_total_rounds_i), // input wire [31:0]  probe8 
	.probe9(interval_counter), // input wire [31:0]  probe9 
	.probe10(utcymd_match), // input wire [31:0]  probe10 
	.probe11(utchms_match) // input wire [31:0]  probe11
);
*/
endmodule
