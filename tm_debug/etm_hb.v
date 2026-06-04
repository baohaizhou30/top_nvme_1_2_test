`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2021/05/17 14:46:47
// Design Name: 
// Module Name: etm_hb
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


module etm_hb(
    input   wire                    asy_rst     ,
    input   wire                    clk_491     ,
    input   wire                    clk_122     ,
    input   wire                    clk_245     ,
    input   wire    [31:0]          i_data_data ,
    input   wire                    i_data_dvld ,

    output  wire    [31:0]          o_dout      ,
    output  wire                    o_dvld     ,
    
    input   wire    [31:0]          i_tm_coe        ,
    output  wire    [31:0]          o_loop_dout     ,
    output  wire                    o_loop_dvld     ,
    output  wire    [31:0]          o_debug 
);


wire           hb0_122_vld   ;
wire [31:0]    hb0_dout_a0   ;
wire           hb0_dvld_a0   ;

wire           hb1_122_vld   ;
wire [31:0]    hb1_dout_a0   ;
wire           hb1_dvld_a0   ;

reg  [31:0]    data_d1       ;
reg            dvld_d1       ;
reg  [0:0]     cnt_x4        ;
wire           rd_x4         ;
wire  [31:0]   fifo_out_data ;

always @ ( posedge clk_122 or posedge asy_rst )
begin
    if ( asy_rst )
    begin
        data_d1 <=  'd0;
        dvld_d1 <=  'd0;
    end
    else
    begin
        data_d1 <=  i_data_data;
        dvld_d1 <=  i_data_dvld;
    end
end


buf_dl_pcie_info_fifo u_buffer_data
(
    .rst                      ( asy_rst             ) ,
    .wr_clk                   ( clk_122             ) ,
    .rd_clk                   ( clk_491             ) ,
    .din                      ( data_d1[15:0]       ) ,
    .wr_en                    ( dvld_d1             ) ,
    .rd_en                    ( rd_x4               ) ,
    .dout                     ( fifo_out_data[15:0] ) ,  //read_latency=0
    .full                     (                     ) ,
    .prog_full                (prog_full            ),
    .empty                    ( empty               )
) ;

buf_dl_pcie_info_fifo u_buffer_data1
(
    .rst                      ( asy_rst              ) ,
    .wr_clk                   ( clk_122              ) ,
    .rd_clk                   ( clk_491              ) ,
    .din                      ( data_d1[31:16]       ) ,
    .wr_en                    ( dvld_d1              ) ,
    .rd_en                    ( rd_x4                ) ,
    .dout                     ( fifo_out_data[31:16] ) ,  //read_latency=0
    .full                     (                      ) ,
    .empty                    (                      )
) ;
reg tx_rdy;
always @ ( posedge clk_491 or posedge asy_rst)
begin
    if ( asy_rst )
        tx_rdy <=1'd0;
    else if (prog_full)
        tx_rdy <= 1'd1;
    else
        tx_rdy <= tx_rdy;
end

always @ ( posedge clk_491 or posedge asy_rst)
begin
    if ( asy_rst )
        cnt_x4 <= 1'b0;
    else if (tx_rdy)
        cnt_x4 <= ~cnt_x4;
    else
        cnt_x4 <= 1'b0;
end

assign  rd_x4 = (cnt_x4) && ~empty;

/*
dl_hb0_wrapper u_dl_hb0_a0(
    .clk                            ( clk_491       ) ,
    .rst                            ( asy_rst       ) ,
    .i_iq_data                      ( fifo_out_data ) ,
    .i_iq_vld                       ( rd_x4         ) ,
    .i_iq_vld_122                   ( 1'd1          ) ,

    .o_iq_vld_122                   ( hb0_122_vld   ) ,
    .o_iq_ante                      ( hb0_dout_a0   ) ,
    .o_iq_vld                       ( hb0_dvld_a0   )
) ;
*/
dl_hb1_wrapper u_dl_hb1_a0(
    .clk                            ( clk_491       ) ,
    .rst                            ( asy_rst       ) ,
    .i_iq_data                      ( fifo_out_data ) ,
    .i_iq_vld                       ( rd_x4   		) ,
    .i_iq_vld_122                   ( 1'd1   		) ,

    .o_iq_ante                      ( hb1_dout_a0   ) ,
    .o_iq_vld                       ( hb1_dvld_a0   ) ,
    .o_iq_vld_122                   ( hb1_122_vld   )
) ;

assign o_dout = hb1_dout_a0;
assign o_dvld = hb1_dvld_a0;


//***********************************************************
// new add for ul loop test
/*
   (* MARK_DEBUG="true" *)wire   loop_fifo_wr;
   (* MARK_DEBUG="true" *)reg    loop_fifo_rd;
   (* MARK_DEBUG="true" *)wire [31:0]  loop_fifo_out;
   (* MARK_DEBUG="true" *)wire   loop_empty;
assign  loop_fifo_wr = (~cnt_x4[0]) ;


always @ ( posedge clk_245 or posedge asy_rst)
begin
    if ( asy_rst )
        loop_fifo_rd <= 1'd0;
    else if (~loop_empty)
        loop_fifo_rd <= 1'd1;
    else
        loop_fifo_rd <= loop_fifo_rd;
end


buf_dl_pcie_info_fifo u_buffer_data_loop
(
    .rst                      ( asy_rst             ) ,
    .wr_clk                   ( clk_491             ) ,
    .rd_clk                   ( clk_245             ) ,
    .din                      ( hb0_dout_a0[15:0]   ) ,
    .wr_en                    ( loop_fifo_wr        ) ,
    .rd_en                    ( loop_fifo_rd        ) ,
    .dout                     ( loop_fifo_out[15:0] ) ,  //read_latency=0
    .full                     (                     ) ,
    .prog_full                (                     ),
    .empty                    ( loop_empty          )
) ;

buf_dl_pcie_info_fifo u_buffer_data1_loop
(
    .rst                      ( asy_rst              ) ,
    .wr_clk                   ( clk_491              ) ,
    .rd_clk                   ( clk_245              ) ,
    .din                      ( hb0_dout_a0[31:16]   ) ,
    .wr_en                    ( loop_fifo_wr         ) ,
    .rd_en                    ( loop_fifo_rd         ) ,
    .dout                     ( loop_fifo_out[31:16] ) ,  //read_latency=0
    .full                     (                      ) ,
    .empty                    (                      )
) ;

wire [31:0] mult_data;
complex_mult #
(   . CONJUGATE_MODE ( 1'b0 ),
    . BITCUT_MODE    ( 1'b0 )
)
u_complex_mult
(
    .aclk                    (clk_245       ),
    .i_cmpy_bypass           (1'd0 ),
    .s_axis_a_tvalid         (loop_fifo_rd  ),
    .s_axis_a_tdata          ({loop_fifo_out[15:00],loop_fifo_out[31:16] }),
    .s_axis_b_tvalid         (loop_fifo_rd  ),
    .s_axis_b_tdata          ({i_tm_coe[15:00],i_tm_coe[31:16]}  ),
    .m_axis_dout_tvalid      (mult_dvld    ),
    .m_axis_dout_tlast       (mult_dlast   ),
    .m_axis_dout_tdata       (mult_data    )
);
assign o_loop_dout = { mult_data[15:00], mult_data[31:16]} ;
assign o_loop_dvld = mult_dvld;
assign o_debug = fifo_out_data;
*/

endmodule
