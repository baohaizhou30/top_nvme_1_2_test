`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/01/10 11:11:55
// Design Name: 
// Module Name: add_time_stamp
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


module add_time_stamp(
   input clk,rstn,
   input [31:0] interval_max_i,
   input rx_valid_i,
   input [31:0] rx_data_i,   
   output [31:0] rx_data_o,
   output rx_valid_o,
   input [31:0] lat_i,
   input [31:0] lon_i,
   input [31:0] hae_i,
   input [31:0] nsat_i,
   input [31:0] yyyymmdd_i,
   input [31:0] hhhhmmss_i,
   input [31:0] clk_counter_i,
   input [31:0] one_second_counter_i,
   input [31:0] cap_freq_i
    );
assign rx_valid_o=rx_valid_i;
typedef enum bit[3:0] {IDLE=4'd1, HEAD=4'd2, SEQ=4'd3, POS_LAT=4'd4, POS_LON=4'd5, POS_HAE=4'd6, POS_NSAT=4'd7, YY=4'd8, HH=4'd9, INT_VAL=4'd10, FREQ=4'd11, WAIT1=4'd12, WAIT_NEXT=4'd13, CLK_CNT=4'd14} state_s;
state_s state=IDLE;
bit [31:0] interval_counter;
bit stamp_valid;
bit [31:0] stamp;
bit [31:0] seq_counter=0;
bit [31:0] rx_data_ts0;
bit [31:0] rx_data_ts1;
bit [31:0] rx_data_ts2;
bit [31:0] rx_data_ts3;
assign rx_data_o=rx_data_ts3;
bit [31:0] stamp_d1;
bit [31:0] stamp_d2;
bit stamp_valid_d1;
bit stamp_valid_d2;
always@(posedge clk) begin
   stamp_d2<=stamp_d1;
   stamp_d1<=stamp;
   stamp_valid_d2<=stamp_valid_d1;
   stamp_valid_d1<=stamp_valid;
end
always@(posedge clk) begin
  if(stamp_valid_d2) rx_data_ts3<=stamp_d2;
  else rx_data_ts3<=rx_data_ts2;
  rx_data_ts2<=rx_data_ts1;
  rx_data_ts1<=rx_data_ts0;
  rx_data_ts0<=rx_data_i;
end

wire is_need_stamp=(interval_max_i!=0);
always@(posedge clk or negedge rstn) begin
   if(~rstn) begin
      seq_counter<=0; 
      stamp_valid<=1'b0;
      state<=IDLE;
      stamp<=0;
      interval_counter<=0;
   end
   else begin
   case(state)
   IDLE:begin
       interval_counter<=0;       
       if(is_need_stamp) state<=HEAD;
   end
   HEAD: begin
       if(rx_valid_i) begin
         stamp<=32'h021190EB;          
         state<=SEQ;
         stamp_valid<=1'b1;         
       end  
   end
   SEQ: begin
       if(rx_valid_i) begin
           state<=POS_LAT;
           stamp<=seq_counter;
           seq_counter<=seq_counter+1;
       end
   end
   POS_LAT:begin
       if(rx_valid_i) begin
          state<=POS_LON;
          stamp<=lat_i;
       end   
   end
   POS_LON:begin
      if(rx_valid_i) begin
      state<=POS_HAE;
      stamp<=lon_i;       
      end
   end
   POS_HAE:begin
      if(rx_valid_i) begin
     state<=POS_NSAT;
     stamp<=hae_i;
     interval_counter<=1;
     end
   end
   POS_NSAT:begin
      if(rx_valid_i) begin
      state<=YY;
      stamp<=nsat_i;
      end
   end
    YY:begin
       if(rx_valid_i) begin
       state<=HH;
       stamp<=yyyymmdd_i;
       end     
   end
    HH:begin
       if(rx_valid_i) begin
         state<=INT_VAL;
         stamp<=hhhhmmss_i;
      end
   end
   INT_VAL:begin
       if(rx_valid_i) begin
         state<=CLK_CNT;
         stamp<=one_second_counter_i;         
      end 
   end
   CLK_CNT:begin
       if(rx_valid_i) begin
         state<=FREQ;
         stamp<=clk_counter_i;         
      end 
   end
   FREQ:begin
       if(rx_valid_i) begin
         state<=WAIT1;
         stamp<=cap_freq_i;         
      end 
   end
   WAIT1:begin
       if(rx_valid_i) begin
         state<=WAIT_NEXT;
         stamp<=one_second_counter_i;
         stamp_valid<=1'b0;         
      end 
   end
    WAIT_NEXT:begin       
       if(interval_max_i==0)    state<=IDLE; 
       else if(rx_valid_i) begin      
          if(interval_counter>=interval_max_i) begin 
             interval_counter<=0; 
             state<=HEAD;
          end
       else interval_counter<=interval_counter+1;
     end
   end
   default:begin state<=IDLE;end
   endcase
   end
end
ila3x32 ila_ts (
.clk(clk), // input wire clk
.probe0({interval_max_i,rx_valid_i,stamp_valid_d2,is_need_stamp,rstn,state}),
.probe1(rx_data_i),
.probe2(rx_data_o),
.probe3(stamp_d2)
);  
endmodule
