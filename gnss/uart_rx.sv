
module uart_rx(
     clk,
     rxd_i,
     rx_ready_o,
     rx_byte_o,
     divider_i);
input clk;
input rxd_i;
output bit rx_ready_o=1'b0;
output bit [7:0] rx_byte_o=8'd0;
input [15:0] divider_i;
bit [15:0] counter=16'd0;
parameter IDLE=4'h1,
			START_BIT=4'h2,
			BIT0=4'h3,
			BIT1=4'h4,
			BIT2=4'h5,
			BIT3=4'h6,
			BIT4=4'h7,
			BIT5=4'h8,
			BIT6=4'h9,
			BIT7=4'hA,
			STOP_BIT=4'hB;
bit rxd_dl0=1'b1,rxd_dl1=1'b1,rxd_dl2=1'b1;
bit [3:0] state=IDLE;		
always @(posedge clk) begin
  rxd_dl0<=rxd_i;
  rxd_dl1<=rxd_dl0;
  rxd_dl2<=rxd_dl1;
end
always @(posedge clk) begin
  case(state)
  IDLE:begin
    if(!rxd_dl2) begin
	    state<=START_BIT;
	 end
	 counter<=16'd0;
	 rx_ready_o<=1'b0;
  end 
  
  START_BIT:begin
	  if(rxd_dl2) begin state<=IDLE; counter<=16'd0; end
     else if(counter>={1'b0,divider_i[15:1]}) begin counter<=16'd0;state<=BIT0; end
     else   counter<=counter+16'd1;	  
  end
  BIT0:begin
     if(counter>=divider_i) begin counter<=12'd0;state<=BIT1; rx_byte_o[0]<=rxd_dl2; end
     else   counter<=counter+16'd1;	  
  end
  BIT1:begin
     if(counter>=divider_i) begin counter<=16'd0;state<=BIT2; rx_byte_o[1]<=rxd_dl2; end
     else   counter<=counter+16'd1;	  
  end
  BIT2:begin
     if(counter>=divider_i) begin counter<=16'd0;state<=BIT3; rx_byte_o[2]<=rxd_dl2; end
     else   counter<=counter+16'd1;	  
  end
  BIT3:begin
     if(counter>=divider_i) begin counter<=16'd0;state<=BIT4; rx_byte_o[3]<=rxd_dl2; end
     else   counter<=counter+16'd1;	  
  end
  BIT4:begin
     if(counter>=divider_i) begin counter<=16'd0;state<=BIT5; rx_byte_o[4]<=rxd_dl2; end
     else   counter<=counter+16'd1;	  
  end
  BIT5:begin
     if(counter>=divider_i) begin counter<=16'd0;state<=BIT6; rx_byte_o[5]<=rxd_dl2; end
     else   counter<=counter+16'd1;	  
  end
  BIT6:begin
     if(counter>=divider_i) begin counter<=16'd0;state<=BIT7; rx_byte_o[6]<=rxd_dl2; end
     else   counter<=counter+16'd1;	  
  end
  BIT7:begin
     if(counter>=divider_i) begin counter<=16'd0;state<=STOP_BIT; rx_byte_o[7]<=rxd_dl2; end
     else   counter<=counter+1;	  
  end
  STOP_BIT:begin
		if(counter>=divider_i) begin
         rx_ready_o<=1'b1;
         state<=IDLE;  
	   end
		else counter<=counter+16'd1;		 
  end
  default:begin
      state<=IDLE;
	   rx_ready_o<=1'b0;
	   rx_byte_o<=8'h00;
   end
  endcase
end 
/*
ila1x45 ila_uart_cmd (
    .clk(clk), // input wire clk
    .probe0({divider_i,counter,rxd_i,rx_ready_o,rx_byte_o,state})
    );
    */
endmodule 