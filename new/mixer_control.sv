`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/02/25 11:54:08
// Design Name: 
// Module Name: mixer_control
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


module mixer_control(
   input clk,//200MHz
   input rstn,
   input [7:0] header_i,   
   input [39:0] freq_i,
   input [15:0] dac_i,
   input [31:0] bw_rfatten_ifatten_mode_i,//bandwidth,rf_atten,if_atten,mode   
   input [1:0] cmd_i, //2'b00==idle, 2'b01:write,2'b10:read/ 
   output bit[31:0] read_result_o,
   output       bit        mixer_sdi_o,
   input                   mixer_sdo_i,
   output       bit        mixer_sck_o,
   output       bit        mixer_ss_o
   );
  typedef enum bit[4:0] {IDLE=1, TX_CLK_LOW=2, TX_CLK_HIGH=3, END_TX=4, RX_CLK_LOW=5, RX_CLK_HIGH=6, END_RX=7, POS_HAE=8, POS_HAE1=9, POS_FIXLAT=10, POS_FIXLON=11, POS_FIXHAE=12, POS_PDOP=13} state_s;
  state_s state=IDLE;
  localparam DIVIDER=10'd700; 
  bit  [9:0] clk_counter;
  bit  [7:0] wr_bit_counter;//write MOSI 
  wire [103:0] tx_bits=(header_i==8'h55)?{header_i,freq_i,bw_rfatten_ifatten_mode_i,24'h0000aa}:{header_i,freq_i,dac_i,80'haa};
  wire [23:0] rx_bits={header_i,16'd0};
  wire [7:0] read_bit_min=(header_i==8'h06)?8'd0:(header_i==8'h6)?8'd14:8'd4;
  wire tick=clk_counter>=DIVIDER;
  /*
  ila2x32 ila_mixer (
   .clk(clk), // input wire clk
   .probe0({clk_counter,wr_bit_counter,tick,state,mixer_sdi_o,mixer_sdo_i,mixer_sck_o,mixer_ss_o,cmd_i}),
   .probe1(read_result_o)
); 
*/
bit mixer_sck;
//bit [2:0] mixer_sdo_d;
always @(posedge clk) begin
   mixer_sck_o<=mixer_sck;
   //mixer_sdo_d<={mixer_sdo_d[1:0],mixer_sdo_i};
end
always @(posedge clk or negedge rstn) begin
        if(~rstn) begin
           state<=IDLE;
           mixer_ss_o<=1'b1;
           clk_counter<=0;
           wr_bit_counter<=0;
           mixer_sck<=1'b0;
           mixer_sdi_o<=1'b1;
        end
        else begin
            case(state)
            IDLE: begin
               if(cmd_i==2'b01) begin
                  mixer_ss_o<=1'b0;
                  wr_bit_counter<=103;
                  clk_counter<=0;
                  mixer_sdi_o<=tx_bits[103];
                  state<=TX_CLK_LOW;
               end
               else if(cmd_i==2'b10) begin
                  mixer_ss_o<=1'b0;
                  wr_bit_counter<=23;
                  clk_counter<=0;
                  mixer_sdi_o<=rx_bits[23];
                  state<=RX_CLK_LOW;
                  read_result_o<=0;
               end
               else begin
                  mixer_ss_o<=1'b1;
                  mixer_sck<=1'b0;
                  mixer_sdi_o<=1'b1;
               end   
            end
            RX_CLK_LOW:begin              
              if(clk_counter>=DIVIDER) begin
                  clk_counter<=0;
                  mixer_sck<=1'b1;
                  state<=RX_CLK_HIGH;
                  read_result_o[wr_bit_counter[4:0]]<=mixer_sdo_i;
              end
              else clk_counter<=clk_counter+1;
            end
            RX_CLK_HIGH:begin              
              if(clk_counter>=DIVIDER) begin
                 clk_counter<=0;
                  mixer_sck<=1'b0;
                  if(wr_bit_counter<=read_bit_min)  begin
                     state<=END_RX; 
                  end
                  else  begin 
                      wr_bit_counter<=wr_bit_counter-1;
                      mixer_sdi_o<=rx_bits[wr_bit_counter-1];
                      state<=RX_CLK_LOW;
                  end
              end
              else clk_counter<=clk_counter+1;
            end
            END_RX:begin
                 if(clk_counter>=DIVIDER) begin
                     clk_counter<=0;
                     mixer_ss_o<=1'b1;
                     state<=IDLE;
                 end
                  else clk_counter<=clk_counter+1;
            end
            TX_CLK_LOW:begin              
              if(clk_counter>=DIVIDER) begin
                  clk_counter<=0;
                  mixer_sck<=1'b1;
                  state<=TX_CLK_HIGH;
              end
              else clk_counter<=clk_counter+1;
            end
            TX_CLK_HIGH:begin              
              if(clk_counter>=DIVIDER) begin
                 clk_counter<=0;
                  mixer_sck<=1'b0;
                  if(wr_bit_counter==0)  begin
                     state<=END_TX; 
                  end
                  else  begin 
                      wr_bit_counter<=wr_bit_counter-1;
                      state<=TX_CLK_LOW;
                      mixer_sdi_o<=tx_bits[wr_bit_counter-1];
                  end
              end
              else clk_counter<=clk_counter+1;
            end
            END_TX:begin
                 if(clk_counter>=DIVIDER) begin
                     clk_counter<=0;
                     mixer_ss_o<=1'b1;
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
