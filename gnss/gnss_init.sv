`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2020/09/03 10:12:10
// Design Name: 
// Module Name: uart_gtx_tx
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


module gnss_init(
 input clk, 
 input rstn,
 input [7:0] gnss_cmd_i,
  input  gnss_cmd_stb_i,
 output uart_txd_o ,
 input uart_rxd_i ,
 input [15:0] divider_i
    );
//localparam  divider_i=12'd1519;//175000000/115200
bit fifo_rd_o=1'b0;
wire [7:0] fifo_dout;

wire fifo_empty;
/*
afifo128x8 fifo (
  .wr_clk(clk),  // input wire wr_clk
  .rd_clk(clk),  // input wire rd_clk
  .din(gnss_cmd_i),        // input wire [7 : 0] din
  .wr_en(gnss_cmd_stb_i),    // input wire wr_en
  .rd_en(fifo_rd_o),    // input wire rd_en
  .dout(fifo_dout),      // output wire [7 : 0] dout
  .full(),      // output wire full
  .empty(fifo_empty_i)    // output wire empty
);
*/
fifo512x8 fifo (
  .clk(clk),      // input wire clk
  .din(gnss_cmd_i),      // input wire [7 : 0] din
  .wr_en(gnss_cmd_stb_i),  // input wire wr_en
  .rd_en(fifo_rd_o),  // input wire rd_en
  .dout(fifo_dout),    // output wire [7 : 0] dout
  .data_count(),
  .full(),    // output wire full
  .empty(fifo_empty)  // output wire empty
);
bit [7:0] tx_byte=8'b0;
bit tx_req=1'b0;
wire tx_busy;
 uart_tx uart_tx(
         .clk(clk),
         .rstn(rstn),
         .txd_o(uart_txd_o),
         .tx_req_i(tx_req),
         .tx_byte_i(tx_byte),
         .tx_busy_o(tx_busy),
         .divider_i(divider_i)
         );
typedef enum bit [3:0]{IDLE,B0,B1,B2,B3,ENDOP} state_s;
state_s state;
bit [1:0] wait_cnt=2'b0;
bit [10:0] interval_counter=0;
always_ff @(posedge clk) begin
    case(state)
    IDLE:begin
       if(!fifo_empty) begin state<=B0;end 
       tx_req<=1'b0;
       fifo_rd_o<=1'b0;
       interval_counter<=0;
    end
    B0:begin
       if((!tx_busy) && (!tx_req) ) begin 
         tx_req<=1'b1;
         tx_byte<=fifo_dout;
         state<=B1;
       end
    end
    B1:begin
      fifo_rd_o<=1'b1;
      state<=B2;
       tx_req<=1'b0;
    end
    B2:begin
      fifo_rd_o<=1'b0;
      state<=B3;
    end    
    B3:begin
      if(!tx_busy) state<=ENDOP; 
       interval_counter<=0;
    end  
    ENDOP:begin       
      interval_counter<=interval_counter+1;
      if(interval_counter>=11'd400) state<=IDLE;
    end
    default:begin
      state<=IDLE;
    end
    endcase
end
/*
ila3x32 ila_usb2gnss(
	.clk(clk), // input wire clk
	.probe0(combus_wr_data_i), // input wire [31:0]  probe0  
	.probe1(combus_wr_addr_i), // input wire [31:0]  probe1 
	.probe2({13'b0,fifo_wr_en,gnss_sel_i,fifo_dout,tx_req,tx_byte,state,uart_txd_o,combus_wr_en_i})	
);

ila1x45 arm2gps_ila (
	.clk(clk), // input wire clk
	.probe0({'b0,uart_rxd_i,fifo_empty_i,uart_txd_o,tx_req,tx_byte,state,gnss_cmd_stb_i,fifo_dout,gnss_cmd_i,fifo_rd_o})
	);
*/	
endmodule
