 
//////////////////////////////////////////////////////////////////////////////////
// Company:     HLT
//   
// Tools version    :   Vivado 2019.3
// 2023/6/12   zkj     v1.0    Initilized(zu6cg)
//////////////////////////////////////////////////////////////////////////////////
  
module pre_top (

//9026-jesd
    //must signal
    input               ref_clk_p       ,
    input               ref_clk_n       ,

    input               sysref_p        ,
    input               sysref_n        ,
    
    output              rx_sync_p       , //framer0
    output              rx_sync_n       ,
    output              rx_sync_1_p     , //framer1
    output              rx_sync_1_n     ,
    //output              rx_sync_2_p       , //framer2
    //output              rx_sync_2_n       ,

    input               tx_sync_p       ,  //deframer0
    input               tx_sync_n       ,
    input               tx_sync_1_p     ,  //deframer1
    input               tx_sync_1_n     ,
//    output              sysref_out_p    ,
//    output              sysref_out_n    ,

    input  [3:0]        rxn_in          ,
    input  [3:0]        rxp_in          ,
    output [3:0]        txn_out         ,
    output [3:0]        txp_out         ,

//from cpld 10ms pulse
//    input               pulse_in        ,
    input               pps_clk_p       ,
    input               pps_clk_n       ,
//    input               i_pp1s_hd       ,


    output              rx_0_en         ,
    output              rx_1_en         ,
    output              rx_2_en         ,
    output              rx_3_en         ,

    output              orx_0_en        ,
    output              orx_1_en        ,
    output              orx_2_en        ,
    output              orx_3_en        ,

    output              tx_0_en         ,
    output              tx_1_en         ,
    output              tx_2_en         ,
    output              tx_3_en         ,

    output              adrv_gpio_00    ,
    output              adrv_gpio_01    ,
    output              adrv_gpio_02    ,
    output              adrv_gpio_03    ,
    output              adrv_gpio_04    ,
    output              adrv_gpio_05    ,


//power amplifier interface
    output              txvon_0         ,
    output              rxvon_0         ,
    output              rxagc_0         ,  //set "1"
    output              txvon_1         ,
    output              rxvon_1         ,
    output              rxagc_1         ,
    output              txvon_2         ,
    output              rxvon_2         ,
    output              rxagc_2         ,
    output              txvon_3         ,
    output              rxvon_3         ,
    output              rxagc_3         ,

    output              fb_ctr_0        ,
    output              fb_ctr_1        ,
    output              fb_ctr_2        ,
 
	input               c0_sys_clk_p	,
    input               c0_sys_clk_n	,
    output              c0_ddr4_act_n	,
    output [16:0]       c0_ddr4_adr		,
    output [1:0]        c0_ddr4_ba		,
    output [0:0]        c0_ddr4_bg		,
    output [0:0]        c0_ddr4_cke		,
    output [0:0]        c0_ddr4_odt		,
    output [0:0]        c0_ddr4_cs_n	,
    output [0:0]        c0_ddr4_ck_t	,
    output [0:0]        c0_ddr4_ck_c	,
    output              c0_ddr4_reset_n	,
    inout  [3:0]        c0_ddr4_dm_dbi_n,
    inout  [31:0]       c0_ddr4_dq		,
    inout  [3:0]        c0_ddr4_dqs_t	,
    inout  [3:0]        c0_ddr4_dqs_c	,
    input						sfp_refclkp,
	input						sfp_refclkn,
	output            			sfp_txp,
	output            			sfp_txn,
	input             			sfp_rxp,
	input             			sfp_rxn,
	//
	input                gnss_uart_rx_i,
	output               gnss_uart_tx_o,
	input                gnss_pps_i,
	//
	output                fiber_disable_o,
	//
//	output               mixer_sdi_o,
//	input                mixer_sdo_i,
//	output               mixer_sck_o,
//	output               mixer_ss_o,
	//for shanghaibogong antenna
	input                up_converter_txd_i, 
	output               up_converter_txd_o,
	
	input                ft_uart_rxd0_i, //GPIO3
	output               ft_uart_txd0_o,//GPIO4
	//for Ku up converter.
	input                ft_uart_rxd1_i,//GPIO1
	output               ft_uart_txd1_o,//GPIO2
//	output rf_gpio0,
//	output rf_gpio1,
	
	//for LMX2594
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
  // PCIe interface
  output          PCI0_RST_N,
  input           PCI0_CLK_P,
  input           PCI0_CLK_N,
  output   [3:0]  PCI0_EXP_TXP,
  output   [3:0]  PCI0_EXP_TXN,
  input    [3:0]  PCI0_EXP_RXP,
  input    [3:0]  PCI0_EXP_RXN
);
//
wire uart_cmd1_o;
wire ku_up_converter_enable;
//assign ft_uart_txd1_o=uart_cmd1_o&up_converter_txd_i;
//assign up_converter_txd_o=ft_uart_rxd1_i;

assign gnss_uart_tx_o=ku_up_converter_enable?1'b1:ft_uart_rxd1_i;
//assign up_converter_txd_o=ku_up_converter_enable? uart_cmd1_o:ft_uart_rxd1_i;
//assign up_converter_txd_o= uart_cmd1_o; //bhz 20260424
assign ft_uart_txd1_o=ku_up_converter_enable?(up_converter_txd_i):gnss_uart_rx_i;

//ila1x32 ila_upc_uart(
//    .clk(refx1_clk),
//    .probe0({up_converter_txd_o, up_converter_txd_i})
//);
//assign fiber_disable_o=1'b0;
localparam          EMIO_NUM    = 2    ;

/*
wire            rx_sync_1_p         ; //framer1
wire            rx_sync_1_n         ;
wire            rx_sync_2_p         ; //framer2
wire            rx_sync_2_n         ;
*/

wire            refx1_clk           ;
wire            refx2_clk           ;
wire            refx4_clk           ;
wire [2:0]      fb_ctrl             ;
wire            orx_0_en_reg        ;
wire            fre_modfy_flag      ;
wire            amp_ver_flag        ;
wire [7:0]      srx_cfg_user        ;
wire [15:0]     srx_cfg_vld         ;

wire 	     	realign_rst         ;
wire [16:0]     jesd_rx_type        ;
wire [7:0]     	fb_mode_corss       ;
reg [7:0]     	tx_orx_map        	;

wire 	     	rst_sync_2r         ;
reg 	     	rst_sync_r         	;
reg 	     	rst_sync         	;

wire [16:0]     jesd_rx_err         ;

//wire [127:0]    cfr_tx_tdata        ;
//wire            cfr_tx_tvalid       ;

reg [127:0]    cfr_tx_tdata        	;
reg            cfr_tx_tvalid       	;

wire            cfr_axis_tready     ;

wire [127:0]    rx_data             ;
wire            rx_valid            ;

wire [63:0]    	orx_tdata            ;
wire [7:0]    	orx_tuser            ;
wire            orx_tvalid           ;
wire [63:0]    	orx_decim_5_8_tdata  ;
wire            orx_decim_5_8_tvalid ;
wire [63:0]    	orx_decim_1_2_tdata  ;
wire            orx_decim_1_2_tvalid ;
wire [31:0] 	ps_rf_data	          ;
wire 			ps_rf_en			  ;
//wire          tx_tready           ; //204b tx_tready signal

wire            tx_sync_0       ;
wire            tx_sync_1       ;

wire            rx_sync         ;
wire            rx_sync_1       ;
//wire            rx_sync_2       ;

wire            sysref          ;
wire            ref_clk         ;
wire            ref_clk_d2_i    ;
//wire          ref_clk_d2_o    ;
wire            ref_clk_d2      ;
wire            gt_powergood    ;
//wire [1:0]        spi_scsn        ;
//wire            sysref_out      ;

wire            txoutclk        ;
wire            rxoutclk        ;
wire            rx_core_clk     ;
wire            tx_core_clk     ;

wire [63:0]        tx0_nor_pwr	;
wire [63:0]       orx0_nor_pwr	;
wire [31:0]        ch0_nor_pts	;
wire [63:0]        tx0_ref_pwr	;
wire [63:0]       orx0_ref_pwr	;
wire [31:0]        ch0_ref_pts	;
wire [63:0]        tx1_nor_pwr	;
wire [63:0]       orx1_nor_pwr	;
wire [31:0]        ch1_nor_pts	;
wire [63:0]        tx1_ref_pwr	;
wire [63:0]       orx1_ref_pwr	;
wire [31:0]        ch1_ref_pts	;
wire [63:0]        tx2_nor_pwr	;
wire [63:0]       orx2_nor_pwr	;
wire [31:0]        ch2_nor_pts	;
wire [63:0]        tx2_ref_pwr	;
wire [63:0]       orx2_ref_pwr	;
wire [31:0]        ch2_ref_pts	;
wire [63:0]        tx3_nor_pwr	;
wire [63:0]       orx3_nor_pwr	;
wire [31:0]        ch3_nor_pts	;
wire [63:0]        tx3_ref_pwr	;
wire [63:0]       orx3_ref_pwr	;
wire [31:0]        ch3_ref_pts	;

wire [49:0]     gpio_i          ;
wire [49:0]     gpio_o          ;
wire [49:0]     gpio_t          ;
wire [1:0]      led_test_0      ;

wire            pps_clk_i       ;
wire            pps_clk         ;
wire            pulse_clk       ;

wire [1:0]      mode_type       ;
wire [19:0]     slot_mask       ;
wire [31:0]     symbol_mask     ;
wire [7:0]      fb_mode         ;
wire [11:0]     orx_cal_sel     ;
wire [7:0]      rx_tx_enable    ;
wire [15:0]     sw_point        ;
wire [15:0]     sw_point_up     ;
wire            ms10_flag       ;
wire            mm2s_reset_n    ;
wire            s2mm_reset_n    ;
wire            slot_pulse      ;
wire            symbol_pulse    ;
wire            ms10_pulse      ;

wire	[31:0]	tx_rf_num		;
wire	[31:0]	rx_rf_num		;
wire	[31:0]	sts_ms10_cfg		;
wire		    sts_clr		        ;
wire	[31:0] 	cpld_cnt_max		;
wire	[31:0] 	cpld_cnt_min		;
wire	[15:0] 	cpld_err_cnt		;

wire [48:0]     axi_araddr      ;
wire [1:0]      axi_arburst     ;
wire [3:0]      axi_arcache     ;
wire [5:0]      axi_arid        ;
wire [7:0]      axi_arlen       ;
wire            axi_arlock      ;
wire [2:0]      axi_arprot      ;
wire [3:0]      axi_arqos       ;
wire            axi_arready     ;
wire [2:0]      axi_arsize      ;
wire            axi_aruser      ;
wire            axi_arvalid     ;
wire [127:0]    axi_rdata       ;
wire [5:0]      axi_rid         ;
wire            axi_rlast       ;
wire            axi_rready      ;
wire [1:0]      axi_rresp       ;
wire            axi_rvalid      ;

wire            tm_pp_vld       ;
wire [15:0]     tm_adv_point    ;
wire            tm_start_flag   ;   
wire            tm_once_mode  ;   

wire [63:0]     tm_len          ;
wire [31:0]     tm_gap_cycle    ;
wire            tm_skip_32b_mode;
wire            tm_half_rate_mode;

wire [0:2]      peripheral_reset;
wire            mb_reset        ;
wire            m122_rst        ;
wire            m245_rst        ;
wire            m491_rst        ;
wire            m122_mbrst		;
wire            m200_mbrst		;

wire [127:0]    axis_mm2s_tdata ;
wire [15:0]     axis_mm2s_tkeep ;
wire            axis_mm2s_tlast ;
wire            axis_mm2s_tready;
wire            axis_mm2s_tvalid;
wire [127:0]    axis_s2mm_tdata ;
wire [15:0]     axis_s2mm_tkeep ;
wire            axis_s2mm_tlast ;
wire            axis_s2mm_tready;
wire            axis_s2mm_tvalid;
wire [0:0]      out_vld         ;
wire [31:0]     out_data        ;
wire [31:0]     i_tm_coe        ;
/*
wire  [14:0]    dl_pcie_check_0_addr ;
wire            dl_pcie_check_0_clk  ;
wire  [31:0]    dl_pcie_check_0_din  ;
wire  [31:0]    dl_pcie_check_0_dout ;
wire            dl_pcie_check_0_en   ;
wire            dl_pcie_check_0_rst  ;
wire  [3:0]     dl_pcie_check_0_we   ;
*/
wire  [14:0]   telemetry_addr ;
wire           telemetry_clk  ;
wire  [31:0]   telemetry_din  ;
wire  [63:0]   telemetry_dout ;
wire           telemetry_en   ;
wire           telemetry_rst  ;
wire  [3:0]    telemetry_we   ;
//wire            ps_uart1_rxd   ;
//wire            ps_uart1_txd   ;

wire [48:0]     axi_s_awaddr    ;
wire [1:0]      axi_s_awburst   ;
wire [3:0]      axi_s_awcache   ;
wire [5:0]      axi_s_awid      ;
wire [7:0]      axi_s_awlen     ;
wire            axi_s_awlock    ;
wire [2:0]      axi_s_awprot    ;
wire [3:0]      axi_s_awqos     ;
wire            axi_s_awready   ;
wire [2:0]      axi_s_awsize    ;
wire            axi_s_awuser    ;
wire            axi_s_awvalid   ;

