
/*
wr_rd_data[41:32]:
0-15				: other module use
255-16  	('h000)	: rsvn
511-256 	('h100)	: chx1
767-512 	('h200)	: chx2
1023-768 	('h300)	: rsvn
*/

module reg_cfg_parser
(
	input 				wr_clk    		, //122.88
	input 				rd_clk    		, //200M
	input 				rst_n			,

	output reg 			out_vld			,
	output reg [31:0]	out_data		,
	input				in_vld			,
	input [42:0]		in_data		 	,//[42]:wr/rd(1:wr,0:rd),[41:32]:reg(the offset is increased by 1, not 4),[31:0]:data(if read ,data is novalid)

    output reg [1:0]   	mode_type	    ,
    output reg [19:0]   slot_mask	    ,
    output reg [31:0]   symbol_mask	   	,
    output reg [7:0]    fb_mode		   	,
    output reg [11:0]   orx_cal_sel		,
    output reg [7:0]    rx_tx_enable  	,
    output reg [15:0]   sw_point		,
    output reg [15:0]   sw_point_up		,
    
    input 	    		tm_pp_vld		,
	output reg [15:0]	tm_adv_point	,
	output reg			tm_start_flag	,
	output reg			tm_once_mode	,
	output reg			tm_half_rate_mode	,
	output reg			tm_skip_32b_mode	,
	output reg	 [63:0]	tm_len			,
	output reg	 [31:0]	tm_gap_cycle	,
	
	output reg	 [0:0]	realign_rst		,
	input 	 [16:0]		jesd_rx_type	,
	input 	 [31:0]		detet_sig_board	,
	
	output reg	[0:0]	fre_modfy_flag	,
	output reg	[0:0]	bypass_dpd		,
    output reg  [31:0]  dpd_chansw_cycle,
       
    input  wire [31:0] 	rx_rf_num		,
	input  wire [31:0] 	tx_rf_num		,
    output reg [31:0]	sts_ms10_cfg	,
	input  wire [31:0]  cpld_cnt_max	,
	input  wire [31:0] 	cpld_cnt_min	,
	input  wire [15:0] 	cpld_err_cnt	,
	output	reg 		sts_clr	        ,
    output reg          amp_ver_flag    ,   
    output reg          amp_reset   ,
  output reg [7:0]         ten_gb_ethernet_mode_o,
   input [31:0] ten_g_rxfifo_data_i,
    input [9:0] ten_g_rxfifo_count_i,
    output  ten_g_rxfifo_rden_o,
    output ten_g_rxfifo_rdclk_o ,
    input [31:0] dna_i,
    input [31:0] lat_i,
    input [31:0] lon_i,
    input [31:0] hae_i,
    input [31:0] nsat_i,
    input [31:0] utcymd_i,
    input [31:0] utchms_i,
    output reg [7:0] gnss_cmd_o,
    output reg gnss_cmd_stb_o,
    output reg [31:0] time_stamp_interval_max_o,
    input uart_cmd0_i,
    output uart_cmd0_o,
    input uart_cmd1_i,
    output uart_cmd1_o,
    output reg [31:0] local_ip_o,
	output reg [31:0] local_gateway_o,
	output reg [47:0] local_mac_o,		
	output reg [31:0] remote_ip_o,
	output reg	[31:0] udp_port_o,
	
	output               mixer_sdi_o,
   input                   mixer_sdo_i,
   output               mixer_sck_o,
   output               mixer_ss_o,
   output reg ku_up_converter_enable_o,
   output reg fiber_disable_o,
   output reg  [31:0] cap_freq_o,
   output reg  ten_eth_tx_stb_o,
   output reg pps_sync_required_o,
   output reg [1:0] rf_gpio_o,
   //LMX2594
	output csb_1_o,
	output sdi_1_o,
	output sck_1_o,
	output reg ce_1_o,
	input muxout_1_i,
	output csb_2_o,
	output sdi_2_o,
	output sck_2_o,
	output reg ce_2_o,
	input muxout_2_i,
	output reg write_ip_en_o,
    output reg          tg_ddr_tx_start_o,
    output reg [31:0]   tg_ddr_tx_len_o,
    output reg [31:0]   tg_ddr_tx_addr_o,
    input               tg_ddr_tx_comp_i,
    output reg          tg_ddr_rx_start_o,
    output reg [39:0]   tg_ddr_rx_len_o,
    output reg [31:0]   tg_ddr_rx_addr_o,
    input               tg_ddr_rx_comp_i,
    output reg  nvme_test_mode_o
);

