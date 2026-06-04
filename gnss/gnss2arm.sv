`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2021/06/08 08:10:12
// Design Name: 
// Module Name: gnss2usb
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


module gnss2arm(
input clk,
 input [31:0] combus_rd_addr_i,
 input  combus_rd_en_i,
 input [3:0] gnss_sel_i,
 output bit [31:0] combus_rd_data_o,
 input uart_rx_i
    );
wire rx_ready;
wire [7:0] rx_byte;
wire gnss_sel=gnss_sel_i;    
uart_rx uart_rx(
     .clk(clk),
     .rxd_i(uart_rx_i),
     .rx_ready_o(rx_ready),
     .rx_byte_o(rx_byte),
     .divider_i(16'd380)
     );
typedef enum bit[2:0] {IDLE, B0, B1, END_OP} state_s;
state_s state=IDLE;     
bit [7:0] din=0;
bit wr_en=1'b0;
wire full;

wire [9:0] data_count;
always_ff@(posedge clk) begin
   case(state)
   IDLE:begin
      state<=B0;
      wr_en<=1'b0;
   end
   B0:begin
     if(rx_ready) begin
          din<=rx_byte;
          if(data_count<10'd511) wr_en<=1'b1;
          state<=B1;
      end
   end 
   B1:begin
       wr_en<=1'b0;
       state<=END_OP;
   end  
   END_OP:begin
     if(!rx_ready) state<=IDLE; 
   end
   default:begin
     state<=IDLE; 
   end
   endcase
end
wire empty;
wire [7:0] dout;
always_comb begin
    case (combus_rd_addr_i[5:2])
    4'd0: begin
       combus_rd_data_o<={24'h0,dout}; 
    end
    4'd1:begin
        combus_rd_data_o<={22'b0,data_count}; 
    end
    4'd2:begin
        combus_rd_data_o<={31'b0,empty}; 
    end
    4'd3:begin
        combus_rd_data_o<={31'b0,full}; 
    end
    default:begin  combus_rd_data_o<=0;end
endcase
end
bit rd_en=1'b0;
always_ff @(posedge clk) begin  rd_en<=gnss_sel&combus_rd_en_i&(combus_rd_addr_i[3:0]==4'b0);end

 fifo512x8 fifo (
  .clk(clk),                // input wire clk
  .din(din),                // input wire [7 : 0] din
  .wr_en(wr_en),            // input wire wr_en
  .rd_en(rd_en),            // input wire rd_en
  .dout(dout),              // output wire [7 : 0] dout
  .full(full),              // output wire full
  .empty(empty),            // output wire empty
  .data_count(data_count)  // output wire [9 : 0] data_count
);
/*
ila1x32 gnss2arm_ila (
	.clk(clk), // input wire clk
	.probe0({uart_rx_i,rx_ready,rx_byte,state,wr_en,rd_en,data_count,empty,full,combus_rd_en_i})
	);
*/
endmodule