wire [127:0]    axi_s_wdata     ;
wire            axi_s_wlast     ;
wire            axi_s_wready    ;
wire [15:0]     axi_s_wstrb     ;
wire            axi_s_wvalid    ;

wire  [5:0]     axi_s_bid       ;
wire            axi_s_bready    ;
wire  [1:0]     axi_s_bresp     ;
wire            axi_s_bvalid    ;


wire [48:00]    axi_awaddr      ;
wire [01:00]    axi_awburst     ;
wire [03:00]    axi_awcache     ;
wire [05:00]    axi_awid        ;
wire [07:00]    axi_awlen       ;
wire            axi_awlock      ;
wire [02:00]    axi_awprot      ;
wire [03:00]    axi_awqos       ;
wire            axi_awready     ;
wire [02:00]    axi_awsize      ;
wire            axi_awuser      ;
wire            axi_awvalid     ;

wire [127:00]   axi_wdata       ;
wire            axi_wlast       ;
wire            axi_wready      ;
wire [15:00]    axi_wstrb       ;
wire            axi_wvalid      ;

wire [05:00]    axi_bid         ;
wire [00:00]    axi_bready      ;
wire [01:00]    axi_bresp       ;
wire [00:00]    axi_bvalid      ;

wire            clk_1x_out       ;
wire            rd_vld           ;
wire [31:0]     rd_data          ;
wire            wr_rd_vld        ;
wire [42:0]     wr_rd_data       ;


wire            pcie_user_clk    ;
wire            pcie_reset       ;
wire            axi_aresetn      ;
wire  [127:0]   o_cap_data       ; // capture
wire  [000:0]   o_cap_dvld       ; // capture
wire  [000:0]   o_cap_dlst       ; // capture

wire  [031:0]   reg_lowphy_ducfg ;

wire  [031:0]   l_phy2jesd_data0 ;
wire  [031:0]   l_phy2jesd_data1 ;
wire  [031:0]   l_phy2jesd_data2 ;
wire  [031:0]   l_phy2jesd_data3 ;
wire            l_phy2jesd_dvld  ;

wire  [031:0]   l_jesd_data_a0   ;
wire  [031:0]   l_jesd_data_a1   ;
wire  [031:0]   l_jesd_data_a2   ;
wire  [031:0]   l_jesd_data_a3   ;
wire            l_jesd_frme_iq   ;

//tbu
wire           cpld_frame10ms_hd ;
reg   [10:0]   i_ref_fram_num    ;
wire           ref_frame10ms_hd  ;

wire  [31:0]   reg_gps_sfn       ;
wire  [31:0]   pre_fram_num       ;
wire  [31:0]   gap_cnt_10ms       ;
wire  [31:0]   reg_fram_sync     ;

wire  [31:0]   up_fram_pos       ;
wire  [10:0]   up_fram_num       ;
wire  [ 4:0]   up_slot_num       ;
wire  [ 3:0]   up_symb_num       ;
wire           up_slot_hd        ;
wire           up_symb_hd        ;
wire           up_fram_hd        ;

wire  [31:0]   dw_fram_pos       ;
wire  [10:0]   dw_fram_num       ;
wire  [ 4:0]   dw_slot_num       ;
wire  [ 3:0]   dw_symb_num       ;
wire           dw_slot_hd        ;
wire           dw_symb_hd        ;
wire           dw_fram_hd        ;


wire [10:0]    real_fram_num     ;
wire [ 4:0]    real_slot_num     ;
wire [ 3:0]    real_symb_num     ;
wire           real_slot_hd      ;
wire           real_symb_hd      ;
wire           real_fram_hd      ;
wire [31:0] 	rfsw_debug;

reg           	pulse_in		 ;

wire           rfsw_10mshd      ;
wire           o_cap_rst_n      ;
wire           lowphy_dlce      ;

//assign         sysref_out = 0    ;

assign         rxagc_0 = 1'b0    ;
assign         rxagc_1 = 1'b0    ;
assign         rxagc_2 = 1'b0    ;
assign         rxagc_3 = 1'b0    ;

//============================================================
//------------- low phy mif define
//============================================================
wire   [31:0]          reg_tbu_jitter          ;
wire   [31:0]          reg_lowphy_ctrl         ;
wire   [31:0]          reg_tbu_sys_max_delay   ;
wire   [31:0]          reg_tbu_sys_init        ;
wire   [31:0]          reg_tbu_sys_status      ;
wire   [31:0]          reg_tbu_dl_pos          ;
wire   [31:0]          reg_tbu_ul_pos          ;
wire   [31:0]          reg_tbu_reverse01       ;
wire   [31:0]          reg_tbu_reverse02       ;
wire   [31:0]          reg_tbu_reverse03       ;
wire                   reg_tbu_delta_rdflag    ;
wire                   reg_tbu_delta_rdflag1   ;

wire    [31:0]    		o_debug     			;
wire    [31:0]    		o_loop_dout 			;
wire              		o_loop_dvld 			;

wire    [127:0]       	cap_data              	;
wire    [000:0]       	cap_ready             	;
wire    [010:0]       	cap_addr              	;
wire    [000:0]       	cap_rden              	;
wire    [031:0]       	cap_info             	;

wire   [31:0]          reg_tbu_total_cnt0  ;
wire   [31:0]          reg_tbu_total_cnt1  ;
wire   [31:0]          reg_tbu_total_hd    ;

wire   [31:0]          reg_lowphy_phase_coef00 ;
wire   [31:0]          reg_lowphy_phase_coef01 ;
wire   [31:0]          reg_lowphy_phase_coef02 ;
wire   [31:0]          reg_lowphy_phase_coef03 ;
wire   [31:0]          reg_lowphy_phase_coef04 ;
wire   [31:0]          reg_lowphy_phase_coef05 ;
wire   [31:0]          reg_lowphy_phase_coef06 ;
wire   [31:0]          reg_lowphy_phase_coef07 ;
wire   [31:0]          reg_lowphy_phase_coef08 ;
wire   [31:0]          reg_lowphy_phase_coef09 ;
wire   [31:0]          reg_lowphy_phase_coef10 ;
wire   [31:0]          reg_lowphy_phase_coef11 ;
wire   [31:0]          reg_lowphy_phase_coef12 ;
wire   [31:0]          reg_lowphy_phase_coef13 ;

wire   [31:0]          reg_lowphy_config       ;
wire   [31:0]          reg_dlphy_tone_offset   ;
wire   [31:0]          reg_dlphy_tone_value    ;
wire   [31:0]          reg_dlphy_tone_en       ;

wire   [31:0]          reg_dlphy_status_ante0  ;
wire   [31:0]          reg_dlphy_status_ante1  ;
wire   [31:0]          reg_dlphy_status_ante2  ;
wire   [31:0]          reg_dlphy_status_ante3  ;

wire   [31:0]          reg_dlphy_reverse_01    ;
wire   [31:0]          reg_dlphy_reverse_02    ;

wire   [31:0]          reg_ulpre_test_iq       ;
wire   [31:0]          reg_ulphy_jesd_swap     ;

wire   [31:0]          reg_ulphy_reverse_01    ;
wire   [31:0]          reg_ulphy_reverse_02    ;
wire   [31:0]          reg_ulphy_reverse_03    ;
wire   [31:0]          reg_ulphy_reverse_04    ;
wire   [31:0]          reg_ulphy_reverse_05    ;
wire   [31:0]          reg_ulphy_reverse_06    ;


wire   [31:0]          reg_pcie_ctrl           ;
wire   [31:0]          reg_pcie_reverse_02     ;
wire   [31:0]          reg_pcie_reverse_03     ;
wire   [31:0]          reg_pcie_reverse_04     ;
wire   [31:0]          reg_pcie_reverse_05     ;
wire   [31:0]          reg_pcie_reverse_06     ;
wire   [31:0]          reg_pcie_reverse_07     ;
wire   [31:0]          reg_pcie_reverse_08     ;
wire   [31:0]          reg_pcie_reverse_09     ;
wire   [31:0]          reg_pcie_reverse_00     ;
wire   [31:0]          cap_endadd              ;
wire   [31:0]          reg_cap_status          ;
wire   [31:0]          up_trans_infor          ;
wire   [31:0]          up_trans_addr           ;
wire   [31:0]          up_pre_point            ;
wire   [31:0]          up_record_en            ;


wire [31:0]				wr_chan_sel	   	 		;
wire [31:0]				wr_test	   	 			;
wire 	   				wr_flag	   	 			;
wire                   wr_stop                  ;
wire [31:0]  			wr_addr	   	 			;
wire 	   				wr_flag_time_sample		;
wire [31:0]  			wr_addr_time_sample		;
wire 	   				wr_flag_sample 			;
wire [31:0]  			wr_addr_sample 			;
wire [39:0]   			wr_len	   				;
wire   					wr_pro_comp	   			;
wire 					rd_pro_comp	   			;
wire [31:0]             time_sample_round_counter;

assign wr_flag = wr_flag_time_sample|wr_flag_sample;
assign wr_addr = wr_flag_time_sample? wr_addr_time_sample:wr_addr_sample;

wire   [0:0]           o_rx_power_trigger      	;
wire   [15:0]          o_rx_meter_point        	;
wire   [63:0]          i_sum_squares_n         	;

wire					pwr_sts_flag			;
wire	[7:0]			pwr_sts_infor			;
wire	[31:0]			pwr_orx_data			;
wire	[127:0]			pwr_tx_data				;
wire   [31:0]          reg_sys_status_00     	;
wire   [31:0]          reg_sys_status_00_cdc 	;
wire   [31:0]          reg_sys_status_01     	;
wire   [31:0]          reg_sys_status_02     	;
wire   [31:0]          reg_tbu_max_delta_fwd 	;
wire   [31:0]          reg_tbu_max_delta_dly 	;

reg [23:0]				pp10ms_cnt				;
reg [7:0]				pp10ms_shift			;
reg 					pp10ms_pulse			;

wire        	 	 	rx_ant0_flag  			;
wire   [031:0] 			rx_filter_data    		;

//IBUF   sys_reset_n_ibuf (.O(sys_reset_c), .I(!sysrst));

