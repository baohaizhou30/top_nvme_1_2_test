`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2021/08/30 13:56:28
// Design Name: 
// Module Name: gnss_arm_if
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


module gnss_arm_if  #(parameter HIGH_ADDR=16'h4002)  (
    input clk,
    input [31:0] combus_wr_addr_i,
    input [31:0] combus_wr_data_i,
    input [31:0] combus_rd_addr_i,
    input  combus_wr_en_i,
    input  combus_rd_en_i,
    output  [31:0] combus_rd_data_o,
    input uart_rxd_i,
    output uart_txd_o
    );
    
wire csr=(combus_rd_addr_i[31:16]==HIGH_ADDR);
wire csw=(combus_wr_addr_i[31:16]==HIGH_ADDR);
arm2gnss arm2gnss(
 .clk(clk), 
 .combus_wr_addr_i(combus_wr_addr_i),
 .combus_wr_data_i(combus_wr_data_i),
 .gnss_sel_i(csw),
 .combus_wr_en_i(combus_wr_en_i),
 .uart_txd_o(uart_txd_o)  
); 
gnss2arm gnss2arm(
 .clk(clk),
 .combus_rd_addr_i(combus_rd_addr_i),
 .combus_rd_en_i(combus_rd_en_i),
 .gnss_sel_i(csr),
 .combus_rd_data_o(combus_rd_data_o),
 .uart_rx_i(uart_rxd_i)
  );       
endmodule