wire 			reg_wr_wen		;
wire [42:0]		reg_wr_wdata	;
wire 			reg_wr_full		;
wire 			reg_wr_ren		;
wire [42:0]		reg_wr_rdata	;
wire 			reg_wr_empty	;

reg 			reg_rd_wen		;
reg [31:0]		reg_rd_wdata	;
wire 			reg_rd_full		;
wire 			reg_rd_ren		;
wire [31:0]		reg_rd_rdata	;
wire 			reg_rd_empty	;

reg 			wr_rd_bit		;
reg [9:0]		reg_offset		;
reg [31:0]		reg_data		;

reg				wr_rd_en		;

reg	[31:0]		test_data		;

reg				rd_vld			;
reg	[31:0]		rd_data			;

//mixer
reg [7:0] mixer_header;
reg [39:0] mixer_freq;
reg [16:0] mixer_dac;
reg [31:0] bw_rfatten_ifatten_mode;
wire [31:0] mixer_read_result;
reg [1:0] mixer_cmd;
reg [7:0 ]uart_ipconfig_tx_byte;
reg uart_ipconfig_tx_en;
reg [7:0 ]uart_upconverter_tx_byte;
reg uart_upconverter_tx_en;
reg [15:0]uart_divider;
reg [15:0]anten_uart_divider;
assign ten_g_rxfifo_rdclk_o=wr_clk;
mixer_control mixer_control(
   .clk(wr_clk),
   .rstn(rst_n),
   .header_i(mixer_header),   
   .freq_i(mixer_freq),
   .dac_i(mixer_dac),
   .bw_rfatten_ifatten_mode_i(bw_rfatten_ifatten_mode),//bandwidth,rf_atten,if_atten,mode   
   .cmd_i(mixer_cmd), //2'b00==idle, 2'b01:write,2'b10:read/ 
   .read_result_o(mixer_read_result),
   .mixer_sdi_o(mixer_sdi_o),
   .mixer_sdo_i(mixer_sdo_i),
   .mixer_sck_o(mixer_sck_o),
   .mixer_ss_o(mixer_ss_o)
   );


//lmx2594
reg lmx2594_cmd;
reg [23:0] lmx2594_reg;
lmx2594_control lmx2594_control(
   .clk(wr_clk),
   .rstn(rst_n),
   .lmx2594_cmd_i(lmx2594_cmd),
   .lmx2594_reg_i(lmx2594_reg),
   .csb_1_o(csb_1_o),
   .sdi_1_o(sdi_1_o),
   .sck_1_o(sck_1_o),
   .csb_2_o(csb_2_o),
   .sdi_2_o(sdi_2_o),
   .sck_2_o(sck_2_o)
);

/*************cfg reg write/read section**************/
assign reg_wr_wen 	= in_vld;
assign reg_wr_wdata = in_data;

assign reg_wr_ren = !reg_wr_empty;
always @(posedge wr_clk) begin
	wr_rd_en <= reg_wr_ren;
	write_ip_en_o <= wr_rd_bit && wr_rd_en;
end

always @(posedge wr_clk) begin
	if(reg_wr_ren) begin
		wr_rd_bit 	<= reg_wr_rdata[42]; //1:wr,0:rd
		reg_offset 	<= reg_wr_rdata[41:32];
		reg_data 	<= reg_wr_rdata[31:0];
	end
end
always @(posedge wr_clk) begin
	if(!rst_n) begin
		orx_cal_sel <= 12'h0;
		mode_type <= 2'h1;
		fb_mode <= 8'h0;
		rx_tx_enable <= 8'h0;
		sw_point <= 16'd614; //5us
		sw_point_up <= 16'd614; //5us
//		slot_mask <= 20'b0001_1100_0000_0111_0000; //10ms
		slot_mask <= 20'h1c07; //10ms
		
