`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/10/13 16:59:09
// Design Name: 
// Module Name: second_in_week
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


module second_in_day(
   input clk,
   input posedge_pps_i,
   input [31:0] utc_hhhhssmm_i,
   output bit [16:0] second_in_day_o 
    );    
wire [16:0] new_second= {9'd0,utc_hhhhssmm_i[7:0]}+{utc_hhhhssmm_i[15:8]*60}+ {utc_hhhhssmm_i[23:16]*3600};
bit [2:0] count=3'b0;
always @(posedge clk) begin
   if(posedge_pps_i) begin
        if(new_second!=(second_in_day_o+17'd1))
        begin
           count<=count+1;            
        end
        else count<=0;
        if(count==3'b111) begin
            second_in_day_o<=new_second;
        end
        else begin 
           if(second_in_day_o<17'd86399) second_in_day_o<=second_in_day_o+1;
           else second_in_day_o<=0;
        end   
   end
end    
endmodule
