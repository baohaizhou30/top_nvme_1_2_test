
/*
wr_rd_data[41:32]:
0-15                : other module use
255-16      ('h000) : rsvn--0x30xx
511-256     ('h100) : chx1--lowphy--0x34xx
767-512     ('h200) : chx2--jesd--0x38xx
1023-768    ('h300) : rsvn--0x3cxx
*/

module reg_cfg_top
(
    input               clk          , //200M
    input               rst_n        ,

    input               clk_chx1     , //122.88M
    input               clk_chx2     , //245.76M
    input               clk_chx4     , //245.76M

    output reg          rd_vld       ,
    output reg [31:0]   rd_data      ,
    input               wr_rd_vld    ,
    input      [42:0]   wr_rd_data   , //[42]:wr/rd(1:wr , 0:rd) , [41:32]:reg(the offset is increased by 1 , not 4) , [31:0]:data(if read , data is novalid)

    //cfg jesd
    output     [1:0]    mode_type    ,
    output     [19:0]   slot_mask    ,
    output     [31:0]   symbol_mask  ,
    output   [7:0]      fb_mode		   ,
    output   [11:0]     orx_cal_sel	   ,
    output     [7:0]    rx_tx_enable ,
    output     [15:0]   sw_point     ,
    output     [15:0]   sw_point_up     ,
    
    input 	    		tm_pp_vld	    ,
	output  [15:0]	    tm_adv_point	,
	output 			    tm_start_flag	,
	output 			    tm_once_mode	,
	output 			    tm_half_rate_mode	,
	output 			    tm_skip_32b_mode	,
	output 	 [63:0]	    tm_len	,
	output 	 [31:0]	    tm_gap_cycle	,
	
	output 	 [0:0]		realign_rst	   ,
	input 	 [16:0]		jesd_rx_type	,
	input 	 [31:0]		detet_sig_board	,
	output [31:0]		sts_ms10_cfg	,
	output     		    sts_clr		    ,
	input  wire [31:0] 	cpld_cnt_max	,
	input  wire [31:0] 	cpld_cnt_min	,
	input  wire [15:0] 	cpld_err_cnt	,
	input  wire [31:0] 	rx_rf_num		,
	input  wire [31:0] 	tx_rf_num		,

    output wire         [0:0]          fre_modfy_flag           ,
    output wire         [0:0]          amp_ver_flag             ,
    output wire         [0:0]          amp_reset                ,

    output wire         [31:0]          o_reg_tbu_jitter        ,
    output wire         [31:0]          o_reg_lowphy_ctrl         ,
    output wire        [31:0]          o_reg_tbu_sys_max_delay   ,
    output wire        [31:0]          o_reg_tbu_sys_init        ,
    input  wire        [31:0]          i_reg_tbu_sys_status      ,
    output wire        [31:0]          o_reg_tbu_dl_pos          ,
    output wire        [31:0]          o_reg_tbu_ul_pos          ,
    input  wire        [31:0]          i_reg_tbu_reverse01       ,
    input  wire        [31:0]          i_reg_tbu_reverse02       ,

    input  wire        [31:0]          i_reg_tbu_total_cnt0       ,
    input  wire        [31:0]          i_reg_tbu_total_cnt1       ,
    input  wire        [31:0]          i_reg_tbu_total_hd         ,

    output wire        [31:0]          o_reg_tbu_reverse03       ,
    output wire                        o_tbu_delta_rdflag        ,
    output wire                        o_tbu_delta_rdflag1       ,

    output wire        [31:0]          o_reg_lowphy_phase_coef00 ,
    output wire        [31:0]          o_reg_lowphy_phase_coef01 ,
    output wire        [31:0]          o_reg_lowphy_phase_coef02 ,
    output wire        [31:0]          o_reg_lowphy_phase_coef03 ,
    output wire        [31:0]          o_reg_lowphy_phase_coef04 ,
    output wire        [31:0]          o_reg_lowphy_phase_coef05 ,
    output wire        [31:0]          o_reg_lowphy_phase_coef06 ,
    output wire        [31:0]          o_reg_lowphy_phase_coef07 ,
    output wire        [31:0]          o_reg_lowphy_phase_coef08 ,
    output wire        [31:0]          o_reg_lowphy_phase_coef09 ,
    output wire        [31:0]          o_reg_lowphy_phase_coef10 ,
    output wire        [31:0]          o_reg_lowphy_phase_coef11 ,
    output wire        [31:0]          o_reg_lowphy_phase_coef12 ,
    output wire        [31:0]          o_reg_lowphy_phase_coef13 ,

    output wire        [31:0]          o_reg_dlphy_config        ,
    output wire        [31:0]          o_reg_dlphy_tone_offset   ,
    output wire        [31:0]          o_reg_dlphy_tone_value    ,
    output wire        [31:0]          o_reg_dlphy_tone_en       ,

    input wire         [31:0]          i_reg_dlphy_status_ante0  ,
    input wire         [31:0]          i_reg_dlphy_status_ante1  ,
    input wire         [31:0]          i_reg_dlphy_status_ante2  ,
    input wire         [31:0]          i_reg_dlphy_status_ante3  ,

    output wire        [31:0]          o_reg_dlphy_reverse_01    ,
    output wire        [31:0]          o_reg_dlphy_reverse_02    ,

    output wire        [31:0]          o_reg_ulphy_testsw_ante01 ,
    output wire        [31:0]          o_reg_ulphy_jesd_swap ,

    output wire        [31:0]          o_reg_ulphy_reverse_01    ,
    output wire        [31:0]          o_reg_ulphy_reverse_02    ,
    output wire        [31:0]          o_reg_ulphy_reverse_03    ,
    output wire        [31:0]          o_reg_ulphy_reverse_04    ,
    output wire        [31:0]          o_reg_ulphy_reverse_05    ,
    output wire        [31:0]          o_reg_ulphy_reverse_06    ,


    
    output wire         [0:0]          o_rx_power_trigger        ,
    output wire         [15:0]         o_rx_meter_point          ,
    input wire         [63:0]          i_sum_squares_n           ,

    output wire        [31:0]          o_reg_pcie_ctrl           ,
    input wire         [31:0]          i_reg_pcie_reverse_02     ,
    input wire         [31:0]          i_reg_pcie_reverse_03     ,
    input wire         [31:0]          i_reg_pcie_reverse_04     ,
    input wire         [31:0]          i_reg_pcie_reverse_05     ,
    input wire         [31:0]          i_reg_pcie_reverse_06     ,
    input wire         [31:0]          i_reg_pcie_reverse_07     ,
    input wire         [31:0]          i_reg_pcie_reverse_08     ,
    input wire         [31:0]          i_reg_pcie_reverse_09     ,
    input wire         [31:0]          i_reg_pcie_reverse_00     ,
    input wire         [31:0]          i_reg_pcie_reverse_11     ,
    input wire         [31:0]          i_reg_pcie_reverse_12     ,
    output wire         [31:0]         o_up_trans_infor        	,
    output wire         [31:0]         o_up_trans_addr        	,
    output wire         [31:0]         o_up_pre_point        	,
    output wire         [31:0]         o_up_trans_en         	,
	input wire         [31:0]          ps_ddr_trans_reg        ,
	
	output [31:0] 	   	wr_chan_sel	   	,
	output reg [31:0]   wr_test	   	 	,
	output  	   		wr_flag	   	 	,
	output              wr_stop         ,
    output  [31:0]   	wr_addr	   	 	,
    output  [39:0]   	wr_len	   		,
    input 	   			wr_pro_comp	    ,

    input wire         [31:0]          i_reg_tbu_max_delta_fwd  ,
    input wire         [31:0]          i_reg_tbu_max_delta_dly  ,
     output [7:0]          ten_gb_ethernet_mode_o,
     input [31:0] ten_g_rxfifo_data_i,
    input [9:0] ten_g_rxfifo_count_i,
    output ten_g_rxfifo_rden_o,
    output ten_g_rxfifo_rdclk_o,
    input [31:0] dna_i,
    input [31:0] lat_i,
    input [31:0] lon_i,
    input [31:0] hae_i,
    input [31:0] nsat_i,
    input [31:0] utcymd_i,
    input [31:0] utchms_i,
    output  [7:0] gnss_cmd_o,
    output  gnss_cmd_stb_o,
    output [31:0] time_stamp_interval_max_o,
    output [1:0] tx_channel_sel_o,
   input uart_cmd0_i,
    output uart_cmd0_o,
    input uart_cmd1_i,
    output uart_cmd1_o,
    output  [31:0] local_ip_o,
	output  [31:0] local_gateway_o,
	output  [47:0] local_mac_o,		
	output  [31:0] remote_ip_o,
	output 	[31:0] udp_port_o,
	output               mixer_sdi_o,
    input                   mixer_sdo_i,
    output               mixer_sck_o,
    output               mixer_ss_o,
    output ku_up_converter_enable_o,
    output fiber_disable_o,
    output  [31:0] cap_freq_o,
    /***********************clk_chx4************************/
    output [31:0] tx_packet_number_max_o,
    output ten_eth_tx_stb_o,
    output pps_sync_required_o,
    output  [1:0] rf_gpio_o,
    output [31:0] ten_gb_tx_interval_o,
    output [31:0] tx_packet_len_o,
    output [31:0] samplebegin_utcymd_o,
    output [31:0] samplebegin_utchms_o,
    output [31:0] time_sample_interval_o,
    output [31:0] time_sample_counter_o,
    output time_sample_valid_o,   
    output [0:0] 	   	time_sample_rst_o,
    input  [31:0] time_sample_round_counter_i,
    output          tg_ddr_tx_start_o,
    output [31:0]   tg_ddr_tx_len_o,
    output [31:0]   tg_ddr_tx_addr_o, 
    input           tg_ddr_tx_comp_i,
    output          tg_ddr_rx_start_o,
    output [39:0]   tg_ddr_rx_len_o,
    output [31:0]   tg_ddr_rx_addr_o, 
    input           tg_ddr_rx_comp_i,
    output [1:0]    decim_set_ok_o,
    input [31:0]    iq_rxfifo_data_i,
    input [13:0]    iq_rxfifo_count_i,
    output          iq_rxfifo_rden_o,
   //LMX2594
	output csb_1_o,
	output sdi_1_o,
	output sck_1_o,
	output ce_1_o,
	input muxout_1_i,
	
	output csb_2_o,
	output sdi_2_o,
	output sck_2_o,
	output ce_2_o,
	input muxout_2_i,
	output write_ip_en_o,
	//NVME USED
	input [31:0] ddr4_waddr_reg_i,
	output nvme_test_mode_o
/*
    input wire         [31:0]          i_reg_sys_status_00       ,
    input [63:0]        tx0_nor_pwr	,
	input [63:0]       orx0_nor_pwr	,
	input [31:0]        ch0_nor_pts	,
	input [63:0]        tx0_ref_pwr	,
	input [63:0]       orx0_ref_pwr	,
	input [31:0]        ch0_ref_pts	,

	input [63:0]        tx1_nor_pwr	,
	input [63:0]       orx1_nor_pwr	,
	input [31:0]        ch1_nor_pts	,
	input [63:0]        tx1_ref_pwr	,
	input [63:0]       orx1_ref_pwr	,
	input [31:0]        ch1_ref_pts	,

	input [63:0]        tx2_nor_pwr	,
	input [63:0]       orx2_nor_pwr	,
	input [31:0]        ch2_nor_pts	,
	input [63:0]        tx2_ref_pwr	,
	input [63:0]       orx2_ref_pwr	,
	input [31:0]        ch2_ref_pts	,

	input [63:0]        tx3_nor_pwr	,
	input [63:0]       orx3_nor_pwr	,
	input [31:0]        ch3_nor_pts	,
	input [63:0]        tx3_ref_pwr	,
	input [63:0]       orx3_ref_pwr	,
	input [31:0]        ch3_ref_pts	
*/
);