//		symbol_mask <= 14'b00_0000_1111_0000; //
		symbol_mask <= 32'h00f000f0; //
		
		tm_adv_point <= 16'h4a0; 
		tm_start_flag <= 1'b0; 
		tm_once_mode <= 1'b0; //1:tm
		tm_half_rate_mode <= 1'b0;
		tm_skip_32b_mode <= 1'b0;
		tm_len <= 64'b0;
		tm_gap_cycle <= 32'b0;
		
		bypass_dpd <= 1'b0;
		fre_modfy_flag <= 1'b0;
	    dpd_chansw_cycle <= 32'd61440000;
		realign_rst <= 1'b0;
		
		sts_ms10_cfg <= 32'hf   ;
		amp_ver_flag <= 1'b0;
		amp_reset <= 1'b0;
		ten_gb_ethernet_mode_o<= 8'b11001;		
	
		local_ip_o 	<= 32'hc0a80004;
	    local_gateway_o 	<= 32'hc0a80001;
		local_mac_o 	<= 48'h00_0a_35_01_fe_c6;		
		remote_ip_o 	<= 32'hc0a80003;
		udp_port_o 	<= {16'h0fa0,16'h0fa0};
		uart_ipconfig_tx_en<=1'b0;
		uart_upconverter_tx_en<=1'b0;
		uart_divider<=1066;
		anten_uart_divider<=266;
		ku_up_converter_enable_o<=1'b0;
		fiber_disable_o<=1'b0;
		cap_freq_o<=32'h0;
		ten_eth_tx_stb_o<=1'b0;
		pps_sync_required_o<=1'b0;
		rf_gpio_o<=2'b0;
	    ce_1_o<=1'b1;
	    ce_2_o<=1'b1;
	    tg_ddr_tx_start_o     <= 0;
		tg_ddr_tx_addr_o      <= 0;
		tg_ddr_tx_len_o       <= 32'h1000000;
		tg_ddr_rx_start_o     <= 0;
		tg_ddr_rx_addr_o      <= 0;
		tg_ddr_rx_len_o       <= 39'h1000000;
		nvme_test_mode_o      <= 1'b0;
	end
	else if(wr_rd_bit && wr_rd_en) begin
		case(reg_offset[7:0])
			8'd0: slot_mask 		<= reg_data;
			8'd1: symbol_mask 		<= reg_data;
			8'd2: fb_mode 			<= reg_data;
			8'd3: sw_point 			<= reg_data;
			8'd4: rx_tx_enable 		<= reg_data;
			8'd5: mode_type 		<= reg_data;
			8'd6: orx_cal_sel 		<= reg_data;
			8'd7: fre_modfy_flag 	<= reg_data[0];
			8'd8: bypass_dpd 		<= reg_data[0];
			8'd9: dpd_chansw_cycle 	<= reg_data;
			
			8'd10: sw_point_up 		<= reg_data;
			8'd11: amp_ver_flag 	<= reg_data;
			
			8'd12: realign_rst 		<= reg_data;
			
			8'd16: tm_adv_point 	<= reg_data;
			8'd17: tm_start_flag 	<= reg_data;
			
			8'd19: amp_reset 	   <= reg_data;
			
			8'd20: begin tm_once_mode 	<= reg_data[0]; tm_half_rate_mode 	<= reg_data[1]; tm_skip_32b_mode 	<= reg_data[2]; end
			8'd21: tm_len[31:0] 	<= reg_data;
			8'd22: tm_len[63:32] 	<= reg_data;
			8'd23: tm_gap_cycle 	<= reg_data;
			8'd24: sts_ms10_cfg 	<= reg_data;
			8'd25: ten_gb_ethernet_mode_o 	<= reg_data[7:0];
			8'd26: begin gnss_cmd_o 	<= reg_data[7:0];gnss_cmd_stb_o<=1'b1;end
			8'd27: time_stamp_interval_max_o 			<= reg_data;
			
			8'd29: local_ip_o 	<= reg_data;
			8'd30: local_gateway_o 	<= reg_data;
			8'd31: local_mac_o[47:32] 	<= reg_data[15:0];
			8'd32: local_mac_o[31:0] 	<= reg_data;
			8'd33: remote_ip_o 	<= reg_data;
			8'd34: udp_port_o 	<= reg_data;
