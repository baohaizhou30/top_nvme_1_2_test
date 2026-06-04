
module rf_time_reference(
    input clk,
	output bit [31:0] one_second_counter_o,
	output bit [31:0] one_pps_interval_o,
	input posedge_pps_i
    );
 always @(posedge clk) begin
     if(posedge_pps_i) begin
         one_second_counter_o<=0;
         one_pps_interval_o<=one_second_counter_o;
     end
     else begin one_second_counter_o<=one_second_counter_o+1;end
 end 
 /*
ila2x32 tr_ila (
	.clk(clk), // input wire clk
	.probe0({pps_i,one_second_counter_o[30:0]}),
	.probe1(one_pps_interval_o)
	);
*/
endmodule