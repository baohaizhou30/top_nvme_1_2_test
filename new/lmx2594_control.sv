`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/08/22 16:44:52
// Design Name: 
// Module Name: lmx2594_control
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


module lmx2594_control(
   input clk,
   input rstn,
   input lmx2594_cmd_i,
   input [23:0] lmx2594_reg_i,
   output reg csb_1_o,
   output reg sdi_1_o,
   output reg sck_1_o,
   output reg csb_2_o,
   output reg sdi_2_o,
   output reg sck_2_o
    );
    
  typedef enum bit[4:0] {IDLE=1, TX_CLK_LOW=2, TX_CLK_HIGH=3, END_TX1=4, END_TX2=5, END_TX3=6} state_s;
  state_s state=IDLE;
  
  bit [15:0] DIVIDER;
//  vio_lmxsck_divider vio_lmxsck_divider (
//      .clk(clk),                // input wire clk
//      .probe_out0(DIVIDER)  // output wire [31 : 0] probe_out0
//    );
  
//  localparam DIVIDER=16'd62; 
  bit  [15:0] clk_counter;    
  bit  [7:0] wr_bit_counter;
  
  always @(posedge clk or negedge rstn)begin
      if(~rstn) begin
          state <= IDLE;
          csb_1_o <= 1'b1;
          csb_2_o <= 1'b1;
          sdi_1_o <= 1'b0;
          sdi_2_o <= 1'b0;
          sck_1_o <= 1'b0;
          sck_2_o <= 1'b0;
      end
      else begin
          case(state)
          IDLE:begin
              if(lmx2594_cmd_i) begin
                  csb_1_o <= 1'b0;
                  csb_2_o <= 1'b0;
                  wr_bit_counter<=23;
                  clk_counter<=0;
                  sdi_1_o<=lmx2594_reg_i[23];
                  sdi_2_o<=lmx2594_reg_i[23];
                  state<=TX_CLK_LOW;
              end
              else begin
                  csb_1_o <= 1'b1;
                  csb_2_o <= 1'b1;
                  sdi_1_o <= 1'b0;
                  sdi_2_o <= 1'b0;
                  sck_1_o <= 1'b0;
                  sck_2_o <= 1'b0;
              end
          end
          TX_CLK_LOW:begin              
              if(clk_counter>=DIVIDER) begin
                  clk_counter<=0;
                  sck_1_o <= 1'b1;
                  sck_2_o <= 1'b1;
                  state<=TX_CLK_HIGH;
              end
              else clk_counter<=clk_counter+1;
          end
          TX_CLK_HIGH:begin              
              if(clk_counter>=DIVIDER) begin
                 clk_counter<=0;
                  sck_1_o<=1'b0;
                  sck_2_o<=1'b0;
                  if(wr_bit_counter==0)  begin
                     state<=END_TX1; 
                  end
                  else  begin 
                      wr_bit_counter<=wr_bit_counter-1;
                      state<=TX_CLK_LOW;
                      sdi_1_o<=lmx2594_reg_i[wr_bit_counter-1];
                      sdi_2_o<=lmx2594_reg_i[wr_bit_counter-1];
                  end
              end
              else clk_counter<=clk_counter+1;
            end
            END_TX1:begin
                 if(clk_counter>=DIVIDER) begin
                     clk_counter<=0;
                     csb_1_o <= 1'b1;
                     csb_2_o <= 1'b1;
                     state<=END_TX2;
                 end
                  else clk_counter<=clk_counter+1;
            end
            END_TX2:begin
                 if(clk_counter>=DIVIDER) begin
                     clk_counter<=0;
                     csb_1_o <= 1'b0;
                     csb_2_o <= 1'b0;
                     state<=END_TX3;
                 end
                  else clk_counter<=clk_counter+1;
            end
            END_TX3:begin
                 if(clk_counter>=DIVIDER) begin
                     clk_counter<=0;
                     csb_1_o <= 1'b1;
                     csb_2_o <= 1'b1;
                     state<=IDLE;
                 end
                  else clk_counter<=clk_counter+1;
            end
          default:begin
             state<=IDLE; 
          end            
          endcase
      end
  end
  
endmodule