//			//mixer related.
//			8'd35: mixer_header 	<= reg_data[7:0];
//			8'd36: mixer_freq[31:0] 	<= reg_data;
//			8'd37: mixer_freq[39:32] 	<= reg_data[7:0];
//			8'd38: mixer_dac 	<= reg_data[15:0];
//			8'd39: bw_rfatten_ifatten_mode 	<= reg_data;
//			8'd40: mixer_cmd 	<= reg_data[1:0];//1¡¢2
            //NVME set
			8'd35: nvme_test_mode_o <= reg_data;
			//
			8'd41: begin uart_ipconfig_tx_byte 	<= reg_data[7:0];uart_ipconfig_tx_en<=1'b1;end
			8'd42: begin uart_upconverter_tx_byte 	<= reg_data[7:0];uart_upconverter_tx_en<=1'b1;end
			8'd43: begin uart_divider 	<= reg_data[15:0];end
			8'd44: begin anten_uart_divider 	<= reg_data[15:0];end
			8'd45: begin fiber_disable_o 	<= reg_data[0];end
			8'd46: cap_freq_o 	<= reg_data; 
			8'd48: ten_eth_tx_stb_o 	<= reg_data[0];	
			8'd51: pps_sync_required_o<=reg_data[0];
			8'd52: rf_gpio_o<=reg_data[1:0];
			8'd53: lmx2594_cmd<=reg_data[0];
			8'd54: begin ce_1_o<=reg_data[0]; ce_2_o<=reg_data[0]; end
			8'd55: lmx2594_reg<=reg_data[23:0];
			
			8'd56: tg_ddr_tx_start_o     <= reg_data[0];
			8'd57: tg_ddr_tx_addr_o      <= reg_data;
			8'd58: tg_ddr_tx_len_o       <= reg_data;
			8'd59: tg_ddr_rx_start_o     <= reg_data[0];
			8'd60: tg_ddr_rx_addr_o      <= reg_data;
			8'd61: tg_ddr_rx_len_o[31:0] <= reg_data;
			8'd62: tg_ddr_rx_len_o[39:32]<= reg_data;
			default: begin gnss_cmd_stb_o<=1'b0;end			
		endcase
	end
	else begin 
	    gnss_cmd_stb_o<=1'b0;
	    mixer_cmd<=2'b00;
	    lmx2594_cmd<=1'b0;
	    uart_ipconfig_tx_en<=1'b0;
	    uart_upconverter_tx_en<=1'b0;
	    //ten_eth_tx_stb_o<=1'b0;
	end
end
assign ten_g_rxfifo_rden_o=(!wr_rd_bit && wr_rd_en)& (reg_offset[7:0]==8'd29);

wire [18:0] uart_ipconfig_dout;
wire [18:0] uart_upconverter_dout;
wire uart_ipconfig_rd_en=(!wr_rd_bit && wr_rd_en)& (reg_offset[7:0]==8'd37);
wire uart_upconverter_rd_en=(!wr_rd_bit && wr_rd_en)& (reg_offset[7:0]==8'd40);

/*************cfg reg read resp section**************/
always @(posedge wr_clk) begin
	if(!wr_rd_bit && wr_rd_en) begin
		case(reg_offset[7:0])
			8'd0: rd_data <= slot_mask 			;
			8'd1: rd_data <= symbol_mask 		;
			8'd2: rd_data <= fb_mode 			;
			8'd3: rd_data <= sw_point 			;
			8'd4: rd_data <= rx_tx_enable 		;
			8'd5: rd_data <= mode_type  		;
			8'd6: rd_data <= orx_cal_sel  		;
			8'd7: rd_data <= fre_modfy_flag  	;
			8'd8: rd_data <= bypass_dpd  		;
			8'd9: rd_data <= dpd_chansw_cycle  	;
			
			8'd10: rd_data <= sw_point_up  		;
			8'd11: rd_data <= amp_ver_flag  		;
			
			8'd12: rd_data <= jesd_rx_type		;
			
			8'd16: rd_data <= tm_adv_point  	;
			8'd17: rd_data <= tm_start_flag  	;
			8'd18: rd_data <= detet_sig_board	;
			
			8'd19: rd_data <= amp_reset  		;
			
			8'd20: rd_data <= {tm_skip_32b_mode, tm_half_rate_mode, tm_once_mode}; 
			8'd21: rd_data <= tm_len[31:0]  	;
			8'd22: rd_data <= tm_len[63:32]  	;
			8'd23: rd_data <= tm_gap_cycle   	;
			8'd24: rd_data <= cpld_err_cnt  	;
			8'd25: rd_data <= cpld_cnt_max  	;
			8'd26: rd_data <= cpld_cnt_min  	;
			8'd27: rd_data <= tx_rf_num  		;
			8'd28: rd_data <= rx_rf_num  		;
			//
			8'd29: rd_data <=ten_g_rxfifo_data_i;			 
			8'd30: rd_data <={22'd0,ten_g_rxfifo_count_i};
			8'd31: rd_data <=lat_i;
			8'd32: rd_data <=lon_i;
			8'd33: rd_data <=hae_i;
			8'd34: rd_data <=nsat_i;
			8'd35: rd_data <=utcymd_i;
			8'd36: rd_data <=utchms_i;
			8'd37: rd_data <={24'd0,uart_ipconfig_dout[7:0]};					 
			8'd38: rd_data <={22'd0,uart_ipconfig_dout[18:9]};
			8'd39: rd_data <={31'd0,uart_ipconfig_dout[8]};
			8'd40: rd_data <={24'd0,uart_upconverter_dout[7:0]};					 
			8'd41: rd_data <={22'd0,uart_upconverter_dout[18:9]};
			8'd42: rd_data <={31'd0,uart_upconverter_dout[8]};
			8'd43: rd_data <=mixer_read_result;
			
			8'd44:rd_data <=local_ip_o;
			8'd45:rd_data <=local_gateway_o;
			8'd46:rd_data <=local_mac_o[31:0];
			8'd47:rd_data <={16'd0,local_mac_o[47:32]};
			8'd48:rd_data <=remote_ip_o;
			8'd49:rd_data <=udp_port_o;
			8'd50:rd_data <={30'd0,{muxout_2_i,muxout_1_i}};
			8'd51:rd_data <=dna_i;
			8'd52:rd_data <=tg_ddr_tx_comp_i;
			8'd53:rd_data <=tg_ddr_rx_comp_i;
			default: ;
		endcase
	end
