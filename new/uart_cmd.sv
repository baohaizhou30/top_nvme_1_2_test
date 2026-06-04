`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/01/14 19:28:11
// Design Name: 
// Module Name: uart_cmd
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


module uart_cmd(
    input clk,    
    input rstn,
    input uart_rxd_i,
    output uart_txd_o,
    input [15:0] divider_i,
    input uart_cmd_fifo_rd_en_i,
    output [18:0] uart_cmd_fifo_out_o,
    input [7:0] uart_wr_byte_i,
    input  uart_wr_en_i
    );
 
    wire [7:0] uart_rx_data;
    wire uart_rx_done;
    uart_rx uart_rx(
    .clk(clk),
    .rxd_i(uart_rxd_i),
    .rx_ready_o(uart_rx_done),
    .rx_byte_o(uart_rx_data),
    .divider_i(divider_i));
    wire [7:0]  dout;  
    wire [9:0] data_count;
    
    fifo512x8 rx_fifo (
      .clk(clk),      // input wire clk
      .din(uart_rx_data),      // input wire [7 : 0] din
      .wr_en(uart_rx_done),  // input wire wr_en
      .rd_en(uart_cmd_fifo_rd_en_i),  // input wire rd_en
      .dout(dout),    // output wire [7 : 0] dout
      .full(),    // output wire full
      .empty(empty),  // output wire empty
      .data_count(data_count)
   );   
   
   wire tx_empty;
   bit uart_tx_rd_en;
   wire[7:0] tx_dout;
   bit tx_req=1'b0;
   
   fifo512x8 tx_fifo (
      .clk(clk),      // input wire clk
      .din(uart_wr_byte_i),      // input wire [7 : 0] din
      .wr_en(uart_wr_en_i),  // input wire wr_en
      .rd_en(tx_req),  // input wire rd_en
      .dout(tx_dout),    // output wire [7 : 0] dout
      .full(),    // output wire full
      .empty(tx_empty),  // output wire empty
      .data_count()
   );   
   wire tx_busy;
    uart_tx uart_tx(
     .clk(clk),
    .rstn(rstn),
    .txd_o(uart_txd_o),
    .tx_req_i(tx_req),
    .tx_byte_i(tx_dout),
    .tx_busy_o(tx_busy),
    .divider_i(divider_i)
     );
   always@(posedge clk or negedge rstn) begin
      if(~rstn) begin
        tx_req<=1'b0;  
      end
      else begin
         if(tx_req==1'b0 && (tx_empty==1'b0) &&(tx_busy==1'b0)) begin
            tx_req<=1'b1;
         end
         else begin
            tx_req<=1'b0;
         end
      end
   end     
   assign uart_cmd_fifo_out_o ={data_count,empty,dout};
   /*
   ila1x45 ila_uart_cmd (
    .clk(clk), // input wire clk
    .probe0({divider_i,uart_txd_o,tx_dout,tx_req,empty,dout,uart_rx_data,uart_cmd_fifo_rd_en_i,uart_rx_done,uart_rxd_i})
    );
    */  
endmodule
