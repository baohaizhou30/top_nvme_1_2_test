`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/01/10 14:16:30
// Design Name: 
// Module Name: ten_eth_tx_fifo_write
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
module ten_g_fifo_wr(
   input clk,rstn,
   input rx_data_valid_i,
   input [31:0] rx_data_i,
   output bit[64:0] tx_fifo_data_o,
   output bit tx_fifo_data_valid_o,
   input [1:0] tx_channel_sel_i,   
   input tx_enable_i,   
   input [31:0] tx_packet_number_max_i,//tx_packet_number_max_i[23:0]:max packets in a round;tx_packet_number_max_i[31:24]:delay between packets.
   input [31:0] ten_gb_tx_interval_i, //round interval in unit 1/491.52MHz
   input [31:0] yyyymmdd_i,
   input [31:0] hhhhmmss_i,
   input [31:0] lat_i,
   input [31:0] lon_i,
   input [31:0] hae_i,
   input [31:0] clk_counter_i,
   input [31:0] one_second_counter_i,
   input tx_fifo_full_i,
   input udp_active_i,
   input [31:0] tx_packet_len_i,
   input gnss_pps_i,
   input [31:0] time_match_hhmmss_i,
   input is_wait_gnss_pps_i
    );
typedef enum bit[4:0] {IDLE=1, TX_TIME=2, TX_CNT=3, TX_LATLON=4, TX_HAE=5, DATA0=6, DATA1=7,ONE_PKT_END=8, WAIT0=9} state_s;
state_s state=IDLE;
bit [3:0] valid_d;  
bit [31:0] rx_data;

always@(posedge clk) begin
    valid_d<={valid_d[2:0],rx_data_valid_i};
    rx_data<=rx_data_i;    
end

bit [15:0] dataI;
bit [15:0] dataQ;
always@(posedge clk) begin
    if(rx_data_valid_i) begin
       dataI<=rx_data_i[15:0];
       dataQ<=rx_data_i[31:16];
    end
end
bit [31:0] no_gnss_counter;
always@(posedge clk) begin
   if(no_gnss_counter>=32'd491520000) no_gnss_counter<=0;
   else no_gnss_counter<=no_gnss_counter+1;
end
wire fake_pps=({no_gnss_counter[30:0],1'b0}>=32'd491520000);
wire valid=valid_d[tx_channel_sel_i];
wire pps=is_wait_gnss_pps_i?fake_pps:gnss_pps_i;
/*
ila2x64 ila_rx0_3 (
.clk(clk), // input wire clk
.probe0({rx_data_i,dataI,dataQ}), // input wire [0:0]  probe0  
.probe1({0,rx_data_valid_i,valid_d,valid,rx_data}) // input wire [0:0]  probe1
);
*/
bit [2:0] tx_enable_d;
always@(posedge clk ) begin tx_enable_d<={tx_enable_d[1:0],tx_enable_i};end
wire tick;
wire  [15:0] round_counter;
bit  [15:0] seq;
tick_generator tick_generator(
    .clk(clk),
    .rstn(rstn),
    .gnss_pps_i(pps),
    .enable_sync_i(tx_enable_d[2]),  
    .ten_gb_tx_interval_i(ten_gb_tx_interval_i),
    .hhhhmmss_i(hhhhmmss_i),
    .hhhhmmss_match_i(time_match_hhmmss_i),
    .tick_o(tick),
    .seq_o(round_counter)
    );
bit [11:0] data_count=0;
bit [23:0] tx_packet_number;
bit [17:0] wait_between_packet_counter;
always@(posedge clk or negedge rstn) begin
   if(~rstn) begin
      state<=IDLE;data_count<=0;
      tx_fifo_data_valid_o<=1'b0;
      tx_fifo_data_o<=0;
   end
   else begin
     case(state)
     IDLE:begin
        if(tick) begin state<=WAIT0;seq<=0; end
        data_count<=0;
        tx_fifo_data_valid_o<=1'b0;
        tx_packet_number<=1;
               
     end
     WAIT0:begin
        if((~tx_fifo_full_i)&valid) begin
             state<=TX_TIME;            
        end        
     end
     TX_TIME:begin
            tx_fifo_data_o<={1'b0,seq,round_counter,32'h011190EB};
            tx_fifo_data_valid_o<=1'b1;
            data_count<=1;
            state<=TX_CNT;  
      end
      TX_CNT:begin
            tx_fifo_data_o<={1'b0,hhhhmmss_i,one_second_counter_i};
            tx_fifo_data_valid_o<=1'b1;
            state<=TX_LATLON;
            data_count<=2; 
            seq<=seq+1;      
      end
      TX_LATLON:begin
            tx_fifo_data_o<={1'b0,lon_i,lat_i};
            tx_fifo_data_valid_o<=1'b1;
            state<=TX_HAE;
            data_count<=3; 
            seq<=seq+1;      
      end
      TX_HAE:begin
            tx_fifo_data_o<={1'b0,rx_data,hae_i};
            tx_fifo_data_valid_o<=1'b1;
            state<=DATA0;
            data_count<=4; 
            seq<=seq+1;      
      end
     DATA0:begin
        if(valid) begin tx_fifo_data_o[31:0]<=rx_data; state<=DATA1;end
        tx_fifo_data_valid_o<=1'b0;
     end
     DATA1:begin
       if(valid) begin
           data_count<=data_count+1;
           tx_fifo_data_o[63:32]<=rx_data;
           tx_fifo_data_valid_o<=1'b1;           
           if(data_count>=tx_packet_len_i) begin
               state<=ONE_PKT_END;
               wait_between_packet_counter<=0;
               tx_fifo_data_o[64]<=1'b1;               
           end
           else begin 
               state<=DATA0;
               tx_fifo_data_o[64]<=1'b0;
           end           
       end
     end
     ONE_PKT_END:begin
        tx_fifo_data_valid_o<=1'b0;   
        data_count<=0;
        wait_between_packet_counter<=wait_between_packet_counter+1;  
        if(tx_packet_number>=tx_packet_number_max_i[23:0]) state<=IDLE;
        else begin 
                if(wait_between_packet_counter[17:10]>=tx_packet_number_max_i[31:24])
                begin 
                     tx_packet_number<=tx_packet_number+1; 
                     state<=WAIT0;
                end
        end     
     end
     default:begin state<=IDLE;data_count<=0;tx_fifo_data_valid_o<=1'b0;end
     endcase
   end
end
   
//ila2x64 ila_ten_g_fifiowrite (
//.clk(clk), // input wire clk
//.probe0(tx_fifo_data_o), // input wire [0:0]  probe0  
//.probe1({ten_gb_tx_interval_i,udp_active_i,tx_fifo_data_o[64],tx_fifo_data_valid_o,tx_channel_sel_i,tx_enable_d[2],state,tick,data_count}) // input wire [0:0]  probe1
//);

endmodule