end
uart_cmd uart_ipconfig(
    .clk(wr_clk),    
    .rstn(rst_n),
    .uart_rxd_i(uart_cmd0_i),    
    .uart_txd_o(uart_cmd0_o),
    .divider_i(uart_divider),
    .uart_cmd_fifo_rd_en_i(uart_ipconfig_rd_en),
    .uart_cmd_fifo_out_o(uart_ipconfig_dout),
    .uart_wr_byte_i(uart_ipconfig_tx_byte),
    .uart_wr_en_i(uart_ipconfig_tx_en)
    );

uart_cmd uart_upc(
    .clk(wr_clk),    
    .rstn(rst_n),
    .uart_rxd_i(uart_cmd1_i),        
    .uart_txd_o(uart_cmd1_o),
    .divider_i(anten_uart_divider),
    .uart_cmd_fifo_rd_en_i(uart_upconverter_rd_en),
    .uart_cmd_fifo_out_o(uart_upconverter_dout),
    .uart_wr_byte_i(uart_upconverter_tx_byte),
    .uart_wr_en_i(uart_upconverter_tx_en)
    );
/*    
ila1x45 ila_upc_uart(
    .clk(wr_clk),
    .probe0({uart_upconverter_tx_byte, uart_upconverter_tx_en, uart_cmd1_o})
);
*/
always @(posedge wr_clk) begin
	rd_vld <= !wr_rd_bit & wr_rd_en;
	reg_rd_wen <= rd_vld;
end
always @(posedge wr_clk) begin
	reg_rd_wdata <= rd_data;
end

assign reg_rd_ren = !reg_rd_empty;

always @(posedge rd_clk) begin
	out_vld 	<= reg_rd_ren;
	out_data 	<= reg_rd_rdata;
end

dis_w16x43b_f reg_wr_fifo
(
	.wr_clk	 		(rd_clk				),
	.rst	 		(!rst_n				),

	.wr_en	 		(reg_wr_wen			),
	.din	 		(reg_wr_wdata		),
	.full	 	    (reg_wr_full		),

	.rd_clk	 		(wr_clk				),
	.rd_en	 		(reg_wr_ren			),
	.dout	 		(reg_wr_rdata		),
	.empty	 		(reg_wr_empty		)
);


dis_w16x32b_f reg_rd_fifo
(
	.wr_clk	 		(wr_clk				),
	.rst	 		(!rst_n				),

	.wr_en	 		(reg_rd_wen			),
	.din	 		(reg_rd_wdata		),
	.full	 	    (reg_rd_full		),

	.rd_clk	 		(rd_clk				),
	.rd_en	 		(reg_rd_ren			),
	.dout	 		(reg_rd_rdata		),
	.empty	 		(reg_rd_empty		)
);

/**************error debug**************/
		
always @(posedge wr_clk) begin
	if(!wr_rd_bit && wr_rd_en && (reg_offset[7:0] == 8'd26))
		sts_clr <= 1'b1;
	else
		sts_clr <= 1'b0;
end

endmodule