always @(posedge refx1_clk) begin
	if(m122_rst)
		pp10ms_cnt <= 'd0;
	else if(pp10ms_cnt == 24'd1228799)
		pp10ms_cnt <= 'd0;
	else
		pp10ms_cnt <= pp10ms_cnt + 1'b1;
end
always @(posedge refx1_clk) begin
	if(pp10ms_cnt == 24'd1228799)
		pp10ms_shift <= 8'h1;
	else
		pp10ms_shift <= pp10ms_shift << 1;
end
always @(posedge refx1_clk) begin
	pp10ms_pulse 	<= |pp10ms_shift	;
	pulse_in 		<= pp10ms_pulse		;
end

// PCIe reset signal
wire           pci_rst_n_c;
wire           nvme0_clk;
wire           nvme0_rstn;
wire           nvme0_irq;
wire   [95:0]  dna_val;
wire   [31:0]  dna;
wire           lic_okay;
reg            lic_okay_d;
wire           dna_we = lic_okay - lic_okay_d;

// AXI-Lite Bus Slave interface
wire           nvme0_axi_lite_clk;
wire           nvme0_axi_lite_rstn;
wire   [31:0]  nvme0_axi_lite_awaddr;
wire           nvme0_axi_lite_awvalid;
wire           nvme0_axi_lite_awready;
wire   [31:0]  nvme0_axi_lite_wdata;
wire           nvme0_axi_lite_wvalid;
wire           nvme0_axi_lite_wready;
wire    [1:0]  nvme0_axi_lite_bresp;
wire           nvme0_axi_lite_bvalid;
wire           nvme0_axi_lite_bready;
wire   [31:0]  nvme0_axi_lite_araddr;
wire           nvme0_axi_lite_arvalid;
wire           nvme0_axi_lite_arready;
wire   [31:0]  nvme0_axi_lite_rdata;
wire    [1:0]  nvme0_axi_lite_rresp;
wire           nvme0_axi_lite_rvalid;
wire           nvme0_axi_lite_rready;

// NHC AXI Bus Master interface
wire    [3:0]  nvme0_axi_awid;
wire   [63:0]  nvme0_axi_awaddr;
wire    [7:0]  nvme0_axi_awlen;
wire    [2:0]  nvme0_axi_awsize;
wire    [1:0]  nvme0_axi_awburst;
wire           nvme0_axi_awvalid;
wire           nvme0_axi_awready;
wire  [255:0]  nvme0_axi_wdata;
wire   [31:0]  nvme0_axi_wstrb;
wire           nvme0_axi_wlast;
wire           nvme0_axi_wvalid;
wire           nvme0_axi_wready;
wire    [3:0]  nvme0_axi_bid;
wire    [1:0]  nvme0_axi_bresp;
wire           nvme0_axi_bvalid;
wire           nvme0_axi_bready;
wire    [3:0]  nvme0_axi_arid;
wire   [63:0]  nvme0_axi_araddr;
wire    [7:0]  nvme0_axi_arlen;
wire    [2:0]  nvme0_axi_arsize;
wire    [1:0]  nvme0_axi_arburst;
wire           nvme0_axi_arvalid;
wire           nvme0_axi_arready;
wire    [3:0]  nvme0_axi_rid;
wire  [255:0]  nvme0_axi_rdata;
wire    [1:0]  nvme0_axi_rresp;
wire           nvme0_axi_rlast;
wire           nvme0_axi_rvalid;
wire           nvme0_axi_rready;

// ten G AXI Bus Master interface
wire    [3:0]  ten_gb_axi_awid;
wire   [30:0]  ten_gb_axi_awaddr;
wire    [7:0]  ten_gb_axi_awlen;
wire    [2:0]  ten_gb_axi_awsize;
wire    [1:0]  ten_gb_axi_awburst;
wire           ten_gb_axi_awvalid;
wire           ten_gb_axi_awready;
wire   [63:0]  ten_gb_axi_wdata;
wire   [31:0]  ten_gb_axi_wstrb;
wire           ten_gb_axi_wlast;
wire           ten_gb_axi_wvalid;
wire           ten_gb_axi_wready;
wire    [3:0]  ten_gb_axi_bid;
wire    [1:0]  ten_gb_axi_bresp;
wire           ten_gb_axi_bvalid;
wire           ten_gb_axi_bready;
wire    [3:0]  ten_gb_axi_arid;
wire   [30:0]  ten_gb_axi_araddr;
wire    [7:0]  ten_gb_axi_arlen;
wire    [2:0]  ten_gb_axi_arsize;
wire    [1:0]  ten_gb_axi_arburst;
wire           ten_gb_axi_arvalid;
wire           ten_gb_axi_arready;
wire    [3:0]  ten_gb_axi_rid;
wire   [63:0]  ten_gb_axi_rdata;
wire    [1:0]  ten_gb_axi_rresp;
wire           ten_gb_axi_rlast;
wire           ten_gb_axi_rvalid;
wire           ten_gb_axi_rready;
blk_mem_gen_tgIP blk_dna (
  .clka(nvme0_axi_lite_clk),    // input wire clka
  .wea(dna_we),      // input wire [0 : 0] wea
  .addra(0),  // input wire [0 : 0] addra
  .dina(dna_val[31:0]),    // input wire [15 : 0] dina
  .clkb(refx1_clk),    // input wire clkb
  .addrb(0),  // input wire [0 : 0] addrb
  .doutb(dna)  // output wire [15 : 0] doutb
);


wire                   ddr4_clk;
wire                   ddr4_aresetn;

wire [3:0]      		ddr4_axi_awid		;
wire [30:0]    			ddr4_axi_awaddr		;
wire [7:0]             	ddr4_axi_awlen		;
wire [2:0]             	ddr4_axi_awsize		;
wire [1:0]             	ddr4_axi_awburst	;
wire [3:0]             	ddr4_axi_awcache	;
wire [2:0]             	ddr4_axi_awprot		;
wire                   	ddr4_axi_awvalid	;
wire                   	ddr4_axi_awready	;

wire [255:0]   			ddr4_axi_wdata		;
wire [31:0]  			ddr4_axi_wstrb		;
wire                    ddr4_axi_wlast		;
wire                    ddr4_axi_wvalid		;
wire                    ddr4_axi_wready		;

wire                    ddr4_axi_bready		;
wire [3:0]      		ddr4_axi_bid		;
wire [1:0]              ddr4_axi_bresp		;
wire                    ddr4_axi_bvalid		;

wire [3:0]      		ddr4_axi_arid		;
wire [30:0]    			ddr4_axi_araddr		;
wire [7:0]              ddr4_axi_arlen		;
wire [2:0]              ddr4_axi_arsize		;
wire [1:0]              ddr4_axi_arburst	;
wire [3:0]              ddr4_axi_arcache	;
wire                    ddr4_axi_arvalid	;
wire                    ddr4_axi_arready	;

wire                    ddr4_axi_rready		;
wire [3:0]      		ddr4_axi_rid		;
wire [255:0]    		ddr4_axi_rdata		;
wire [1:0]              ddr4_axi_rresp		;
wire                    ddr4_axi_rlast		;
wire                    ddr4_axi_rvalid		;

wire                    init_calib_complete;
/******************************************************************************/
/*********************** Differential conversion **************************/
/******************************************************************************/
IBUFDS i_ibufds_tx_sync (
    .I      (tx_sync_p  ),
    .IB     (tx_sync_n  ),
    .O      (tx_sync_0  )
);
IBUFDS i_ibufds_tx_sync_1 (
    .I      (tx_sync_1_p    ),
    .IB     (tx_sync_1_n    ),
    .O      (tx_sync_1      )
);

OBUFDS i_obufds_rx_sync (
    .I      (rx_sync        ),
    .O      (rx_sync_p      ),
    .OB     (rx_sync_n      )
);
OBUFDS i_obufds_rx_sync_1 (
    .I      (rx_sync_1      ),
    .O      (rx_sync_1_p    ),
    .OB     (rx_sync_1_n    )
);
//OBUFDS i_obufds_rx_sync_2 (
//    .I      (rx_sync_2      ),
//    .O      (rx_sync_2_p    ),
//    .OB     (rx_sync_2_n    )
//);
//OBUFDS i_obufds_sysref_out (
//    .I      (sysref_out     ),
//    .O      (sysref_out_p   ),
//    .OB     (sysref_out_n   )
//);


IBUFDS i_ibufds_sysref (
    .I      (sysref_p   ),
    .IB     (sysref_n   ),
    .O      (sysref )
);

IBUFDS_GTE4 #
(
    //00: ODIV2=O,01:ODIV2=1/2 O,10: ODIV2 = 'b0,11:reserved
    .REFCLK_HROW_CK_SEL     (2'b01  )
)
i_ibufds_ref_clk 
(
    .CEB            (1'd0           ),
    .I              (ref_clk_p      ),
    .IB             (ref_clk_n      ),
    .O              (ref_clk        ),
    .ODIV2          (ref_clk_d2_i   )
);

BUFG_GT tx_bufg_gt_i
(
    .I       (txoutclk    ) ,
    .CE      (1'b1        ) , //0:O keep out,1: I->O
    .CEMASK  (1'b1        ) , //0:CE normal,1:CE ignore
    .CLR     (1'b0        ) , //CE is effectively High and reset is effectively Low
    .CLRMASK (1'b1        ) ,
    .DIV     (3'b000      ) , //div: Divide value is value provided plus 1
    .O       (tx_core_clk )
) ;
BUFG_GT rx_bufg_gt_i
(
    .I       (rxoutclk    ) ,
    .CE      (1'b1        ) , //0:O keep out,1: I->O
    .CEMASK  (1'b1        ) , //0:CE normal,1:CE ignore
    .CLR     (1'b0        ) , //CE is effectively High and reset is effectively Low
    .CLRMASK (1'b1        ) ,
    .DIV     (3'b000      ) , //div: Divide value is value provided plus 1
    .O       (rx_core_clk )
) ;

//wire    sys_reset_c ;
//IBUF   sys_reset_n_ibuf (.O(sys_reset_c), .I(!sysrst));

IBUFDS pps_diffclk
(
   .O     (pps_clk_i    ),
   .I     (pps_clk_p    ),
   .IB    (pps_clk_n    )
);
BUFG BUFG_inst (
    .O      (ref_clk_d2     ), // 1-bit output: Clock output.
    .I      (pps_clk_i      ) // 1-bit input: Clock input.
);


/******************************************************************************/
/****************************** PS EMIO ***********************************/
/******************************************************************************/
ad_iobuf #
(
    .DATA_WIDTH(EMIO_NUM)
)
i_iobuf (
    .dio_t  ({gpio_t[EMIO_NUM-1:0]}),
    .dio_i  ({gpio_o[EMIO_NUM-1:0]}), //dio_t==0:to PORT(dio_p),1: PORT(dio_p) is "Z"
    .dio_o  ({gpio_i[EMIO_NUM-1:0]}),
    .dio_p  ({ 
                //adrv_gpio_00  ,
                //adrv_gpio_01  ,
                //adrv_gpio_02  ,
                //adrv_gpio_03  ,
                adrv_gpio_04    ,
                adrv_gpio_05    
                //adrv_gpio_06    ,
                //adrv_gpio_07    ,
                //adrv_gpio_08    ,
                //adrv_gpio_09    ,
                //adrv_gpio_10    ,
                //adrv_gpio_11    ,
                //adrv_gpio_12    ,
                //adrv_gpio_13    

                //adrv_gpint2     ,
                //adrv_gpint1     ,
                //sysref_req  
              })
);

/******************************************************************************/
/****************************** TDD control ***********************************/
/******************************************************************************/


//============================================================
//------------- debug for rf switch
//============================================================

sym_slot_sig sym_slot_sig_u
(
    //.clk          (pulse_clk      ),
    .clk            (refx1_clk      ),
    .rst_n          (!m122_rst	    ),

    .sycle_10ms     (pulse_in       ),  // rfsw_10mshd
//  .sycle_10ms     (rfsw_10mshd    ),  // rfsw_10mshd


    .mode_type_r    (mode_type      ),
    .slot_mask_r    (slot_mask      ),
    .symbol_mask_r  (symbol_mask    ),
    .fb_mode_r      (fb_mode        ),
    .orx_cal_sel_r  (orx_cal_sel    ),
    .rx_tx_enable_r (rx_tx_enable   ),
    .sw_point_r     (sw_point       ),
    .sw_point_up    (sw_point_up    ),

    .rx_0_en        (rx_0_en        ),
    .rx_1_en        (rx_1_en        ),
    .rx_2_en        (rx_2_en        ),
    .rx_3_en        (rx_3_en        ),

    .tx_0_en        (tx_0_en        ),
    .tx_1_en        (tx_1_en        ),
    .tx_2_en        (tx_2_en        ),
    .tx_3_en        (tx_3_en        ),

    .orx_0_ctrl     (orx_0_en_reg   ),
	.orx_1_ctrl     (orx_1_en       ),
    .orx_2_ctrl     (orx_2_en       ),
    .orx_3_ctrl     (orx_3_en       ),

	.orx_1_enable   (adrv_gpio_00   ),
	.orx_3_enable   (adrv_gpio_02   ),
	.orx_1_select   (adrv_gpio_01   ),
	.orx_3_select   (adrv_gpio_03   ),

	.fb_ctr_0       (fb_ctr_0       ),
	.fb_ctr_1       (fb_ctr_1       ),
	.fb_ctr_2       (fb_ctr_2       ),

    .txvon_0        (txvon_0        ),
    .rxvon_0        (rxvon_0        ),
    .txvon_1        (txvon_1        ),
    .rxvon_1        (rxvon_1        ),
    .txvon_2        (txvon_2        ),
    .rxvon_2        (rxvon_2        ),
    .txvon_3        (txvon_3        ),
    .rxvon_3        (rxvon_3        ),

    .ms10_flag      (ms10_flag      ),
    .slot_pulse     (slot_pulse     ),
    .symbol_pulse   (symbol_pulse   ),
    .ms10_pulse     (ms10_pulse     ),
    .rfsw_debug     (rfsw_debug     ),
    
    .tx_rf_num     (tx_rf_num     ),
    .rx_rf_num     (rx_rf_num     ),
    .sts_ms10_cfg  (sts_ms10_cfg     ),
    .sts_clr       (sts_clr          ),
    .cpld_cnt_max  (cpld_cnt_max     ),
    .cpld_cnt_min  (cpld_cnt_min     ),
    .cpld_err_cnt  (cpld_err_cnt     )
);
assign orx_0_en = orx_0_en_reg  ;
/******************************************************************************/
/********************** register configuration control ************************/
/******************************************************************************/
wire [7:0]ten_gb_ethernet_mode;
wire [31:0] ten_g_rxfifo_data;
wire [9:0] ten_g_rxfifo_count;
wire ten_g_rxfifo_rden;
wire ten_g_rxfifo_rdclk;
wire [31:0] lat;
wire [31:0] lon;
wire [31:0] hae;
wire [31:0] nsat;
wire [31:0] rf_one_second_counter;
wire [31:0] rf_one_pps_interval;
wire [31:0] rf_utcymd;
wire [31:0] rf_utchms;
wire [31:0] utcymd;
wire [31:0] utchms;
wire [7:0] gnss_cmd;
wire pps_sync_required;
wire gnss_cmd_stb;
wire [31:0] time_stamp_interval_max;
wire [1:0]  tx_channel_sel;
wire [31:0] tx_packet_number_max;
wire [31:0] ten_gb_tx_interval;
wire ten_eth_tx_stb;
wire [31:0] local_ip;
wire [31:0] local_gateway;
wire [47:0] local_mac;		
wire [31:0] remote_ip;
wire [31:0] udp_port;
wire [31:0] cap_freq;	
wire [31:0] samplebegin_utcymd;
wire [31:0] samplebegin_utchms;
wire [31:0] time_sample_interval;
wire [31:0] time_sample_counter;
wire time_sample_valid;
wire time_sample_rst;
wire [31:0] tx_packet_len;
wire is_wait_gnss_pps;
wire write_ip_en;
wire [31:0] ddr4_waddr_reg;
wire        tg_ddr_tx_start;
wire [31:0] tg_ddr_tx_len;
wire [31:0] tg_ddr_tx_addr;
wire        tg_ddr_tx_comp;
wire        tg_ddr_rx_start;
wire [39:0] tg_ddr_rx_len;
wire [31:0] tg_ddr_rx_addr;
wire        tg_ddr_rx_comp;

wire [1:0]  decim_set_ok;
wire [31:0] iq_rxfifo_data;
wire [13:0] iq_rxfifo_count;
wire        iq_rxfifo_rden;
reg_cfg_top registers(
    .clk            (clk_1x_out     ), //200M
    .rst_n          (!m200_mbrst   ),

    .clk_chx1       (refx1_clk      ), //122.88M
    .clk_chx2       (refx2_clk      ), //245.76M
    .clk_chx4       (refx4_clk      ), //491.52M

    .rd_vld         (rd_vld         ),
    .rd_data        (rd_data        ),
    .wr_rd_vld      (wr_rd_vld      ),
    .wr_rd_data     (wr_rd_data     ), //[42]:wr/rd(1:wr,0:rd),[41:32]:reg(the offset is increased by 1, not 4),[31:0]:data(if read ,data is novalid)

//cfg reg out/status reg in
    .mode_type      (mode_type       ),
    .slot_mask      (slot_mask       ),
    .symbol_mask    (symbol_mask    ),
    .fb_mode        (fb_mode        ),
    .orx_cal_sel    (orx_cal_sel    ),
    .rx_tx_enable   (rx_tx_enable   ),
    .sw_point       (sw_point       ), //default: 16'd614(5us),4384/35.7(slot_time)=122.8,122.8*5=614
    .sw_point_up    (sw_point_up       ), //default: 16'd614(5us),4384/35.7(slot_time)=122.8,122.8*5=614

    .tm_pp_vld      (tm_pp_vld      ),
    .tm_adv_point   (tm_adv_point   ),
    .tm_start_flag  (tm_start_flag  ),
    .tm_once_mode   (tm_once_mode   ),
    .tm_half_rate_mode(tm_half_rate_mode    ) , //1: half-rate TM data, insert signed averages
    .tm_skip_32b_mode(tm_skip_32b_mode     ) ,
    .tm_len         (tm_len         ),
    .tm_gap_cycle       (tm_gap_cycle         ) ,
	
	.realign_rst	(realign_rst	),
	.jesd_rx_type	(jesd_rx_type	),
	.detet_sig_board(	),
    .tx_rf_num      (tx_rf_num      ),
    .rx_rf_num      (rx_rf_num      ),
	.sts_ms10_cfg   (sts_ms10_cfg     ),
	.sts_clr        (sts_clr          ),
    .cpld_cnt_max   (cpld_cnt_max     ),
    .cpld_cnt_min   (cpld_cnt_min     ),
    .cpld_err_cnt   (cpld_err_cnt     ),

    .o_reg_tbu_jitter               ( reg_tbu_jitter              ),
    .o_reg_lowphy_ctrl              ( reg_lowphy_ctrl             ),
    .o_reg_tbu_sys_max_delay        ( reg_tbu_sys_max_delay       ),
    .o_reg_tbu_sys_init             ( reg_tbu_sys_init            ),
    .i_reg_tbu_sys_status           ( reg_tbu_sys_status          ),
    .o_reg_tbu_dl_pos               ( reg_tbu_dl_pos              ),
    .o_reg_tbu_ul_pos               ( reg_tbu_ul_pos              ),
    .i_reg_tbu_reverse01            ( reg_tbu_reverse01           ),
    .i_reg_tbu_reverse02            ( reg_gps_sfn                 ),
    .o_reg_tbu_reverse03            ( reg_fram_sync               ),
    .o_tbu_delta_rdflag             ( reg_tbu_delta_rdflag        ),
    .o_tbu_delta_rdflag1            ( reg_tbu_delta_rdflag1       ),

    .i_reg_tbu_total_cnt0            ( reg_tbu_total_cnt0            ),
    .i_reg_tbu_total_cnt1            ( reg_tbu_total_cnt1            ),
    .i_reg_tbu_total_hd              ( reg_tbu_total_hd              ),

    .i_reg_tbu_max_delta_fwd        ( reg_tbu_max_delta_fwd       ),
    .i_reg_tbu_max_delta_dly        ( reg_tbu_max_delta_dly       ),

    .o_reg_lowphy_phase_coef00      ( reg_lowphy_phase_coef00     ),
    .o_reg_lowphy_phase_coef01      ( reg_lowphy_phase_coef01     ),
    .o_reg_lowphy_phase_coef02      ( reg_lowphy_phase_coef02     ),
    .o_reg_lowphy_phase_coef03      ( reg_lowphy_phase_coef03     ),
    .o_reg_lowphy_phase_coef04      ( reg_lowphy_phase_coef04     ),
    .o_reg_lowphy_phase_coef05      ( reg_lowphy_phase_coef05     ),
    .o_reg_lowphy_phase_coef06      ( reg_lowphy_phase_coef06     ),
    .o_reg_lowphy_phase_coef07      ( reg_lowphy_phase_coef07     ),
    .o_reg_lowphy_phase_coef08      ( reg_lowphy_phase_coef08     ),
    .o_reg_lowphy_phase_coef09      ( reg_lowphy_phase_coef09     ),
    .o_reg_lowphy_phase_coef10      ( reg_lowphy_phase_coef10     ),
    .o_reg_lowphy_phase_coef11      ( reg_lowphy_phase_coef11     ),
    .o_reg_lowphy_phase_coef12      ( reg_lowphy_phase_coef12     ),
    .o_reg_lowphy_phase_coef13      ( reg_lowphy_phase_coef13     ),
    .o_reg_dlphy_config             ( reg_lowphy_config           ),
    .o_reg_dlphy_tone_offset        ( reg_dlphy_tone_offset       ),
    .o_reg_dlphy_tone_value         ( reg_dlphy_tone_value        ),
    .o_reg_dlphy_tone_en            ( reg_dlphy_tone_en           ),
    .i_reg_dlphy_status_ante0       ( reg_dlphy_status_ante0      ),
    .i_reg_dlphy_status_ante1       ( reg_dlphy_status_ante1      ),
    .i_reg_dlphy_status_ante2       ( reg_dlphy_status_ante2      ),
    .i_reg_dlphy_status_ante3       ( reg_dlphy_status_ante3      ),
    .o_reg_dlphy_reverse_01         ( reg_dlphy_reverse_01        ),
    .o_reg_dlphy_reverse_02         ( reg_dlphy_reverse_02        ),
    .o_reg_ulphy_testsw_ante01      ( reg_ulpre_test_iq           ),
    .o_reg_ulphy_jesd_swap          ( reg_ulphy_jesd_swap         ),
    .o_reg_ulphy_reverse_01         ( reg_ulphy_reverse_01        ),
    .o_reg_ulphy_reverse_02         ( reg_ulphy_reverse_02        ),
    .o_reg_ulphy_reverse_03         ( reg_ulphy_reverse_03        ),
    .o_reg_ulphy_reverse_04         ( reg_ulphy_reverse_04        ),
    .o_reg_ulphy_reverse_05         ( reg_ulphy_reverse_05        ),
    .o_reg_ulphy_reverse_06         ( reg_ulphy_reverse_06        ),
    .o_reg_pcie_ctrl                ( reg_pcie_ctrl               ),
    .i_reg_pcie_reverse_02          ( reg_pcie_reverse_02         ),
    .i_reg_pcie_reverse_03          ( reg_pcie_reverse_03         ),
    .i_reg_pcie_reverse_04          ( reg_pcie_reverse_04         ),
    .i_reg_pcie_reverse_05          ( reg_pcie_reverse_05         ),
    .i_reg_pcie_reverse_06          ( reg_pcie_reverse_06         ),
    .i_reg_pcie_reverse_07          ( reg_pcie_reverse_07         ),
    .i_reg_pcie_reverse_08          ( reg_pcie_reverse_08         ),
    .i_reg_pcie_reverse_09          ( reg_pcie_reverse_09         ),
    .i_reg_pcie_reverse_00          ( reg_pcie_reverse_00         ),



/*
//    .i_reg_sys_status_00            (reg_sys_status_00_cdc   reg_lowphy_ctrl     ),    
    .i_reg_sys_status_00            ({{reg_sys_status_00_cdc[31] &  (!reg_lowphy_ctrl[30])}  ,reg_sys_status_00_cdc[30:0]}   ),    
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
	.ch3_ref_pts					(ch3_ref_pts				),    
*/

	.wr_test						(wr_test					), //3c10
	.wr_flag						(wr_flag_sample				),//3c00
	.wr_stop                        (wr_stop                    ),
	.wr_addr						(wr_addr_sample  			),//3c04
	.wr_len							(wr_len						),//3c08
	.wr_pro_comp					(wr_pro_comp				),//3c0c
	.wr_chan_sel					(wr_chan_sel				),//3c0c
    .time_sample_round_counter_i    (time_sample_round_counter  ),
    .pps_sync_required_o            (pps_sync_required          ),
    .i_reg_pcie_reverse_11          ( rd_pro_comp              ),//34d8
    .i_reg_pcie_reverse_12          ( ddr_calib_comp              ),//34dc
    .o_up_trans_infor               ( up_trans_infor              ),//34f0
    .o_up_trans_addr                ( up_trans_addr               ),//34f4
    .o_up_pre_point                 ( up_pre_point                ),//34f8
    .o_up_trans_en                  ( up_record_en                ),//34fc
    .ps_ddr_trans_reg               (axi_araddr                   ),//3

    .o_rx_power_trigger             ( o_rx_power_trigger          ),
    .o_rx_meter_point               ( o_rx_meter_point            ),
    .i_sum_squares_n                ( i_sum_squares_n             ),
    
    .fre_modfy_flag                 ( fre_modfy_flag             ),
    //20221010
    .amp_ver_flag                   ( amp_ver_flag               ),
    .amp_reset                      ( rf_reset                  ),
     .ten_gb_ethernet_mode_o        (ten_gb_ethernet_mode),
     .ten_g_rxfifo_data_i           (ten_g_rxfifo_data),
    .ten_g_rxfifo_count_i           (ten_g_rxfifo_count),
    .ten_g_rxfifo_rden_o            (ten_g_rxfifo_rden),
    .ten_g_rxfifo_rdclk_o           (ten_g_rxfifo_rdclk),
    .tg_ddr_tx_start_o              (tg_ddr_tx_start),
    .tg_ddr_tx_len_o                (tg_ddr_tx_len),  
    .tg_ddr_tx_addr_o               (tg_ddr_tx_addr), 
    .tg_ddr_tx_comp_i               (tg_ddr_tx_comp),
    .tg_ddr_rx_start_o              (tg_ddr_rx_start),
    .tg_ddr_rx_len_o                (tg_ddr_rx_len),  
    .tg_ddr_rx_addr_o               (tg_ddr_rx_addr), 
    .tg_ddr_rx_comp_i               (tg_ddr_rx_comp),
    //
    .dna_i(dna),
    .lat_i(lat),
    .lon_i(lon),
    .hae_i(hae),
    .nsat_i(nsat),
    .utcymd_i(utcymd),
    .utchms_i(utchms),
    .gnss_cmd_o(gnss_cmd),
    .gnss_cmd_stb_o(gnss_cmd_stb),
    .time_stamp_interval_max_o(time_stamp_interval_max),
    .tx_channel_sel_o(tx_channel_sel),
    .uart_cmd0_i(ft_uart_rxd0_i),    
    .uart_cmd1_i(up_converter_txd_i),
    .uart_cmd0_o(ft_uart_txd0_o),
    .uart_cmd1_o(up_converter_txd_o),
    .local_ip_o(local_ip),
	.local_gateway_o(local_gateway),
	.local_mac_o(local_mac),		
	.remote_ip_o(remote_ip),
	.udp_port_o(udp_port),
	.mixer_sdi_o(mixer_sdi_o),
    .mixer_sdo_i(mixer_sdo_i),
    .mixer_sck_o(mixer_sck_o),
    .mixer_ss_o(mixer_ss_o),
    .ku_up_converter_enable_o(ku_up_converter_enable),
    .fiber_disable_o(fiber_disable_o),
    .cap_freq_o(cap_freq),
    .tx_packet_number_max_o(tx_packet_number_max),
    .ten_eth_tx_stb_o(ten_eth_tx_stb),
    .ten_gb_tx_interval_o(ten_gb_tx_interval),
    .tx_packet_len_o(tx_packet_len),
    .samplebegin_utcymd_o(samplebegin_utcymd),
    .samplebegin_utchms_o(samplebegin_utchms),
    .time_sample_interval_o(time_sample_interval),
    .time_sample_counter_o(time_sample_counter),
    .time_sample_valid_o(time_sample_valid),
    .time_sample_rst_o(time_sample_rst),
    //.rf_gpio_o({rf_gpio1,rf_gpio0}),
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
	.write_ip_en_o(write_ip_en),
	//NVME USED
	.ddr4_waddr_reg_i(ddr4_waddr_reg),
	.decim_set_ok_o(decim_set_ok),
	.nvme_test_mode_o(nvme_test_mode)
);


//read_dna96 read_dna96(
//    .clk                (refx1_clk),
//    .rstn               (!m200_mbrst),
//    .dna                (),
//    .dna_valid          ()
//);

/******************************************************************************/
/********************** TM & DEBUG ************************/
/******************************************************************************/

//PS DDR write RF, related to trans_from_ps in arm
tm_dn_top tm_dn_top_u 
(
    .clk                (refx2_clk            ) , //245.76
//    .radio_clk          (refx1_clk            ) , //122.88
//    .radio_clk          (refx2_clk            ) , //122.88
    .radio_clk          (refx4_clk            ) , //491.52
    .clk_491            (refx4_clk            ) , //491.52
    .rst_n              (!m245_rst            ) , //,!m245_rst

    .tri_10ms           (ms10_flag            ) , //for align

    .tm_pp_vld          (tm_pp_vld            ) ,
    .tm_adv_point       (tm_adv_point         ) , //compensation for path delay

    .tm_start_flag      (tm_start_flag        ) ,
    .tm_once_mode       (tm_once_mode         ) ,
    .tm_len             (tm_len               ) ,
    .tm_gap_cycle       (tm_gap_cycle         ) ,
    .tm_half_rate_mode  (tm_half_rate_mode    ) , //1: half-rate TM data, insert signed averages
    .tm_skip_32b_mode   (tm_skip_32b_mode     ) ,

    .axi_araddr         (axi_araddr           ) ,
    .axi_arburst        (axi_arburst          ) ,
    .axi_arcache        (axi_arcache          ) ,
    .axi_arid           (axi_arid             ) ,
    .axi_arlen          (axi_arlen            ) ,
    .axi_arlock         (axi_arlock           ) ,
    .axi_arprot         (axi_arprot           ) ,
    .axi_arqos          (axi_arqos            ) ,
    .axi_arready        (axi_arready          ) ,
    .axi_arsize         (axi_arsize           ) ,
    .axi_aruser         (axi_aruser           ) ,
    .axi_arvalid        (axi_arvalid          ) ,

    .axi_rdata          (axi_rdata            ) ,
    .axi_rid            (axi_rid              ) ,
    .axi_rlast          (axi_rlast            ) ,
    .axi_rready         (axi_rready           ) ,
    .axi_rresp          (axi_rresp            ) ,
    .axi_rvalid         (axi_rvalid           ) ,

    .o_loop_dout        (o_loop_dout          ) ,
    .o_loop_dvld        (o_loop_dvld          ) ,

    .i_tm_coe           (reg_ulphy_reverse_04 ) ,
    .o_debug            (o_debug              ) ,
    .out_vld            (out_vld              ) ,
    .out_data           (out_data             ),
    .ps_rf_data		    (ps_rf_data	      ),
	.ps_rf_en 		    (ps_rf_en 		  )
);


/******************************************************************************/
/********************** BD design control ************************/
/******************************************************************************/

xpm_cdc_single #(
	.DEST_SYNC_FF	(4	),
	.INIT_SYNC_FF	(0	), 
	.SIM_ASSERT_CHK	(0	),
	.SRC_INPUT_REG	(0	)
)
rx_hand_reset (
	.dest_out	(rst_sync_2r	),
	.dest_clk	(rx_core_clk	),
	.src_clk	(0),
	.src_in		(realign_rst	)
);

always @(posedge rx_core_clk) begin
	rst_sync_r <= rst_sync_2r;
	rst_sync <= !rst_sync_r;
end

xpm_cdc_array_single #          (
    .DEST_SYNC_FF               ( 4  ) ,
    .INIT_SYNC_FF               ( 0  ) ,
    .SIM_ASSERT_CHK             ( 0  ) ,
    .SRC_INPUT_REG              ( 0  ) ,
    .WIDTH                      ( 17 )
)
rx_err_type       (
    .dest_out                   ( jesd_rx_type ) , 
    .dest_clk                   ( refx1_clk    ) , 
    .src_clk                    ( rx_core_clk  ) , 
    .src_in                     ( jesd_rx_err  )   

) ;
xpm_cdc_array_single #          (
    .DEST_SYNC_FF               ( 4  ) ,
    .INIT_SYNC_FF               ( 0  ) ,
    .SIM_ASSERT_CHK             ( 0  ) ,
    .SRC_INPUT_REG              ( 0  ) ,
    .WIDTH                      ( 8 )
)
fixed_txorx_map       (
    .dest_out                   ( fb_mode_corss ) , 
    .dest_clk                   ( refx4_clk    ) , 
    .src_clk                    ( refx1_clk  ) , 
    .src_in                     ( fb_mode  )   
) ;
always @(posedge refx4_clk) begin
    	tx_orx_map <= fb_mode_corss;
end

wire clk_15M;  
//ila_1x32 ila_lmx2594spi (
//	.clk(clk_15M), // input wire clk
//	.probe0({csb_1_o,sdi_1_o, sck_1_o, ce_1_o, muxout_1_i, csb_2_o, sdi_2_o, sck_2_o, ce_2_o, muxout_2_i}) // input wire [31:0] probe0
//);

dpd_jesd_wrapper  dpd_jesd_wrapper_i
(
//    .sysrst             (sys_reset_c        ),
    .sysrst             (1'b0        ),
    .led_test_0         (led_test_0         ),

    .gt_powergood       (gt_powergood       ),

    .clk_122M           (refx1_clk          ),
    .clk_245M           (refx2_clk          ),
    .clk_491M           (refx4_clk          ),
    .clk_15M            (clk_15M            ),
    .qpll0_refclk_0     (ref_clk            ),
    .qpll1_refclk_0     (ref_clk            ),
    .cpll_refclk_0      (ref_clk            ),
    .refclk_122m        (ref_clk_d2         ),

    .rx_sync            (rx_sync            ),
    .tx_sync_0          (tx_sync_0          ),
    .sysref             (sysref             ),

//to jesd
    .cfr_axis_tdata     (cfr_tx_tdata       ),
    .cfr_axis_tvalid    (cfr_tx_tvalid      ),
    .cfr_axis_tuser     (32'b0              ),  
    .cfr_axis_tready    (cfr_axis_tready    ),
    .cfr_axis_tlast     (1'b0    ),

//from jesd
	//RX
    .tx_data            (rx_data            ),
    .tx_valid           (rx_valid           ),
    //ORX
	.orx_axis_tdata     (orx_tdata     		),
	.orx_axis_tuser     (orx_tuser     		),
	.orx_axis_tvalid    (orx_tvalid    		),
	.orx_axis_tready    (1'b1            	),
	
    .rxn_in_0           (rxn_in             ),
    .rxp_in_0           (rxp_in             ),
    .txn_out_0          (txn_out            ),
    .txp_out_0          (txp_out            ),

    .txoutclk           (txoutclk           ),
    .rxoutclk           (rxoutclk           ),
    .rx_core_clk        (rx_core_clk        ),
    .tx_core_clk        (tx_core_clk        ),
    
    .emio_gpio_i        (gpio_i             ), //from PORT
    .emio_gpio_o        (gpio_o             ),
    .emio_gpio_t        (gpio_t             ), //0:in ,1:out
    
    .mb_reset           (mb_reset           ),
    .peripheral_reset   (peripheral_reset   ),
    .mb_debug_sys_rst   (1'b0               ),
     //PS data
    .axi_s_araddr       (axi_araddr         ),
    .axi_s_arburst      (axi_arburst        ),
    .axi_s_arcache      (axi_arcache        ),
    .axi_s_arid         (axi_arid           ),
    .axi_s_arlen        (axi_arlen          ),
    .axi_s_arlock       (axi_arlock         ),
    .axi_s_arprot       (axi_arprot         ),
    .axi_s_arqos        (axi_arqos          ),
    .axi_s_arready      (axi_arready        ),
    .axi_s_arsize       (axi_arsize         ),
    .axi_s_aruser       (axi_aruser         ),
    .axi_s_arvalid      (axi_arvalid        ),

    .axi_s_rdata        (axi_rdata          ),
    .axi_s_rid          (axi_rid            ),
    .axi_s_rlast        (axi_rlast          ),
    .axi_s_rready       (axi_rready         ),
    .axi_s_rresp        (axi_rresp          ),
    .axi_s_rvalid       (axi_rvalid         ),

    .axi_s_awaddr       (axi_s_awaddr       ),
    .axi_s_awburst      (axi_s_awburst      ),
    .axi_s_awcache      (axi_s_awcache      ),
    .axi_s_awid         (axi_s_awid         ),
    .axi_s_awlen        (axi_s_awlen        ),
    .axi_s_awlock       (axi_s_awlock       ),
    .axi_s_awprot       (axi_s_awprot       ),
    .axi_s_awqos        (axi_s_awqos        ),
    .axi_s_awready      (axi_s_awready      ),
    .axi_s_awsize       (axi_s_awsize       ),
    .axi_s_awuser       (axi_s_awuser       ),
    .axi_s_awvalid      (axi_s_awvalid      ),

    .axi_s_wdata        (axi_s_wdata        ),
    .axi_s_wlast        (axi_s_wlast        ),
    .axi_s_wready       (axi_s_wready       ),
    .axi_s_wstrb        (axi_s_wstrb        ),
    .axi_s_wvalid       (axi_s_wvalid       ),

    .axi_s_bid          (axi_s_bid          ),
    .axi_s_bready       (axi_s_bready       ),
    .axi_s_bresp        (axi_s_bresp        ),
    .axi_s_bvalid       (axi_s_bvalid       ),

    .M_AXIS_MM2S_tdata  (axis_mm2s_tdata    ),
    .M_AXIS_MM2S_tkeep  (axis_mm2s_tkeep    ),
    .M_AXIS_MM2S_tlast  (axis_mm2s_tlast    ),
    .M_AXIS_MM2S_tready (axis_mm2s_tready   ),
    .M_AXIS_MM2S_tvalid (axis_mm2s_tvalid   ),
    .S_AXIS_S2MM_tdata  (axis_s2mm_tdata    ),
    .S_AXIS_S2MM_tkeep  (axis_s2mm_tkeep    ),
    .S_AXIS_S2MM_tlast  (axis_s2mm_tlast    ),
    .S_AXIS_S2MM_tready (axis_s2mm_tready   ),
    .S_AXIS_S2MM_tvalid (axis_s2mm_tvalid   ),

   . BRAM_PORTA_0_addr  (telemetry_addr  ),
   . BRAM_PORTA_0_clk   (telemetry_clk   ),
   . BRAM_PORTA_0_din   (telemetry_din   ),
   . BRAM_PORTA_0_dout  (0),
   . BRAM_PORTA_0_en    (telemetry_en    ),
   . BRAM_PORTA_0_rst   (telemetry_rst   ),
   . BRAM_PORTA_0_we    (telemetry_we    ),
   
//   . uart1_rxd           (ps_uart1_rxd    ),   //in
//   . uart1_txd           (ps_uart1_txd    ),   //out

    .clk_1x_out         (clk_1x_out         ),
    .rd_vld             (rd_vld             ),
    .rd_data            (rd_data            ),
    .wr_rd_vld          (wr_rd_vld          ),
    .wr_rd_data         (wr_rd_data         ),//[42]:wr/rd(1:wr,0:rd),[41:32]:reg(the offset is increased by 1, not 4),[31:0]:data(if read ,data is novalid)

//    .orx_1_enable       (adrv_gpio_00       ),
//    .orx_3_enable       (adrv_gpio_02       ),
//    .orx_1_select       (adrv_gpio_01       ),
//    .orx_3_select       (adrv_gpio_03       ),

    .fb_ctrl            (fb_ctrl            ),
    .fre_modfy_flag     (fre_modfy_flag     ),
    .tx_orx_map         (tx_orx_map         ),
    .orx_0_flag         (orx_0_en_reg       ),
//    .orx_1_ctrl         (orx_1_en           ),
	
    .srx_cfg_vld        (srx_cfg_vld        ),
    .srx_cfg_user       (srx_cfg_user       ),
    .rx_tx_enable       (rx_tx_enable       ),
    .mm2s_reset_n       (mm2s_reset_n       ),
    .s2mm_reset_n       (s2mm_reset_n       ),
    
    .rx_power_trigger   ( o_rx_power_trigger ),
    .rx_meter_point     ( o_rx_meter_point   ),
    .rx_sum_square      ( i_sum_squares_n    ),
//power statistics
	.pwr_sts_flag		(pwr_sts_flag		),
	.pwr_sts_infor		(pwr_sts_infor		),
	.pwr_orx_data		(pwr_orx_data		),
	.pwr_tx_data		(pwr_tx_data		),
	
	.rst_sync        	(rst_sync       	),
    .jesd_rx_err        (jesd_rx_err        ),
    // NVMe
    .nvme0_irq             (nvme0_irq),
    .nvme0_axi_lite_clk    (nvme0_axi_lite_clk), // mutst be 100MHz due to DNA circurt
    .nvme0_axi_lite_rstn   (nvme0_axi_lite_rstn),
    .nvme0_clk             (nvme0_clk),          // > 200 Mhz
    .nvme0_srst            (nvme0_srst),
    .nvme0_axi_lite_awaddr (nvme0_axi_lite_awaddr),
    .nvme0_axi_lite_awvalid(nvme0_axi_lite_awvalid),
    .nvme0_axi_lite_awready(nvme0_axi_lite_awready),
    .nvme0_axi_lite_wdata  (nvme0_axi_lite_wdata),
    .nvme0_axi_lite_wvalid (nvme0_axi_lite_wvalid),
    .nvme0_axi_lite_wready (nvme0_axi_lite_wready),
    .nvme0_axi_lite_bresp  (nvme0_axi_lite_bresp),
    .nvme0_axi_lite_bvalid (nvme0_axi_lite_bvalid),
    .nvme0_axi_lite_bready (nvme0_axi_lite_bready),
    .nvme0_axi_lite_araddr (nvme0_axi_lite_araddr),
    .nvme0_axi_lite_arvalid(nvme0_axi_lite_arvalid),
    .nvme0_axi_lite_arready(nvme0_axi_lite_arready),
    .nvme0_axi_lite_rdata  (nvme0_axi_lite_rdata),
    .nvme0_axi_lite_rresp  (nvme0_axi_lite_rresp),
    .nvme0_axi_lite_rvalid (nvme0_axi_lite_rvalid),
    .nvme0_axi_lite_rready (nvme0_axi_lite_rready),
    // NHC AXI Bus interface
    .nvme0_axi_awid    (nvme0_axi_awid    ),
    .nvme0_axi_awaddr  (nvme0_axi_awaddr  ),
    .nvme0_axi_awlen   (nvme0_axi_awlen   ),
    .nvme0_axi_awsize  (nvme0_axi_awsize  ),
    .nvme0_axi_awburst (nvme0_axi_awburst ),
    .nvme0_axi_awvalid (nvme0_axi_awvalid ),
    .nvme0_axi_awready (nvme0_axi_awready ),
    .nvme0_axi_wdata   (nvme0_axi_wdata   ),
    .nvme0_axi_wstrb   (nvme0_axi_wstrb   ),
    .nvme0_axi_wlast   (nvme0_axi_wlast   ),
    .nvme0_axi_wvalid  (nvme0_axi_wvalid  ),
    .nvme0_axi_wready  (nvme0_axi_wready  ),
    .nvme0_axi_bid     (nvme0_axi_bid     ),
    .nvme0_axi_bresp   (nvme0_axi_bresp   ),
    .nvme0_axi_bvalid  (nvme0_axi_bvalid  ),
    .nvme0_axi_bready  (nvme0_axi_bready  ),
    .nvme0_axi_arid    (nvme0_axi_arid    ),
    .nvme0_axi_araddr  (nvme0_axi_araddr  ),
    .nvme0_axi_arlen   (nvme0_axi_arlen   ),
    .nvme0_axi_arsize  (nvme0_axi_arsize  ),
    .nvme0_axi_arburst (nvme0_axi_arburst ),
    .nvme0_axi_arvalid (nvme0_axi_arvalid ),
    .nvme0_axi_arready (nvme0_axi_arready ),
    .nvme0_axi_rid     (nvme0_axi_rid     ),
    .nvme0_axi_rdata   (nvme0_axi_rdata   ),
    .nvme0_axi_rresp   (nvme0_axi_rresp   ),
    .nvme0_axi_rlast   (nvme0_axi_rlast   ),
    .nvme0_axi_rvalid  (nvme0_axi_rvalid  ),
    .nvme0_axi_rready  (nvme0_axi_rready  ),
    // ten G AXI Bus interface
    .ten_gb_axi_awid    (ten_gb_axi_awid    ),
    .ten_gb_axi_awaddr  ({32'h00000004,{1'b0, ten_gb_axi_awaddr}}  ),
    .ten_gb_axi_awlen   (ten_gb_axi_awlen   ),
    .ten_gb_axi_awsize  (ten_gb_axi_awsize  ),
    .ten_gb_axi_awburst (ten_gb_axi_awburst ),
    .ten_gb_axi_awvalid (ten_gb_axi_awvalid ),
    .ten_gb_axi_awready (ten_gb_axi_awready ),
    .ten_gb_axi_wdata   (ten_gb_axi_wdata   ),
    .ten_gb_axi_wstrb   (ten_gb_axi_wstrb   ),
    .ten_gb_axi_wlast   (ten_gb_axi_wlast   ),
    .ten_gb_axi_wvalid  (ten_gb_axi_wvalid  ),
    .ten_gb_axi_wready  (ten_gb_axi_wready  ),
    .ten_gb_axi_bid     (ten_gb_axi_bid     ),
    .ten_gb_axi_bresp   (ten_gb_axi_bresp   ),
    .ten_gb_axi_bvalid  (ten_gb_axi_bvalid  ),
    .ten_gb_axi_bready  (ten_gb_axi_bready  ),
    .ten_gb_axi_arid    (ten_gb_axi_arid    ),
    .ten_gb_axi_araddr  ({32'h00000004,{1'b0, ten_gb_axi_araddr}}  ),
    .ten_gb_axi_arlen   (ten_gb_axi_arlen   ),
    .ten_gb_axi_arsize  (ten_gb_axi_arsize  ),
    .ten_gb_axi_arburst (ten_gb_axi_arburst ),
    .ten_gb_axi_arvalid (ten_gb_axi_arvalid ),
    .ten_gb_axi_arready (ten_gb_axi_arready ),
    .ten_gb_axi_rid     (ten_gb_axi_rid     ),
    .ten_gb_axi_rdata   (ten_gb_axi_rdata   ),
    .ten_gb_axi_rresp   (ten_gb_axi_rresp   ),
    .ten_gb_axi_rlast   (ten_gb_axi_rlast   ),
    .ten_gb_axi_rvalid  (ten_gb_axi_rvalid  ),
    .ten_gb_axi_rready  (ten_gb_axi_rready  ),
    //DDR4 interface
    .init_calib_complete            (init_calib_complete),
    .c0_sys_clk_p		(c0_sys_clk_p		),
	.c0_sys_clk_n		(c0_sys_clk_n		),
	.c0_ddr4_act_n		(c0_ddr4_act_n		),
	.c0_ddr4_adr		(c0_ddr4_adr		),
	.c0_ddr4_ba			(c0_ddr4_ba			),
	.c0_ddr4_bg			(c0_ddr4_bg			),
	.c0_ddr4_cke		(c0_ddr4_cke		),
	.c0_ddr4_odt		(c0_ddr4_odt		),
	.c0_ddr4_cs_n		(c0_ddr4_cs_n		),
	.c0_ddr4_ck_t		(c0_ddr4_ck_t		),
	.c0_ddr4_ck_c		(c0_ddr4_ck_c		),
	.c0_ddr4_reset_n	(c0_ddr4_reset_n	),
	.c0_ddr4_dm_n	    (c0_ddr4_dm_dbi_n	),
	.c0_ddr4_dq			(c0_ddr4_dq			),
	.c0_ddr4_dqs_t		(c0_ddr4_dqs_t		),
	.c0_ddr4_dqs_c		(c0_ddr4_dqs_c		),
	//DDR ctrl to PL DDR
	.ddr4_clk(ddr4_clk),
    .ddr4_aresetn(ddr4_aresetn),
	.ddr4_axi_awid						(ddr4_axi_awid			),
	.ddr4_axi_awaddr					({32'h00000004,{1'b0, ddr4_axi_awaddr}}),
	.ddr4_axi_awlen						(ddr4_axi_awlen			),
	.ddr4_axi_awsize					(ddr4_axi_awsize		),
	.ddr4_axi_awburst					(ddr4_axi_awburst		),
//	.ddr4_axi_wlock						(ddr4_axi_wlock			),
	.ddr4_axi_awcache					(ddr4_axi_awcache		),
	.ddr4_axi_awprot					(ddr4_axi_awprot		),
	.ddr4_axi_awvalid					(ddr4_axi_awvalid		),
	.ddr4_axi_awready					(ddr4_axi_awready		), 
	
//	.axi_wd_wid						    (ddr4_axi_wwid			),
	.ddr4_axi_wdata					    (ddr4_axi_wdata			),
	.ddr4_axi_wstrb					    (ddr4_axi_wstrb			),
	.ddr4_axi_wlast					    (ddr4_axi_wlast			),  
	.ddr4_axi_wvalid					(ddr4_axi_wvalid		),
	.ddr4_axi_wready					(ddr4_axi_wready		),
	
	
	.ddr4_axi_bid					    (ddr4_axi_bid			),
	.ddr4_axi_bresp					    (ddr4_axi_bresp			),
	.ddr4_axi_bvalid					(ddr4_axi_bvalid		),
	.ddr4_axi_bready					(ddr4_axi_bready		),

	.ddr4_axi_arready					(ddr4_axi_arready		),
	.ddr4_axi_arid						(ddr4_axi_arid			),
	.ddr4_axi_araddr					({32'h00000004,{1'b0, ddr4_axi_araddr}}),
	.ddr4_axi_arlen						(ddr4_axi_arlen			),
	.ddr4_axi_arsize					(ddr4_axi_arsize		),
	.ddr4_axi_arburst					(ddr4_axi_arburst		),
	.ddr4_axi_arlock					(ddr4_axi_arlock		),
	.ddr4_axi_arcache					(ddr4_axi_arcache		),
	.ddr4_axi_arprot					(ddr4_axi_arprot		),
	.ddr4_axi_arvalid					(ddr4_axi_arvalid		),

	.ddr4_axi_rid					    (ddr4_axi_rid			),
	.ddr4_axi_rresp					    (ddr4_axi_rresp			),
	.ddr4_axi_rvalid					(ddr4_axi_rvalid		),
	.ddr4_axi_rdata					    (ddr4_axi_rdata			),
	.ddr4_axi_rlast					    (ddr4_axi_rlast			),
	.ddr4_axi_rready					(ddr4_axi_rready		)      
);
//assign fb_ctr_0 = fb_ctrl[1];
//assign fb_ctr_1 = fb_ctrl[0];
//assign fb_ctr_2 = fb_ctrl[2];

ul_rx_top ul_rx_top_u
(
	.clk_491         	(refx4_clk         	),
	.clk_245          	(refx2_clk          ),
	.rst_245          	(m245_rst          	),

	.i_jesd_data0   	(rx_data[31:0]   	),
	.i_jesd_data1   	(rx_data[63:32]   	),
	.i_jesd_data2   	(rx_data[95:64]   	),
	.i_jesd_data3   	(rx_data[127:96]   	),

	.o_ant0_flag  		(rx_ant0_flag  		), //ant0 flag
	.o_filter_data    	(rx_filter_data    	)//0-1-2-3
);


reset reset_u
(
    .asyn_rst   		(peripheral_reset   ),  
    .mb_rst_d   		(mb_reset           ),

    .clk_200m   		(clk_1x_out          ),
    .clk_122m   		(refx1_clk          ),
    .clk_245m   		(refx2_clk          ),
    .clk_491m   		(refx4_clk          ),

    .m122_mbrst 		(m122_mbrst         ),
    .m200_mbrst 		(m200_mbrst         ),
    .m122_rst   		(m122_rst           ),
    .m245_rst   		(m245_rst           ),
    .m491_rst   		(m491_rst           )
);
wire  rx_ant0_flag_ts;
wire [31:0] rx_filter_data_ts;

orx_decim_5_8 orx_decim_5_8 (
    .clk            (refx4_clk              ),
    .rstn           (!m491_rst              ),
    .s_axis_tdata   (orx_tdata              ),
    .s_axis_tvalid  (orx_tvalid             ),
    .m_axis_tdata   (orx_decim_5_8_tdata    ),
    .m_axis_tvalid  (orx_decim_5_8_tvalid   )
);

orx_decim_1_2 orx_decim_1_2 (
    .clk            (refx4_clk              ),
    .rstn           (!m491_rst              ),
    .s_axis_tdata   (orx_tdata              ),
    .s_axis_tvalid  (orx_tvalid             ),
    .m_axis_tdata   (orx_decim_1_2_tdata    ),
    .m_axis_tvalid  (orx_decim_1_2_tvalid   )
);


ddr_ctrl_top ddr_ctrl_top
(
	.x2_clk				(refx2_clk			), //245.76M
	.x2_rstn			(!m245_rst			), 
	.x4_clk				(refx4_clk			), //491.52M
	.x4_rstn			(!m491_rst			),

	.wr_test			(wr_test			),
	.wr_flag			(wr_flag			),
	.wr_stop            (wr_stop            ),
	.wr_addr			(wr_addr			),
	.wr_len				(wr_len				),
	.wr_pro_comp		(wr_pro_comp		),
	.wr_chan_sel		(wr_chan_sel		),

	.rd_flag			(up_record_en		),
	.rd_addr			(up_trans_infor		),
	.rd_len				(up_trans_addr		),
	.ps_trans_addr		(up_pre_point		),
	.rd_pro_comp		(rd_pro_comp		),

//ORX: 491.52M data
	.rx_vld				(orx_tvalid			),
	.rx_data			(orx_tdata			),
//ORX_1_2: 300M valid strobe, legacy port name
	.rx_vld_5_8			(orx_decim_5_8_tvalid),
	.rx_data_5_8		(orx_decim_5_8_tdata),

//ORX_1_2: 245.76M valid strobe, legacy port name
	.rx_vld_1_2			(orx_decim_1_2_tvalid),
	.rx_data_1_2		(orx_decim_1_2_tdata),

//RX: 122.88M data
	.rx_ant0_flag  		(rx_ant0_flag_ts  		),
	.rx_filter_data    	(rx_filter_data_ts    	), //0-1-2-3
//PS data : PL DDR write PS DDR, related to trans_to_ps in ARM
	.ps_rf_data		    (ps_rf_data			),
	.ps_rf_en 		    (ps_rf_en 			),

	.axi_s_awready		(axi_s_awready		), 
	.axi_s_awid			(axi_s_awid			), 
	.axi_s_awaddr		(axi_s_awaddr		), 
	.axi_s_awlen		(axi_s_awlen		), 
	.axi_s_awsize		(axi_s_awsize		), 
	.axi_s_awburst		(axi_s_awburst		), 
	.axi_s_awlock		(axi_s_awlock		), 
	.axi_s_awcache		(axi_s_awcache		), 
	.axi_s_awqos		(axi_s_awqos		), 
	.axi_s_awuser		(axi_s_awuser		), 
	.axi_s_awprot		(axi_s_awprot		), 
	.axi_s_awvalid		(axi_s_awvalid		), 

	.axi_s_ready		(axi_s_wready		),
	.axi_s_data			(axi_s_wdata		), 
	.axi_s_strb			(axi_s_wstrb		), 
	.axi_s_last			(axi_s_wlast		), 
	.axi_s_valid		(axi_s_wvalid		), 

	.axi_s_bid			(axi_s_bid			), 
	.axi_s_bresp		(axi_s_bresp		), 
	.axi_s_bvalid		(axi_s_bvalid		),
	.axi_s_bready	    (axi_s_bready		),
	
	.ddr_calib_comp	    (ddr_calib_comp		),
	.init_calib_complete(init_calib_complete),
	.lat_i(lat),
    .lon_i(lon),
    .hae_i(hae),
    .nsat_i(nsat),
    .yyyymmdd_i(rf_utcymd),
    .hhhhmmss_i(rf_utchms),
    .one_second_counter_i(rf_one_second_counter),
    .cap_freq_i(cap_freq),
    .interval_max_i(time_stamp_interval_max),
    .time_sample_counter_i(time_sample_counter), 
    .ddr4_waddr_reg(ddr4_waddr_reg),   
    .decim_set_ok_i(decim_set_ok),
    .nvme_test_mode_i(nvme_test_mode),
    //DDR ctrl to PL DDR
    .ddr4_clk                           (ddr4_clk),
    .ddr4_aresetn                       (ddr4_aresetn),
	.ddr4_axi_awid						(ddr4_axi_awid			),
	.ddr4_axi_awaddr						(ddr4_axi_awaddr		),
	.ddr4_axi_awlen						(ddr4_axi_awlen			),
	.ddr4_axi_awsize						(ddr4_axi_awsize		),
	.ddr4_axi_awburst					(ddr4_axi_awburst		),
//	.ddr4_axi_wlock						(ddr4_axi_wlock			),
	.ddr4_axi_awcache					(ddr4_axi_awcache		),
	.ddr4_axi_awprot						(ddr4_axi_awprot		),
	.ddr4_axi_awvalid					(ddr4_axi_awvalid		),
	.ddr4_axi_awready					(ddr4_axi_awready		), 
	
//	.axi_wd_wid						(ddr4_axi_wwid			),
	.ddr4_axi_wdata					(ddr4_axi_wdata			),
	.ddr4_axi_wstrb					(ddr4_axi_wstrb			),
	.ddr4_axi_wlast					(ddr4_axi_wlast			),  
	.ddr4_axi_wvalid					(ddr4_axi_wvalid		),
	.ddr4_axi_wready					(ddr4_axi_wready		),
	
	
	.ddr4_axi_bid					(ddr4_axi_bid			),
	.ddr4_axi_bresp					(ddr4_axi_bresp			),
	.ddr4_axi_bvalid					(ddr4_axi_bvalid		),
	.ddr4_axi_bready					(ddr4_axi_bready		),

	.ddr4_axi_arready					(ddr4_axi_arready		),
	.ddr4_axi_arid						(ddr4_axi_arid			),
	.ddr4_axi_araddr						(ddr4_axi_araddr		),
	.ddr4_axi_arlen						(ddr4_axi_arlen			),
	.ddr4_axi_arsize						(ddr4_axi_arsize		),
	.ddr4_axi_arburst					(ddr4_axi_arburst		),
	.ddr4_axi_arlock						(ddr4_axi_arlock		),
	.ddr4_axi_arcache					(ddr4_axi_arcache		),
	.ddr4_axi_arprot						(ddr4_axi_arprot		),
	.ddr4_axi_arvalid					(ddr4_axi_arvalid		),

	.ddr4_axi_rid					(ddr4_axi_rid			),
	.ddr4_axi_rresp					(ddr4_axi_rresp			),
	.ddr4_axi_rvalid					(ddr4_axi_rvalid		),
	.ddr4_axi_rdata					(ddr4_axi_rdata			),
	.ddr4_axi_rlast					(ddr4_axi_rlast			),
	.ddr4_axi_rready					(ddr4_axi_rready		)    
);


reg  [3:0]    	tm_nr_sel			;
reg [31:0] 		tm_nr_data0			;
reg [31:0] 		tm_nr_data1			;
reg [31:0] 		tm_nr_data2			;
reg [31:0] 		tm_nr_data3			;
always @(posedge refx4_clk) begin
	tm_nr_sel <= reg_ulpre_test_iq[31:28] ;
    tm_nr_data0 <= tm_nr_sel[0] ? out_data : 32'b0;
    tm_nr_data1 <= tm_nr_sel[1] ? out_data : 32'b0;
    tm_nr_data2 <= tm_nr_sel[2] ? out_data : 32'b0;
    tm_nr_data3 <= tm_nr_sel[3] ? out_data : 32'b0;
end
always @(posedge refx4_clk) begin
	cfr_tx_tdata  <= {tm_nr_data3,tm_nr_data2,tm_nr_data1,tm_nr_data0};
	cfr_tx_tvalid <= out_vld;
end
wire [7:0] telemetry_rd_addr;
wire ten_eth_tx_clk;
wire ten_eth_rx_clk;
wire tg_user_rx_reset;
wire tg_user_tx_reset;
blk_mem_32x256 blk_mem_32x256 (
  .clka(telemetry_clk),    // input wire clka
  .ena(telemetry_en),      // input wire ena
  .wea(telemetry_we),      // input wire [3 : 0] wea
  .addra(telemetry_addr[10:2]),  // input wire [8 : 0] addra
  .dina(telemetry_din),    // input wire [31 : 0] dina
  .clkb(ten_eth_tx_clk),    // input wire clkb
  .addrb(telemetry_rd_addr),  // input wire [7 : 0] addrb
  .doutb(telemetry_dout)  // output wire [63 : 0] doutb
);  
wire [64:0] tx_fifo_data;
wire tx_fifo_data_valid;
wire [64:0] tx_fifo_data_dout;
wire ten_eth_tx_fifo_full;
wire ten_g_tx_fifo_empty;
wire ten_g_tx_fifo_rd_en;
wire [13:0] ten_g_tx_fifo_data_count;
afifo64x1k fifo65x1k (
  .wr_clk(refx4_clk),                // input wire wr_clk
  .rd_clk(ten_eth_tx_clk),                // input wire rd_clk
  .din(tx_fifo_data),                      // input wire [64 : 0] din
  .wr_en(tx_fifo_data_valid),                  // input wire wr_en
  .rd_en(ten_g_tx_fifo_rd_en),                  // input wire rd_en
  .dout(tx_fifo_data_dout),                    // output wire [64 : 0] dout
  .full(ten_eth_tx_fifo_full),                    // output wire full
  .empty(ten_g_tx_fifo_empty),                  // output wire empty
  .rd_data_count(ten_g_tx_fifo_data_count)  // output wire [11 : 0] rd_data_count
);

wire        udp_active;  
wire        ten_gb_aclk  = ddr4_clk;
wire        ten_gb_arstn = ddr4_aresetn;
wire [64:0] ten_g_tx_ddr_fifo_data;
wire        ten_g_tx_ddr_fifo_empty;
wire        ten_g_tx_ddr_fifo_data_valid;
wire        ten_g_tx_ddr_fifo_rd_en;
wire [10:0] ten_g_tx_ddr_fifo_data_count;
wire [63:0] ten_g_rx_ddr_fifo_data;
wire        ten_g_rx_ddr_fifo_data_valid;
//--------------------------------ten GB Logic-------------------------------------
 ten_g_fifo_wr tg_fifo_wr(
   .clk(refx4_clk),
   .rstn(~m491_rst),
   .rx_data_valid_i(rx_ant0_flag),
   .rx_data_i(rx_filter_data),
   .tx_fifo_data_o(tx_fifo_data),
   .tx_fifo_data_valid_o(tx_fifo_data_valid),
   .tx_channel_sel_i(tx_channel_sel),   
   .tx_packet_number_max_i(tx_packet_number_max),
   .ten_gb_tx_interval_i(ten_gb_tx_interval),
   .tx_enable_i(ten_eth_tx_stb),   
   .yyyymmdd_i(rf_utcymd),
   .hhhhmmss_i(rf_utchms),
   .lat_i(lat),
   .lon_i(lon),
   .hae_i(hae),
   .clk_counter_i(rf_one_pps_interval),
   .one_second_counter_i(rf_one_second_counter),
   .tx_fifo_full_i(ten_eth_tx_fifo_full),
   .udp_active_i(udp_active),
   .tx_packet_len_i(tx_packet_len),
   .gnss_pps_i(gnss_pps_i),
   .time_match_hhmmss_i(samplebegin_utchms),
   .is_wait_gnss_pps_i(pps_sync_required)
    );
wire tg_ddr_tx_comp_tg;  

ten_gb_ethernet ten_gb_eth(
	.s_axi_aclk                    (refx1_clk),
	.s_axi_aresetn                 (~m122_rst),
	.tx_clk_out_o                  (ten_eth_tx_clk),
	.rx_clk_out_o                  (ten_eth_rx_clk),
	.user_rx_reset_o               (tg_user_rx_reset),
	.user_tx_reset_o               (tg_user_tx_reset),
	.telemetry_rd_addr_o           (telemetry_rd_addr),  // input wire [7 : 0] addrb
    .telemetry_din_i               (telemetry_dout), 
	.sfp_refclkp                   (sfp_refclkp),
	.sfp_refclkn                   (sfp_refclkn),
	.sfp_txp                       (sfp_txp),
	.sfp_txn                       (sfp_txn),
	.sfp_rxp                       (sfp_rxp),
	.sfp_rxn                       (sfp_rxn),
	.ten_gb_ethernet_mode_i        (ten_gb_ethernet_mode),
	.ten_g_rxfifo_data_o           (ten_g_rxfifo_data),
    .ten_g_rxfifo_count_o          (ten_g_rxfifo_count),
    .ten_g_rxfifo_rden_i           (ten_g_rxfifo_rden),
    .ten_g_rxfifo_rdclk_i          (ten_g_rxfifo_rdclk) ,
    .ten_g_tx_fifo_data_i          (tx_fifo_data_dout),
    .ten_g_tx_fifo_data_count_i    (ten_g_tx_fifo_data_count),
    .ten_g_tx_fifo_empty_i         (ten_g_tx_fifo_empty),
    .ten_g_tx_fifo_rd_en_o         (ten_g_tx_fifo_rd_en),
    .ten_g_tx_ddr_fifo_data_i      (ten_g_tx_ddr_fifo_data),
    .ten_g_tx_ddr_fifo_data_valid_i(ten_g_tx_ddr_fifo_data_valid),
    .ten_g_tx_ddr_fifo_empty_i     (ten_g_tx_ddr_fifo_empty),
    .ten_g_tx_ddr_fifo_data_count_i(ten_g_tx_ddr_fifo_data_count),
    .ten_g_tx_ddr_fifo_rd_en_o     (ten_g_tx_ddr_fifo_rd_en),
    .tg_ddr_tx_comp_itg            (tg_ddr_tx_comp_tg),
    .ten_g_rx_ddr_fifo_data_o      (ten_g_rx_ddr_fifo_data),
    .ten_g_rx_ddr_fifo_data_valid_o(ten_g_rx_ddr_fifo_data_valid),
    .tx_packet_len_i               (tx_packet_len),
    .local_ip_i                    (local_ip),
	.local_gateway_i               (local_gateway),
	.local_mac_i                   (local_mac),		
	.remote_ip_i                   (remote_ip),
	.udp_port_i                    (udp_port),
	.udp_active_o                  (udp_active),
	.write_ip_en_i                 (write_ip_en)  
    );

ten_gb_ddr_ctrl_top ten_gb_ddr_ctrl_top(
    .refx1_clk                     (refx1_clk),
    .m122_rst                      (m122_rst),
    .axi_clk                       (ten_gb_aclk),
    .axi_rstn                      (ten_gb_arstn),
    .tx_clk                        (ten_eth_tx_clk),
    .tx_rstn                       (~tg_user_tx_reset),
    .rx_clk                        (ten_eth_rx_clk),
    .rx_rstn                       (~tg_user_rx_reset),
     // AXI Bus Master interface
    .axi_awid                      (ten_gb_axi_awid),
    .axi_awaddr                    (ten_gb_axi_awaddr),
    .axi_awlen                     (ten_gb_axi_awlen),
    .axi_awsize                    (ten_gb_axi_awsize),
    .axi_awburst                   (ten_gb_axi_awburst),
    .axi_awvalid                   (ten_gb_axi_awvalid),
    .axi_awready                   (ten_gb_axi_awready),
    .axi_wdata                     (ten_gb_axi_wdata),
    .axi_wstrb                     (ten_gb_axi_wstrb),
    .axi_wlast                     (ten_gb_axi_wlast),
    .axi_wvalid                    (ten_gb_axi_wvalid),
    .axi_wready                    (ten_gb_axi_wready),
    .axi_bid                       (ten_gb_axi_bid),
    .axi_bresp                     (ten_gb_axi_bresp),
    .axi_bvalid                    (ten_gb_axi_bvalid),
    .axi_bready                    (ten_gb_axi_bready),
    .axi_arid                      (ten_gb_axi_arid),
    .axi_araddr                    (ten_gb_axi_araddr),
    .axi_arlen                     (ten_gb_axi_arlen),
    .axi_arsize                    (ten_gb_axi_arsize),
    .axi_arburst                   (ten_gb_axi_arburst),
    .axi_arvalid                   (ten_gb_axi_arvalid),
    .axi_arready                   (ten_gb_axi_arready),
    .axi_rid                       (ten_gb_axi_rid),
    .axi_rdata                     (ten_gb_axi_rdata),
    .axi_rresp                     (ten_gb_axi_rresp),
    .axi_rlast                     (ten_gb_axi_rlast),
    .axi_rvalid                    (ten_gb_axi_rvalid),
    .axi_rready                    (ten_gb_axi_rready),
    .init_calib_complete           (init_calib_complete),
    // To ten_gb_ethernet
    .ten_g_tx_ddr_fifo_data_o      (ten_g_tx_ddr_fifo_data),
    .ten_g_tx_ddr_fifo_data_valid_o(ten_g_tx_ddr_fifo_data_valid),
    .ten_g_tx_ddr_fifo_empty_o     (ten_g_tx_ddr_fifo_empty),
    .ten_g_tx_ddr_fifo_data_count_o(ten_g_tx_ddr_fifo_data_count),
    .ten_g_tx_ddr_fifo_rd_en_i     (ten_g_tx_ddr_fifo_rd_en),
    .ten_g_rx_ddr_fifo_data_i      (ten_g_rx_ddr_fifo_data),
    .ten_g_rx_ddr_fifo_data_valid_i(ten_g_rx_ddr_fifo_data_valid),
    // From register
    .tg_ddr_reg_wr_en              (write_ip_en),
    .tg_ddr_tx_start_i             (tg_ddr_tx_start),
    .tg_ddr_tx_len_i               (tg_ddr_tx_len),  
    .tg_ddr_tx_addr_i              (tg_ddr_tx_addr),
    .tg_ddr_tx_comp_o              (tg_ddr_tx_comp),
    .tg_ddr_tx_comp_otg            (tg_ddr_tx_comp_tg),
    .tg_ddr_rx_start_i             (tg_ddr_rx_start),
    .tg_ddr_rx_len_i               (tg_ddr_rx_len),  
    .tg_ddr_rx_addr_i              (tg_ddr_rx_addr),
    .tg_ddr_rx_comp_o              (tg_ddr_rx_comp)
);    
    
wire posedge_rfpps;
gnss_decoder gnss_decoder(
  // .clk(clk_1x_out),
    .refx1_clk(refx1_clk),//122.88
    .rfclk_i(refx4_clk),
    .rstn(!m122_rst),
    .uart_rx_i(gnss_uart_rx_i),
  //  .uart_tx_o(gnss_uart_tx_o),
    .uart_tx_o(),
	.pps_i(gnss_pps_i),
    .lat_o(lat),
    .lon_o(lon),
    .hae_o(hae), 
    .pdop_o(), // 10bit.20bit
    .utcymd_o(utcymd),  // 16+8+8
    .utchms_o(utchms),  // 8+8+8
    .nsat_o(nsat), // 6*5bit
    //
    .rf_seconds_in_day_o(),
    .rf_utcymd_o(rf_utcymd),  // 16+8+8
    .rf_utchms_o(rf_utchms),
    .rf_one_second_counter_o(rf_one_second_counter),  //clk cnt in one second
    .rf_one_pps_interval_o(rf_one_pps_interval),
    .posedge_rfpps_o(posedge_rfpps),
    .gnss_cmd_i(gnss_cmd),
    .gnss_cmd_stb_i(gnss_cmd_stb)
    );   

assign rx_ant0_flag_ts  = rx_ant0_flag; 
assign rx_filter_data_ts=  rx_filter_data;
/*  
add_time_stamp add_time_stamp(
    .clk(refx4_clk),
    .rstn(~m122_rst),    
    .interval_max_i(time_stamp_interval_max),
    .rx_valid_i(rx_ant0_flag),
    .rx_data_i(rx_filter_data),
    .rx_valid_o(rx_ant0_flag_ts),
    .rx_data_o(rx_filter_data_ts),
    .lat_i(lat),
    .lon_i(lon),
    .hae_i(hae),
    .nsat_i(nsat),
    .yyyymmdd_i(rf_utcymd),
    .hhhhmmss_i(rf_utchms),
    .clk_counter_i(rf_one_second_counter),
    .one_second_counter_i(rf_one_pps_interval),
    .cap_freq_i(cap_freq)
   );
 */  
 time_match_sample time_match_sample(
    .clk(refx4_clk),
    .rst(m122_rst),
    .utcymd_match_i(samplebegin_utcymd),
    .utcymd_i(rf_utcymd),
    .utchms_match_i(samplebegin_utchms),
    .utchms_i(rf_utchms),
    .wr_flag_time_sample_o(wr_flag_time_sample),
    .wr_addr_time_sample_o(wr_addr_time_sample),
    .time_sample_round_counter_o(time_sample_round_counter),
    .wr_len_i(wr_len),
    .time_sample_interval_i(time_sample_interval),
    .one_second_counter_i(rf_one_second_counter),
    .posedge_rfpps_i(posedge_rfpps),
    .time_sample_valid_i(time_sample_valid),
    .time_sample_rst_i(time_sample_rst),
    .pps_sync_required_i(pps_sync_required)
 );
/*
blk_mem32x512 blk_mem_32x512 (
  .clka(ten_eth_tx_clk),    // input wire clka
  .ena(telemetry_en),      // input wire ena
  .wea(telemetry_we),      // input wire [3 : 0] wea
  .addra(telemetry_addr[8:0]),  // input wire [8 : 0] addra
  .dina(telemetry_din),    // input wire [31 : 0] dina
  .douta(telemetry_dout[31:0])  // output wire [63 : 0] doutb
);

ila1x45 ila_blkmem_wr (
.clk(ten_eth_tx_clk), // input wire clk
.probe0({telemetry_din,telemetry_addr[10:2],telemetry_en,telemetry_we})
);  
ila2x32 ila_blkmem_rd (
.clk(ten_eth_tx_clk), // input wire clk
.probe0({telemetry_dout[31:0]}),
.probe1({telemetry_dout[55:32],telemetry_rd_addr})
);  

ila1x45 ila_uart_if (
.clk(refx1_clk), // input wire clk
.probe0({41'd0,ft_uart_rxd1_i,ft_uart_txd1_o,ft_uart_txd0_o,ft_uart_rxd0_i})
);
*/  

// PCIe
(* keep_hierarchy="yes" *)
pcie_rst_gen
  #(
    .RESET_CYCLE(10), // in ms
    .CYCLE_CYCLE(10)) // 100MHz
  prst_gen_u(
    .clk         (nvme0_axi_lite_clk),
    .srst        (!nvme0_axi_lite_rstn),
    .release_okay(1'b1),
    .rst_n       (pci_rst_n_c));

wire nvme0_aclk  = ddr4_clk;
wire nvme0_arstn = ddr4_aresetn;
always @(posedge nvme0_axi_lite_clk) begin
    lic_okay_d <= lic_okay;
end

nvme_subsystem
  nvme_subsystem_u(
    // System interface
    .axi_lite_clk     (nvme0_axi_lite_clk),
    .axi_lite_rstn    (nvme0_axi_lite_rstn),
    .axi_clk          (nvme0_aclk),
    .axi_rstn         (nvme0_arstn),
    .nvme0_clk        (nvme0_clk),
    .nvme0_srst       (nvme0_srst),
    .nvme0_irq        (nvme0_irq),
    .dna_val          (dna_val), 
    .lic_okay         (lic_okay),
    // PCIe interface
    .PCI0_CLK_P       (PCI0_CLK_P),
    .PCI0_CLK_N       (PCI0_CLK_N),
    .PCI0_EXP_TXP     (PCI0_EXP_TXP),
    .PCI0_EXP_TXN     (PCI0_EXP_TXN),
    .PCI0_EXP_RXP     (PCI0_EXP_RXP),
    .PCI0_EXP_RXN     (PCI0_EXP_RXN),
    .pci0_rst_n       (pci_rst_n_c),
    // AXI-Lite Bus Slave interface
    .axi0_lite_awaddr (nvme0_axi_lite_awaddr[15:0]),
    .axi0_lite_awvalid(nvme0_axi_lite_awvalid),
    .axi0_lite_awready(nvme0_axi_lite_awready),
    .axi0_lite_wdata  (nvme0_axi_lite_wdata),
    .axi0_lite_wvalid (nvme0_axi_lite_wvalid),
    .axi0_lite_wready (nvme0_axi_lite_wready),
    .axi0_lite_bresp  (nvme0_axi_lite_bresp),
    .axi0_lite_bvalid (nvme0_axi_lite_bvalid),
    .axi0_lite_bready (nvme0_axi_lite_bready),
    .axi0_lite_araddr (nvme0_axi_lite_araddr[15:0]),
    .axi0_lite_arvalid(nvme0_axi_lite_arvalid),
    .axi0_lite_arready(nvme0_axi_lite_arready),
    .axi0_lite_rdata  (nvme0_axi_lite_rdata),
    .axi0_lite_rresp  (nvme0_axi_lite_rresp),
    .axi0_lite_rvalid (nvme0_axi_lite_rvalid),
    .axi0_lite_rready (nvme0_axi_lite_rready),
    // AXI Bus Master interface
    .axi0_awid        (nvme0_axi_awid),
    .axi0_awaddr      (nvme0_axi_awaddr),
    .axi0_awlen       (nvme0_axi_awlen),
    .axi0_awsize      (nvme0_axi_awsize),
    .axi0_awburst     (nvme0_axi_awburst),
    .axi0_awvalid     (nvme0_axi_awvalid),
    .axi0_awready     (nvme0_axi_awready),
    .axi0_wdata       (nvme0_axi_wdata),
    .axi0_wstrb       (nvme0_axi_wstrb),
    .axi0_wlast       (nvme0_axi_wlast),
    .axi0_wvalid      (nvme0_axi_wvalid),
    .axi0_wready      (nvme0_axi_wready),
    .axi0_bid         (nvme0_axi_bid),
    .axi0_bresp       (nvme0_axi_bresp),
    .axi0_bvalid      (nvme0_axi_bvalid),
    .axi0_bready      (nvme0_axi_bready),
    .axi0_arid        (nvme0_axi_arid),
    .axi0_araddr      (nvme0_axi_araddr),
    .axi0_arlen       (nvme0_axi_arlen),
    .axi0_arsize      (nvme0_axi_arsize),
    .axi0_arburst     (nvme0_axi_arburst),
    .axi0_arvalid     (nvme0_axi_arvalid),
    .axi0_arready     (nvme0_axi_arready),
    .axi0_rid         (nvme0_axi_rid),
    .axi0_rdata       (nvme0_axi_rdata),
    .axi0_rresp       (nvme0_axi_rresp),
    .axi0_rlast       (nvme0_axi_rlast),
    .axi0_rvalid      (nvme0_axi_rvalid),
    .axi0_rready      (nvme0_axi_rready));

endmodule
