/**********************************************************
 *filename:spi_top.v
 *=========================================================
 *description:spi interface with C515C, C515C uses GPIO to emulate SPI.
 *Auther:chenjing
 *copyright (c) Space Center,Tsinghua University
 *Version:4.0 Pre-flying,After EDR
 *Initial    :2013-8-15
 *********************************************************/

module uart_tx(
    input clk,
    input rstn,
    output bit  txd_o,
    input tx_req_i,
    input [7:0] tx_byte_i,
    output tx_busy_o,
    input [15:0] divider_i
     );
bit tx_busy=1'b0;     
assign tx_busy_o=tx_busy|tx_req_i;
bit [15:0] counter=16'd0;

	
bit [7:0] tx_byte=8'd0;
typedef enum bit[3:0] {IDLE, START_BIT, BIT0,BIT1, BIT2,BIT3,BIT4,BIT5,BIT6,BIT7,STOP_BIT,END_BIT} state_s;
state_s state=IDLE;

always @(posedge clk) begin
  case(state)
  IDLE:begin
    if(tx_req_i) begin
	     state<=START_BIT;
		 tx_busy<=1'b1;
		 tx_byte<=tx_byte_i;
	 end
	 else  tx_busy<=1'b0;
	 counter<=15'd0;
	 txd_o<=1'b1;
  end 
  START_BIT:begin
     txd_o<=1'b0;
     if(counter>=divider_i) begin counter<=16'd0;state<=BIT0; end
     else   counter<=counter+15'd1;	  
  end
  BIT0:begin
     txd_o<=tx_byte[0];
     if(counter>=divider_i) begin counter<=16'd0;state<=BIT1; end
     else   counter<=counter+16'd1;	  
  end
  BIT1:begin
     txd_o<=tx_byte[1];
     if(counter>=divider_i) begin counter<=16'd0;state<=BIT2; end
     else   counter<=counter+16'd1;	  
  end
  BIT2:begin
     txd_o<=tx_byte[2];
     if(counter>=divider_i) begin counter<=16'd0;state<=BIT3; end
     else   counter<=counter+16'd1;	  
  end
  BIT3:begin
     txd_o<=tx_byte[3];
     if(counter>=divider_i) begin counter<=16'd0;state<=BIT4; end
     else   counter<=counter+16'd1;	  
  end
  BIT4:begin
     txd_o<=tx_byte[4];
     if(counter>=divider_i) begin counter<=16'd0;state<=BIT5; end
     else   counter<=counter+16'd1;	  
  end
  BIT5:begin
     txd_o<=tx_byte[5];
     if(counter>=divider_i) begin counter<=16'd0;state<=BIT6; end
     else   counter<=counter+16'd1;	  
  end
  BIT6:begin
     txd_o<=tx_byte[6];
     if(counter>=divider_i) begin counter<=16'd0;state<=BIT7; end
     else   counter<=counter+1;	  
  end
  BIT7:begin
     txd_o<=tx_byte[7];
     if(counter>=divider_i) begin counter<=16'd0;state<=STOP_BIT; end
     else   counter<=counter+1;	  
  end
  STOP_BIT:begin
     txd_o<=1'b1;
     if(counter>=divider_i) begin counter<=12'd0;state<=END_BIT; tx_busy<=1'b1;end
     else   counter<=counter+1;	  
  end
  END_BIT:begin
     txd_o<=1'b1;
     if(counter>=divider_i) begin counter<=16'd0;state<=IDLE; tx_busy<=1'b0;end
     else   counter<=counter+1;	  
  end
  default:begin
     state<=IDLE;
	   txd_o<=1'b1;
	   tx_busy<=1'b0;
  end
  endcase
end  
/*
ila_1x32 uart_ila (
	.clk(clk), // input wire clk
	.probe0({'b0,rstn,txd_o,state,tx_req_i,tx_byte_i,tx_busy_o,divider_i})
);
*/
endmodule 