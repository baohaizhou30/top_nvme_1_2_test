`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/09/12 14:16:25
// Design Name: 
// Module Name: tick_generator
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


module tick_generator(
input clk,rstn,
input gnss_pps_i,
input enable_sync_i,  
input [31:0]ten_gb_tx_interval_i,
input [31:0] hhhhmmss_i,
input [31:0] hhhhmmss_match_i,
output bit tick_o,
output bit [15:0] seq_o
    );
bit [31:0] pps_d;
wire posedge_pps=(pps_d[31]==1'b0) && (pps_d[30]==1'b1);
always@(posedge clk )begin
     pps_d<={pps_d[30:0],gnss_pps_i};
end
typedef enum bit[2:0] {IDLE=1,RESTART=2,TX_CNT=3} state_s;
state_s state=IDLE;
bit [31:0] interval_counter;
bit [31:0] remain_time_counter;
always@(posedge clk or negedge rstn) begin
   if(~rstn) begin
       interval_counter<=0;
       state<=IDLE;
       tick_o<=1'b0;
       remain_time_counter<=32'd491520000;
       seq_o<=0;
   end
   else begin
      case(state)
      IDLE:begin
         if(enable_sync_i && posedge_pps) begin
             if(hhhhmmss_match_i==0) begin
                 state<=TX_CNT;
                 tick_o<=1'b1;
                 seq_o<=0;
             end
             else if(hhhhmmss_i==hhhhmmss_match_i) begin
                  state<=TX_CNT;
                  tick_o<=1'b1;
                  seq_o<=0;
             end
          end
          else tick_o<=1'b0; 
          interval_counter<=0;
          remain_time_counter<=32'd491520000;
      end
      RESTART:begin
         if(!enable_sync_i) state<=IDLE;
         else if(posedge_pps) begin
               tick_o<=1'b1;
               seq_o<=0;
               state<=TX_CNT;
         end
         else tick_o<=1'b0;
         interval_counter<=0;
         remain_time_counter<=32'd491520000;
      end
      TX_CNT:begin           
          if(!enable_sync_i) begin
              tick_o<=1'b0;
              state<=RESTART;
          end
          else if(interval_counter>=ten_gb_tx_interval_i) begin
                tick_o<=1'b1;
                seq_o<=seq_o+1;
                interval_counter<=0;
                if(remain_time_counter<{ten_gb_tx_interval_i[30:0],1'b0}) begin
                  state<=RESTART;
               end
          end
          else begin
               interval_counter<=interval_counter+1;
               tick_o<=1'b0;
               if(remain_time_counter<ten_gb_tx_interval_i) begin
                  state<=RESTART;
               end
          end
          remain_time_counter<=remain_time_counter-1;   
      end
      default:begin
        tick_o<=1'b0;
        state<=IDLE;  
      end
      endcase
   end
end    
//ila2x32 ila_tick (
//    .clk(clk),
//    .probe0(hhhhmmss_match_i),
//    .probe1({state, tick_o, gnss_pps_i,enable_sync_i,posedge_pps})
//);
endmodule