reg         cfg_chx1_vld    ;
reg [42:0]  cfg_chx1_data   ;
reg         cfg_chx2_vld    ;
reg [42:0]  cfg_chx2_data   ;
reg         cfg_chx3_vld    ;
reg [42:0]  cfg_chx3_data   ;

wire        resp_chx1_vld   ;
wire [31:0] resp_chx1_data  ;
wire        resp_chx2_vld   ;
wire [31:0] resp_chx2_data  ;
wire        resp_chx3_vld   ;
wire [31:0] resp_chx3_data  ;


always @(posedge clk) begin
    if((wr_rd_data[41:40] == 2'b10) && wr_rd_vld)
        cfg_chx1_vld <= 1'b1;
    else
        cfg_chx1_vld <= 1'b0;
end
always @(posedge clk) begin
    if((wr_rd_data[41:40] == 2'b01) && wr_rd_vld)
        cfg_chx2_vld <= 1'b1;
    else
        cfg_chx2_vld <= 1'b0;
end
always @(posedge clk) begin
    if((wr_rd_data[41:40] == 2'b11) && wr_rd_vld)
        cfg_chx3_vld <= 1'b1;
    else
        cfg_chx3_vld <= 1'b0;
end
always @(posedge clk) begin
    cfg_chx1_data <= wr_rd_data;
    cfg_chx2_data <= wr_rd_data;
    cfg_chx3_data <= wr_rd_data;
end

always @(posedge clk) begin
    rd_vld <= resp_chx1_vld | resp_chx2_vld | resp_chx3_vld;
    rd_data <= resp_chx1_vld ? resp_chx1_data : 
			   resp_chx2_vld ? resp_chx2_data : resp_chx3_data;
end

//ila1x32 ila_tg_ddr_tx_start_o(
//    .clk(clk_chx1),
//    .probe0(tg_ddr_tx_start_o)
//);

reg_cfg_parser reg_cfg_chx1
(
    .wr_clk       ( clk_chx1       ) ,
    .rd_clk       ( clk            ) ,
    .rst_n        ( rst_n          ) ,

    .out_vld      ( resp_chx1_vld  ) ,
    .out_data     ( resp_chx1_data ) ,
    .in_vld       ( cfg_chx1_vld   ) ,
    .in_data      ( cfg_chx1_data  ) ,

    .mode_type    ( mode_type      ) ,
    .slot_mask    ( slot_mask      ) ,
    .symbol_mask  ( symbol_mask    ) ,
    .fb_mode      ( fb_mode        ) ,
    .orx_cal_sel  ( orx_cal_sel    ) ,
    .rx_tx_enable ( rx_tx_enable   ) ,
    .sw_point     ( sw_point       ), //d
    .sw_point_up  ( sw_point_up       ), //d
    
    .tm_pp_vld	    (tm_pp_vld	    ),
	.tm_adv_point	(tm_adv_point	),
	.tm_start_flag	(tm_start_flag	),
	.tm_once_mode   (tm_once_mode   ),
    .tm_half_rate_mode(tm_half_rate_mode    ) , //1: half-rate TM data, insert signed averages
    .tm_skip_32b_mode(tm_skip_32b_mode     ) ,
	.tm_len	        (tm_len	),
	.tm_gap_cycle	(tm_gap_cycle	),
	
	.realign_rst	    (realign_rst	),
	.jesd_rx_type	    (jesd_rx_type	),
	.detet_sig_board	(detet_sig_board),
	 .sts_ms10_cfg      (sts_ms10_cfg   ),
	 .sts_clr           (sts_clr        ),
    .cpld_cnt_max       (cpld_cnt_max   ),
    .cpld_cnt_min       (cpld_cnt_min   ),
    .cpld_err_cnt       (cpld_err_cnt   ),
    .tx_rf_num          (tx_rf_num      ),
    .rx_rf_num          (rx_rf_num      ),
	
	.fre_modfy_flag		(fre_modfy_flag		),
	//20221010
	.amp_ver_flag		(amp_ver_flag		),
	.amp_reset		    (amp_reset		),
	.ten_gb_ethernet_mode_o(ten_gb_ethernet_mode_o),
	.ten_g_rxfifo_data_i(ten_g_rxfifo_data_i),
    .ten_g_rxfifo_count_i(ten_g_rxfifo_count_i),
    .ten_g_rxfifo_rden_o(ten_g_rxfifo_rden_o),
    .ten_g_rxfifo_rdclk_o(ten_g_rxfifo_rdclk_o),
    .dna_i(dna_i),
    .lat_i(lat_i),
    .lon_i(lon_i),
    .hae_i(hae_i),
    .nsat_i(nsat_i),
    .utcymd_i(utcymd_i),
    .utchms_i(utchms_i),
    .gnss_cmd_o(gnss_cmd_o),
    .gnss_cmd_stb_o(gnss_cmd_stb_o),
    .time_stamp_interval_max_o(time_stamp_interval_max_o),
    .uart_cmd0_i(uart_cmd0_i),
    .uart_cmd1_i(uart_cmd1_i),
    .uart_cmd0_o(uart_cmd0_o),
    .uart_cmd1_o(uart_cmd1_o),
    
    .local_ip_o(local_ip_o),
	.local_gateway_o(local_gateway_o),
	.local_mac_o(local_mac_o),		
	.remote_ip_o(remote_ip_o),
	.udp_port_o(udp_port_o),
	.mixer_sdi_o(mixer_sdi_o),
    .mixer_sdo_i(mixer_sdo_i),
    .mixer_sck_o(mixer_sck_o),
    .mixer_ss_o(mixer_ss_o),
    .ku_up_converter_enable_o(ku_up_converter_enable_o),
    .fiber_disable_o(fiber_disable_o),
    .cap_freq_o(cap_freq_o),
    .ten_eth_tx_stb_o(ten_eth_tx_stb_o),
    .pps_sync_required_o           (pps_sync_required_o),
    .rf_gpio_o(rf_gpio_o),
    //LMX2594
    .csb_1_o(csb_1_o),
	.sdi_1_o(sdi_1_o),
	.sck_1_o(sck_1_o),
	.ce_1_o(ce_1_o),
	.muxout_1_i(muxout_1_i),
    .csb_2_o(csb_2_o),
	.sdi_2_o(sdi_2_o),
	.sck_2_o(sck_2_o),
	.ce_2_o(ce_2_o),
	.muxout_2_i(muxout_2_i),
	.write_ip_en_o(write_ip_en_o),
    .tg_ddr_tx_start_o                (tg_ddr_tx_start_o),
    .tg_ddr_tx_len_o                  (tg_ddr_tx_len_o),
    .tg_ddr_tx_addr_o                 (tg_ddr_tx_addr_o),
    .tg_ddr_tx_comp_i                 (tg_ddr_tx_comp_i),
    .tg_ddr_rx_start_o                (tg_ddr_rx_start_o),
    .tg_ddr_rx_len_o                  (tg_ddr_rx_len_o),
    .tg_ddr_rx_addr_o                 (tg_ddr_rx_addr_o),
    .tg_ddr_rx_comp_i                 (tg_ddr_rx_comp_i),
    .nvme_test_mode_o                 (nvme_test_mode_o)
) ;
/********************************************************************/
/********************************************************************/
/********************************************************************/

phy_reg_parser U_PHY_REG_PARSER_0(
    .wr_clk                         ( clk_chx2                ) ,
    .rd_clk                         ( clk                     ) ,
    .rst_n                          ( rst_n                   ) ,
    .out_vld                        ( resp_chx2_vld           ) ,
    .out_data                       ( resp_chx2_data          ) ,
    .in_vld                         ( cfg_chx2_vld            ) ,
    .in_data                        ( cfg_chx2_data           ) ,

    .o_reg_tbu_jitter              ( o_reg_tbu_jitter             ),

    .o_reg_lowphy_ctrl              ( o_reg_lowphy_ctrl             ),
    .o_reg_tbu_sys_max_delay        ( o_reg_tbu_sys_max_delay       ),
    .o_reg_tbu_sys_init             ( o_reg_tbu_sys_init            ),
    .i_reg_tbu_sys_status           ( i_reg_tbu_sys_status          ),
    .o_reg_tbu_dl_pos               ( o_reg_tbu_dl_pos              ),
    .o_reg_tbu_ul_pos               ( o_reg_tbu_ul_pos              ),
    .i_reg_tbu_reverse01            ( i_reg_tbu_reverse01           ),
    .i_reg_tbu_reverse02            ( i_reg_tbu_reverse02           ),


    .i_reg_tbu_total_cnt0            ( i_reg_tbu_total_cnt0            ),
    .i_reg_tbu_total_cnt1            ( i_reg_tbu_total_cnt1            ),
    .i_reg_tbu_total_hd              ( i_reg_tbu_total_hd              ),


    .o_reg_tbu_reverse03            ( o_reg_tbu_reverse03           ),
    .o_tbu_delta_rdflag             ( o_tbu_delta_rdflag            ),
    .o_tbu_delta_rdflag1            ( o_tbu_delta_rdflag1           ),
    
    .o_reg_lowphy_phase_coef00      ( o_reg_lowphy_phase_coef00     ),
    .o_reg_lowphy_phase_coef01      ( o_reg_lowphy_phase_coef01     ),
    .o_reg_lowphy_phase_coef02      ( o_reg_lowphy_phase_coef02     ),
    .o_reg_lowphy_phase_coef03      ( o_reg_lowphy_phase_coef03     ),
    .o_reg_lowphy_phase_coef04      ( o_reg_lowphy_phase_coef04     ),
    .o_reg_lowphy_phase_coef05      ( o_reg_lowphy_phase_coef05     ),
    .o_reg_lowphy_phase_coef06      ( o_reg_lowphy_phase_coef06     ),
    .o_reg_lowphy_phase_coef07      ( o_reg_lowphy_phase_coef07     ),
    .o_reg_lowphy_phase_coef08      ( o_reg_lowphy_phase_coef08     ),
    .o_reg_lowphy_phase_coef09      ( o_reg_lowphy_phase_coef09     ),
    .o_reg_lowphy_phase_coef10      ( o_reg_lowphy_phase_coef10     ),
    .o_reg_lowphy_phase_coef11      ( o_reg_lowphy_phase_coef11     ),
    .o_reg_lowphy_phase_coef12      ( o_reg_lowphy_phase_coef12     ),
    .o_reg_lowphy_phase_coef13      ( o_reg_lowphy_phase_coef13     ),

    .o_reg_dlphy_config             ( o_reg_dlphy_config            ),
    .o_reg_dlphy_tone_offset        ( o_reg_dlphy_tone_offset       ),
    .o_reg_dlphy_tone_value         ( o_reg_dlphy_tone_value        ),
    .o_reg_dlphy_tone_en            ( o_reg_dlphy_tone_en           ),
    .i_reg_dlphy_status_ante0       ( i_reg_dlphy_status_ante0      ),
    .i_reg_dlphy_status_ante1       ( i_reg_dlphy_status_ante1      ),
    .i_reg_dlphy_status_ante2       ( i_reg_dlphy_status_ante2      ),
    .i_reg_dlphy_status_ante3       ( i_reg_dlphy_status_ante3      ),
    .o_reg_dlphy_reverse_01         ( o_reg_dlphy_reverse_01        ),
    .o_reg_dlphy_reverse_02         ( o_reg_dlphy_reverse_02        ),
    .o_reg_ulphy_testsw_ante01      ( o_reg_ulphy_testsw_ante01     ),
    .o_reg_ulphy_jesd_swap          ( o_reg_ulphy_jesd_swap     ),
    .o_reg_ulphy_reverse_01         ( o_reg_ulphy_reverse_01        ),
    .o_reg_ulphy_reverse_02         ( o_reg_ulphy_reverse_02        ),
    .o_reg_ulphy_reverse_03         ( o_reg_ulphy_reverse_03        ),
    .o_reg_ulphy_reverse_04         ( o_reg_ulphy_reverse_04        ),
    .o_reg_ulphy_reverse_05         ( o_reg_ulphy_reverse_05        ),
    .o_reg_ulphy_reverse_06         ( o_reg_ulphy_reverse_06        ),

    .o_rx_power_trigger             ( o_rx_power_trigger            ),
    .o_rx_meter_point               ( o_rx_meter_point              ),
    .i_sum_squares_n                ( i_sum_squares_n               ),

    .o_up_trans_infor               ( o_up_trans_infor              ),
    .o_up_trans_addr                ( o_up_trans_addr              ),
    .o_up_pre_point                 ( o_up_pre_point                ),
    .o_up_trans_en                  ( o_up_trans_en                ),
    .ps_ddr_trans_reg               ( ps_ddr_trans_reg              ),

    .o_reg_pcie_ctrl                ( o_reg_pcie_ctrl               ),
    .i_reg_pcie_reverse_02          ( i_reg_pcie_reverse_02         ),
    .i_reg_pcie_reverse_03          ( i_reg_pcie_reverse_03         ),
    .i_reg_pcie_reverse_04          ( i_reg_pcie_reverse_04         ),
    .i_reg_pcie_reverse_05          ( i_reg_pcie_reverse_05         ),
    .i_reg_pcie_reverse_06          ( i_reg_pcie_reverse_06         ),
    .i_reg_pcie_reverse_07          ( i_reg_pcie_reverse_07         ),
    .i_reg_pcie_reverse_08          ( i_reg_pcie_reverse_08         ),
    .i_reg_pcie_reverse_09          ( i_reg_pcie_reverse_09         ),
    .i_reg_pcie_reverse_00          ( i_reg_pcie_reverse_00         ),
    .i_reg_pcie_reverse_11          ( i_reg_pcie_reverse_11         ),
    .i_reg_pcie_reverse_12          ( i_reg_pcie_reverse_12         ),
    .i_reg_sys_status_00            ( i_reg_sys_status_00           ),
    .i_reg_tbu_max_delta_fwd        ( i_reg_tbu_max_delta_fwd ),    
    .i_reg_tbu_max_delta_dly        ( i_reg_tbu_max_delta_dly ),
    
    .tx0_nor_pwr					(tx0_nor_pwr				),
	.orx0_nor_pwr					(orx0_nor_pwr				),
	.ch0_nor_pts					(ch0_nor_pts				),
	.tx0_ref_pwr					(tx0_ref_pwr				),
	.orx0_ref_pwr					(orx0_ref_pwr				),
	.ch0_ref_pts					(ch0_ref_pts				),

	.tx1_nor_pwr					(tx1_nor_pwr				),
	.orx1_nor_pwr					(orx1_nor_pwr				),
	.ch1_nor_pts					(ch1_nor_pts				),
	.tx1_ref_pwr					(tx1_ref_pwr				),
	.orx1_ref_pwr					(orx1_ref_pwr				),
	.ch1_ref_pts					(ch1_ref_pts				),

	.tx2_nor_pwr					(tx2_nor_pwr				),
	.orx2_nor_pwr					(orx2_nor_pwr				),
	.ch2_nor_pts					(ch2_nor_pts				),
	.tx2_ref_pwr					(tx2_ref_pwr				),
	.orx2_ref_pwr					(orx2_ref_pwr				),
	.ch2_ref_pts					(ch2_ref_pts				),

	.tx3_nor_pwr					(tx3_nor_pwr				),
	.orx3_nor_pwr					(orx3_nor_pwr				),
	.ch3_nor_pts					(ch3_nor_pts				),
	.tx3_ref_pwr					(tx3_ref_pwr				),
	.orx3_ref_pwr					(orx3_ref_pwr				),
	.ch3_ref_pts					(ch3_ref_pts				) 
);
/********************************************************************/
/********************************************************************/
/********************************************************************/
reg_cfg_orx reg_cfg_chx4
(
    .wr_clk       					( clk_chx4      	) ,
    .rd_clk       					( clk            	) ,
    .rst_n        					( rst_n          	) ,

    .out_vld      					( resp_chx3_vld  ) ,
    .out_data     					( resp_chx3_data 	) ,
    .in_vld       					( cfg_chx3_vld   	) ,
    .in_data      					( cfg_chx3_data  	) ,

	.wr_flag						(wr_flag			),
	.wr_stop                        (wr_stop            ),
	.wr_addr						(wr_addr			),
	.wr_len							(wr_len				),
	.ddr_pro_comp					(wr_pro_comp		),
	.time_sample_rst_o			    (time_sample_rst_o		    ),
	.wr_chan_sel					(wr_chan_sel	    ),
    .samplebegin_utcymd_o           (samplebegin_utcymd_o),
    .samplebegin_utchms_o           (samplebegin_utchms_o),
    .time_sample_interval_o         (time_sample_interval_o),
    .time_sample_counter_o          (time_sample_counter_o),
    .time_sample_valid_o            (time_sample_valid_o),
    .time_sample_round_counter_i    (time_sample_round_counter_i),
    .tx_packet_number_max_o         (tx_packet_number_max_o),
    .tx_channel_sel_o               (tx_channel_sel_o),
    .ten_gb_tx_interval_o           (ten_gb_tx_interval_o),
    .tx_packet_len_o                (tx_packet_len_o),
    .ddr4_waddr_reg_i               (ddr4_waddr_reg_i),
    .decim_set_ok_o                       (decim_set_ok_o),
    .iq_rxfifo_data_i               (iq_rxfifo_data_i),
    .iq_rxfifo_count_i              (iq_rxfifo_count_i),
    .iq_rxfifo_rden_o               (iq_rxfifo_rden_o)
) ;
endmodule
