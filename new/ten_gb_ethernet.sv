`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/24 09:42:28
// Design Name: 
// Module Name: ten_gb_ethernet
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


module ten_gb_ethernet(
	input               		s_axi_aclk,
	input                       s_axi_aresetn,	
	output                      tx_clk_out_o,
	output                      rx_clk_out_o,
	output                      user_rx_reset_o,
    output                      user_tx_reset_o,
	output [7:0]                telemetry_rd_addr_o,
    input [63:0]                telemetry_din_i, 
	input						sfp_refclkp,
	input						sfp_refclkn,
	output            			sfp_txp,
	output            			sfp_txn,
	input             			sfp_rxp,
	input             			sfp_rxn,
	//RF direct to TenGB
	output [31:0]               ten_g_rxfifo_data_o,
    output  [9:0]               ten_g_rxfifo_count_o,
    input                       ten_g_rxfifo_rden_i,
    input                       ten_g_rxfifo_rdclk_i,
    input  [64:0]               ten_g_tx_fifo_data_i,
    input  [13:0]               ten_g_tx_fifo_data_count_i,
    input                       ten_g_tx_fifo_empty_i,
    output                      ten_g_tx_fifo_rd_en_o,
    //DDR to TenGB
    input  [64:0]               ten_g_tx_ddr_fifo_data_i,
    input                       ten_g_tx_ddr_fifo_data_valid_i,
    input                       ten_g_tx_ddr_fifo_empty_i,
    input  [10:0]               ten_g_tx_ddr_fifo_data_count_i,
    output                      ten_g_tx_ddr_fifo_rd_en_o,
    input                       tg_ddr_tx_comp_itg,
    output [63:0]               ten_g_rx_ddr_fifo_data_o,
    output                      ten_g_rx_ddr_fifo_data_valid_o,
    //Cfg Reg
    input  [7:0]                ten_gb_ethernet_mode_i,
    input [31:0]                tx_packet_len_i,
    input [31:0]                local_ip_i,
	input [31:0]                local_gateway_i,
	input [47:0]                local_mac_i,		
	input [31:0]                remote_ip_i,
	input [31:0]                udp_port_i,
	output                      udp_active_o,
	input                       write_ip_en_i
    );
    
//assign sfp_tx_disable = 1'd0;    
    
	
//axi lite signals	
wire     [31:0]   s_axi_awaddr;
wire              s_axi_awvalid;

wire              s_axi_awready;
wire     [31:0]   s_axi_wdata;
wire              s_axi_wvalid;
wire              s_axi_wready;

wire     [1:0]    s_axi_bresp;
wire              s_axi_bvalid;
wire              s_axi_bready;
wire     [31:0]   s_axi_araddr;
wire              s_axi_arvalid;
wire              s_axi_arready;

wire     [31:0]   s_axi_rdata;
wire     [1:0]    s_axi_rresp;
wire              s_axi_rvalid;
wire              s_axi_rready;	
wire      [3:0]   s_axi_wstrb;	
//mac axi stream signals
 wire     [63:0]   mac_tx_axis_tdata;
 wire     [7:0]    mac_tx_axis_tkeep;
 wire              mac_tx_axis_tvalid;
 wire              mac_tx_axis_tlast;
 wire              mac_tx_axis_tready;
 wire              mac_tx_axis_tuser;

 wire     [63:0]   mac_rx_axis_tdata;
 wire     [7:0]    mac_rx_axis_tkeep;
 wire              mac_rx_axis_tvalid;
 wire              mac_rx_axis_tlast;
 wire              mac_rx_axis_tusr;	
	
//mac axi stream signals
 wire     [63:0]   udp_tx_axis_tdata;
 wire     [7:0]    udp_tx_axis_tkeep;
 wire              udp_tx_axis_tvalid;
 wire              udp_tx_axis_tlast;
 wire              udp_tx_axis_tready;

 wire     [31:0]   udp_rcvd_src_ip_addr;
 wire     [63:0]   udp_rx_axis_tdata;
 wire     [7:0]    udp_rx_axis_tkeep;
 wire              udp_rx_axis_tvalid;
 wire              udp_rx_axis_tlast;
 wire              udp_rx_axis_tusr;		

assign mac_tx_axis_tuser = 1'b0 ;




//wire			  push_button ;
//wire			  vio_rstn ;
wire			  sys_clk_bufg ;

wire			  coreclk ;
wire			  block_lock ;

wire [7:0] 		  pcspma_status;
wire			  aresetn ;

wire			  pll_locked ;

wire            stat_rx_block_lock;
wire            stat_rx_block_lock_sync;
wire			  axis_aresetn ;

wire			  udp_active ;

wire			  pm_tick ;
wire			  rx_reset ;
wire			  rx_reset_n_sync;
wire			  tx_reset ;
assign rx_reset                   = 1'b0;
assign tx_reset                   = 1'b0;
assign pm_tick = 1'b0 ;

byt_cdc_dff
  sync_u0(
  // clock and reset
  .clk   (s_axi_aclk),
  .srst  (!s_axi_aresetn),
  // control signals
  .sin   (stat_rx_block_lock),
  .sout  (stat_rx_block_lock_sync),
  .sout_q());

byt_cdc_dff
  sync_u1(
  // clock and reset
  .clk   (s_axi_aclk),
  .srst  (!s_axi_aresetn),
  // control signals
  .sin   (!rx_reset),
  .sout  (rx_reset_n_sync),
  .sout_q());

wire rx_core_clk;
wire rx_clk_out;
wire tx_clk_out;
assign rx_core_clk = rx_clk_out;
assign tx_clk_out_o=tx_clk_out;
assign rx_clk_out_o=rx_clk_out;
wire user_rx_reset ;
wire user_tx_reset ;
assign user_rx_reset_o=user_rx_reset;
assign user_tx_reset_o=user_tx_reset;
wire gtwiz_reset_tx_datapath;
wire gtwiz_reset_rx_datapath;
assign gtwiz_reset_tx_datapath = 1'b0; 
assign gtwiz_reset_rx_datapath = 1'b0; 
//assign disable0 = 2'd0;
wire gtpowergood_out;
wire [2:0] txoutclksel_in;
wire [2:0] rxoutclksel_in;
assign txoutclksel_in = 3'b101;    // this value should not be changed as per gtwizard 
assign rxoutclksel_in = 3'b101;    // this value should not be changed as per gtwizard

wire  gt_refclk_out;

wire qpllreset_in;
assign qpllreset_in = 1'b0;         // Changing qpllreset_in_0 value may impact or disturb other cores in case of multicore

wire  rst_n;
assign   rst_n = s_axi_aresetn ;

wire telemetry_on;
/*
vio_0 vio_button (
  .clk(s_axi_aclk),                // input wire clk
  .probe_out0(push_button)  // output wire [0 : 0] probe_out0
);
*/

wire [31:0] tx_packet_len_0;
blk_mem_gen_tgIP blk_tx_packet_len (
  .clka(s_axi_aclk),    // input wire clka
  .wea(write_ip_en_i),      // input wire [0 : 0] wea
  .addra(0),  // input wire [0 : 0] addra
  .dina(tx_packet_len_i),    // input wire [15 : 0] dina
  .clkb(tx_clk_out),    // input wire clkb
  .addrb(0),  // input wire [0 : 0] addrb
  .doutb(tx_packet_len_0)  // output wire [15 : 0] doutb
);

wire [7:0] ten_gb_ethernet_mode_0;
blk_mem_gen_tgMode blk_ten_gb_ethernet_mode (
  .clka(s_axi_aclk),    // input wire clka
  .wea(write_ip_en_i),      // input wire [0 : 0] wea
  .addra(0),  // input wire [0 : 0] addra
  .dina(ten_gb_ethernet_mode_i),    // input wire [7 : 0] dina
  .clkb(tx_clk_out),    // input wire clkb
  .addrb(0),  // input wire [0 : 0] addrb
  .doutb(ten_gb_ethernet_mode_0)  // output wire [7 : 0] doutb
);

assign ten_g_rx_ddr_fifo_data_o = udp_rx_axis_tdata;
assign ten_g_rx_ddr_fifo_data_valid_o = udp_rx_axis_tvalid;

/* Instantiate udp read and write control module */
udp_read_write_ctrl udp_rw
	(
	.rx_axis_aclk                   (rx_clk_out),
	.rx_axis_areset	                (~user_rx_reset),
	.tx_axis_aclk                   (tx_clk_out),
    .tx_axis_areset	                (~user_tx_reset),
    .ten_gb_ethernet_mode_i         (ten_gb_ethernet_mode_0),	
	.telemetry_rd_addr_o            (telemetry_rd_addr_o),
    .telemetry_din_i                (telemetry_din_i), 
    //ten_G udp interface
	.udp_tx_axis_tdata              (udp_tx_axis_tdata  ),
	.udp_tx_axis_tkeep              (udp_tx_axis_tkeep  ),
	.udp_tx_axis_tvalid             (udp_tx_axis_tvalid ),
	.udp_tx_axis_tlast              (udp_tx_axis_tlast  ),
	.udp_tx_axis_tready 	        (udp_tx_axis_tready ),	
	.udp_rx_axis_tdata              (udp_rx_axis_tdata  ),
	.udp_rx_axis_tkeep              (udp_rx_axis_tkeep  ),
	.udp_rx_axis_tvalid             (udp_rx_axis_tvalid ),
	.udp_rx_axis_tlast              (udp_rx_axis_tlast  ),
	.udp_rx_axis_tusr	            (udp_rx_axis_tusr	),
	//RF to ten_G
    .ten_g_tx_fifo_data_i           (ten_g_tx_fifo_data_i),
    .ten_g_tx_fifo_data_count_i     (ten_g_tx_fifo_data_count_i),
    .ten_g_tx_fifo_empty_i          (ten_g_tx_fifo_empty_i),
    .ten_g_tx_fifo_rd_en_o          (ten_g_tx_fifo_rd_en_o),
    //DDR to tenG
    .ten_g_tx_ddr_fifo_data_i       (ten_g_tx_ddr_fifo_data_i),
    .ten_g_tx_ddr_fifo_data_valid_i (ten_g_tx_ddr_fifo_data_valid_i),
    .ten_g_tx_ddr_fifo_empty_i      (ten_g_tx_ddr_fifo_empty_i),
    .ten_g_tx_ddr_fifo_data_count_i (ten_g_tx_ddr_fifo_data_count_i),
    .ten_g_tx_ddr_fifo_rd_en_o      (ten_g_tx_ddr_fifo_rd_en_o),
    .tg_ddr_tx_comp_itg             (tg_ddr_tx_comp_itg),
        
    .tx_packet_len_i                (tx_packet_len_0),
    .udp_active_i                   (udp_active),
    .telemetry_on_o                 (telemetry_on)	
    );
wire almost_full;
//wire udp_rx_fifo_wr_en=udp_rx_axis_tvalid &&(!almost_full);
wire udp_rx_fifo_wr_en=udp_rx_axis_tvalid;
afifo32x1024_udp_rx udp_rx_fifo (
  .wr_clk(rx_clk_out),                // input wire wr_clk
  .rd_clk(ten_g_rxfifo_rdclk_i),                // input wire rd_clk
  .din({udp_rx_axis_tdata[31:0], udp_rx_axis_tdata[63:32]}),                      // input wire [63 : 0] din
  .wr_en(udp_rx_fifo_wr_en),                  // input wire wr_en
  .rd_en(ten_g_rxfifo_rden_i),                  // input wire rd_en
  .dout(ten_g_rxfifo_data_o),                    // output wire [31 : 0] dout
  .full(),                    // output wire full
  .almost_full(almost_full),      // output wire almost_full
  .empty(),                  // output wire empty
  .rd_data_count(ten_g_rxfifo_count_o)  // output wire [9 : 0] rd_data_count
);

/* Instantiate udp ip module */
/*
ila5x32 ila_udp (
.clk(tx_clk_out), // input wire clk
.probe0(udp_tx_axis_tdata[63:32]),
.probe1({udp_tx_axis_tvalid,udp_tx_axis_tready,udp_tx_axis_tlast,udp_tx_axis_tkeep,telemetry_rd_addr_o,telemetry_on}),
.probe2(udp_tx_axis_tdata[31:0]),
.probe3(telemetry_din_i[63:32]),
.probe4(telemetry_din_i[31:0])
);
*/
wire [31:0] local_ip_0;
blk_mem_gen_tgIP blk_local_ip (
  .clka(s_axi_aclk),    // input wire clka
  .wea(write_ip_en_i),      // input wire [0 : 0] wea
  .addra(0),  // input wire [0 : 0] addra
  .dina(local_ip_i),    // input wire [31 : 0] dina
  .clkb(rx_clk_out),    // input wire clkb
  .addrb(0),  // input wire [0 : 0] addrb
  .doutb(local_ip_0)  // output wire [31 : 0] doutb
);

wire [31:0] local_gateway_0;
blk_mem_gen_tgIP blk_gateway_ip (
  .clka(s_axi_aclk),    // input wire clka
  .wea(write_ip_en_i),      // input wire [0 : 0] wea
  .addra(0),  // input wire [0 : 0] addra
  .dina(local_gateway_i),    // input wire [31 : 0] dina
  .clkb(rx_clk_out),    // input wire clkb
  .addrb(0),  // input wire [0 : 0] addrb
  .doutb(local_gateway_0)  // output wire [31 : 0] doutbr
);

wire [31:0] remote_ip_0;
blk_mem_gen_tgIP blk_remote_ip (
  .clka(s_axi_aclk),    // input wire clka
  .wea(write_ip_en_i),      // input wire [0 : 0] wea
  .addra(0),  // input wire [0 : 0] addra
  .dina(remote_ip_i),    // input wire [31 : 0] dina
  .clkb(rx_clk_out),    // input wire clkb
  .addrb(0),  // input wire [0 : 0] addrb
  .doutb(remote_ip_0)  // output wire [31 : 0] doutb
);

wire [47:0] local_mac_0;
blk_mem_gen_tgMAC blk_local_mac (
  .clka(s_axi_aclk),    // input wire clka
  .wea(write_ip_en_i),      // input wire [0 : 0] wea
  .addra(0),  // input wire [0 : 0] addra
  .dina(local_mac_i),    // input wire [47 : 0] dina
  .clkb(rx_clk_out),    // input wire clkb
  .addrb(0),  // input wire [0 : 0] addrb
  .doutb(local_mac_0)  // output wire [47 : 0] doutb
);

wire [15:0] udp_port_0;
blk_mem_gen_tgPORT blk_udp_port (
  .clka(s_axi_aclk),    // input wire clka
  .wea(write_ip_en_i),      // input wire [0 : 0] wea
  .addra(0),  // input wire [0 : 0] addra
  .dina(udp_port_i[15:0]),    // input wire [15 : 0] dina
  .clkb(tx_clk_out),    // input wire clkb
  .addrb(0),  // input wire [0 : 0] addrb
  .doutb(udp_port_0)  // output wire [15 : 0] doutb
);

wire [15:0] dst_port_0;
blk_mem_gen_tgPORT blk_dst_port (
  .clka(s_axi_aclk),    // input wire clka
  .wea(write_ip_en_i),      // input wire [0 : 0] wea
  .addra(0),  // input wire [0 : 0] addra
  .dina(udp_port_i[31:16]),    // input wire [15 : 0] dina
  .clkb(tx_clk_out),    // input wire clkb
  .addrb(0),  // input wire [0 : 0] addrb
  .doutb(dst_port_0)  // output wire [15 : 0] doutb
);

wire [15:0] dst_port = (telemetry_on==1'b1)? 16'h0fa0 : dst_port_0;
udp_ip_0  udp
	(
	/*
	.local_ip_addr                   (32'hc0a80002),			//local ip address: 192.168.0.2
	.gateway                         (32'hc0a80001),			//gateway: 192.168.0.1
	.local_mac_addr                  (48'h00_0a_35_01_fe_c5),	//local mac address: 00_0a_35_01_fe_c5
	.dst_ip_addr                     (32'hc0a80003),			//destination ip address : 192.168.0.3
	.udp_src_port                    (16'h0fa0),				//source port: 4000
    .udp_dst_port	                 (16'h0fa0),				//destination port : 4000
    */
    .local_ip_addr                   (local_ip_0),			//local ip address: 192.168.0.2
	.gateway                         (local_gateway_0),			//gateway: 192.168.0.1
	.local_mac_addr                  (local_mac_0),	//local mac address: 00_0a_35_01_fe_c5
	.dst_ip_addr                     (remote_ip_0),			//destination ip address : 192.168.0.3
	.udp_src_port                    (udp_port_0),				//source port: 4000
    //.udp_dst_port	                 (udp_port_i[31:16]),				//destination port : 4000
    .udp_dst_port	                 (dst_port),				//destination port : 4000
    
	.udp_active						 (udp_active),				//udp ip is active, user data can be transferred.
	.rx_axis_aclk                    (rx_clk_out),
	.rx_axis_areset	                 (~user_rx_reset),
	.tx_axis_aclk                    (tx_clk_out),
    .tx_axis_areset	                 (~user_tx_reset),
	//user interface
	.udp_rcvd_src_ip_addr            (udp_rcvd_src_ip_addr ),
	.udp_rx_axis_tdata               (udp_rx_axis_tdata ),
    .udp_rx_axis_tkeep               (udp_rx_axis_tkeep ),
    .udp_rx_axis_tvalid	             (udp_rx_axis_tvalid),	 
    .udp_rx_axis_tlast               (udp_rx_axis_tlast ),
    .udp_rx_axis_tusr                (udp_rx_axis_tusr  ),	
	.udp_tx_axis_tdata               (udp_tx_axis_tdata ),
    .udp_tx_axis_tkeep               (udp_tx_axis_tkeep ),
    .udp_tx_axis_tvalid	             (udp_tx_axis_tvalid),	 
    .udp_tx_axis_tlast               (udp_tx_axis_tlast ),
    .udp_tx_axis_tready	             (udp_tx_axis_tready),	
	//mac interface
    .mac_rx_axis_tdata               (mac_rx_axis_tdata ),
    .mac_rx_axis_tkeep               (mac_rx_axis_tkeep ),
    .mac_rx_axis_tvalid	             (mac_rx_axis_tvalid),	 
    .mac_rx_axis_tlast               (mac_rx_axis_tlast ),
    .mac_rx_axis_tusr	             (~mac_rx_axis_tusr	),	 
	.mac_tx_axis_tdata               (mac_tx_axis_tdata ),
	.mac_tx_axis_tkeep               (mac_tx_axis_tkeep ),
	.mac_tx_axis_tvalid	             (mac_tx_axis_tvalid),
	.mac_tx_axis_tlast               (mac_tx_axis_tlast ),
    .mac_tx_axis_tready              (mac_tx_axis_tready)
    );

	
/* Instantiate 10G axi configuration module */	
 xxv_ethernet_0_axi4_lite_user_if i_xxv_ethernet_0_axi4_lite_user_if (
 .s_axi_aclk 		(s_axi_aclk),
 .s_axi_sreset 		(~s_axi_aresetn ),
 .stat_rx_aligned 	(stat_rx_block_lock_sync),
 .stat_reg_compare 	(),
 .rx_gt_locked		(rx_reset_n_sync),
 .restart 			(),
 .completion_status (0),
 .s_axi_pm_tick 	(pm_tick),
 .s_axi_awaddr 		(s_axi_awaddr),
 .s_axi_awvalid 	(s_axi_awvalid),
 .s_axi_awready 	(s_axi_awready),
 .s_axi_wdata 		(s_axi_wdata),
 .s_axi_wstrb 		(s_axi_wstrb),
 .s_axi_wvalid 		(s_axi_wvalid),
 .s_axi_wready 		(s_axi_wready),
 .s_axi_bresp 		(s_axi_bresp),
 .s_axi_bvalid 		(s_axi_bvalid),
 .s_axi_bready 		(s_axi_bready),
 .s_axi_araddr 		(s_axi_araddr),
 .s_axi_arvalid 	(s_axi_arvalid),
 .s_axi_arready 	(s_axi_arready),
 .s_axi_rdata 		(s_axi_rdata),
 .s_axi_rresp 		(s_axi_rresp),
 .s_axi_rvalid 		(s_axi_rvalid),
 .s_axi_rready 		(s_axi_rready)

);
wire [55:0] rx_preambleout;


xxv_ethernet_0 DUT
(
    .gt_rxp_in_0 	(sfp_rxp),
    .gt_rxn_in_0 	(sfp_rxn),
    .gt_txp_out_0 	(sfp_txp),
    .gt_txn_out_0 	(sfp_txn),
    .tx_clk_out_0 	(tx_clk_out),
    .rx_core_clk_0 	(rx_core_clk),
    .rx_clk_out_0 	(rx_clk_out),

 
    .s_axi_aclk_0 		(s_axi_aclk),
    .s_axi_aresetn_0 	(s_axi_aresetn),
    .s_axi_awaddr_0 	(s_axi_awaddr),
    .s_axi_awvalid_0 	(s_axi_awvalid),
    .s_axi_awready_0 	(s_axi_awready),
    .s_axi_wdata_0 		(s_axi_wdata),
    .s_axi_wstrb_0 		(s_axi_wstrb),
    .s_axi_wvalid_0 	(s_axi_wvalid),
    .s_axi_wready_0 	(s_axi_wready),
    .s_axi_bresp_0 		(s_axi_bresp),
    .s_axi_bvalid_0 	(s_axi_bvalid),
    .s_axi_bready_0 	(s_axi_bready),
    .s_axi_araddr_0 	(s_axi_araddr),
    .s_axi_arvalid_0 	(s_axi_arvalid),
    .s_axi_arready_0 	(s_axi_arready),
    .s_axi_rdata_0 		(s_axi_rdata),
    .s_axi_rresp_0 		(s_axi_rresp),
    .s_axi_rvalid_0 	(s_axi_rvalid),
    .s_axi_rready_0 	(s_axi_rready),
	
	
    .pm_tick_0 			(pm_tick),
    .rx_reset_0 		(rx_reset),
    .user_rx_reset_0 	(user_rx_reset),
    .rxrecclkout_0 		(),

    .user_reg0_0 		(),

//// RX User Interface Signals
    .rx_axis_tvalid_0 	(mac_rx_axis_tvalid),
    .rx_axis_tdata_0 	(mac_rx_axis_tdata),
    .rx_axis_tlast_0 	(mac_rx_axis_tlast),
    .rx_axis_tkeep_0 	(mac_rx_axis_tkeep),
    .rx_axis_tuser_0 	(mac_rx_axis_tuser),
    .rx_preambleout_0 	(rx_preambleout),

//// RX Stats Signals
	.stat_rx_block_lock_0 (stat_rx_block_lock),

	.tx_reset_0 		(tx_reset),
	.user_tx_reset_0 	(user_tx_reset),
//// TX User Interface Signals
    .tx_axis_tready_0 	(mac_tx_axis_tready),
    .tx_axis_tvalid_0 	(mac_tx_axis_tvalid),
    .tx_axis_tdata_0 	(mac_tx_axis_tdata),
    .tx_axis_tlast_0 	(mac_tx_axis_tlast),
    .tx_axis_tkeep_0 	(mac_tx_axis_tkeep),
    .tx_axis_tuser_0 	(mac_tx_axis_tuser),
    .tx_unfout_0 		(),
    .tx_preamblein_0 	(56'b0),

//// TX Control Signals
    .ctl_tx_send_lfi_0 	(1'b0),
    .ctl_tx_send_rfi_0 	(1'b0),
    .ctl_tx_send_idle_0 (1'b0),



    .gtwiz_reset_tx_datapath_0 	(gtwiz_reset_tx_datapath),
    .gtwiz_reset_rx_datapath_0 	(gtwiz_reset_rx_datapath),
    .gtpowergood_out_0 			(gtpowergood_out),
    .txoutclksel_in_0 			(txoutclksel_in),
    .rxoutclksel_in_0 			(rxoutclksel_in),
    .qpllreset_in_0 			(qpllreset_in),
    .gt_refclk_p 				(sfp_refclkp),
    .gt_refclk_n 				(sfp_refclkn),
    .gt_refclk_out 				(gt_refclk_out),
    .sys_reset 					(~rst_n),
    .dclk 						(s_axi_aclk)
);
assign udp_active_o=udp_active;
endmodule
