
/*
wr_rd_data[41:32]:
0-15				: other module use
255-16  	('h000)	: rsvn
511-256 	('h100)	: chx1
767-512 	('h200)	: chx2
1023-768 	('h300)	: rsvn
*/

module reg_cfg_orx
(
	input 				wr_clk    		, //200M
	input 				rd_clk    		, //200M
	input 				rst_n			,

	output reg 			out_vld			,
	output reg [31:0]	out_data		,
	input				in_vld			,
	input [42:0]		in_data		 	,//[42]:wr/rd(1:wr,0:rd),[41:32]:reg(the offset is increased by 1, not 4),[31:0]:data(if read ,data is novalid)

    output reg 	   		wr_flag	   	 	,
    output reg          wr_stop         ,
    output reg [31:0]   wr_addr	   	 	,
    output reg [39:0]   wr_len	   		,
    output reg [31:0]   wr_chan_sel	   	,
    output reg [31:0]   samplebegin_utcymd_o,
    output reg [31:0]   samplebegin_utchms_o,
    output reg [31:0]   time_sample_interval_o,
    output reg [31:0]   time_sample_counter_o,
    output reg [0:0]    time_sample_valid_o,
    output reg [0:0]    time_sample_rst_o,
    output reg [1:0]    tx_channel_sel_o   ,
    output reg [31:0]   tx_packet_number_max_o,
    output reg [31:0]   tx_packet_len_o, 
	//output reg  [0:0]        pps_sync_required_o,
    input 	   			ddr_pro_comp,
    input  [31:0]       time_sample_round_counter_i,
    output reg [31:0]   ten_gb_tx_interval_o,
    output reg [1:0]    decim_set_ok_o,
   	input [31:0]        ddr4_waddr_reg_i,
   	input [31:0]        iq_rxfifo_data_i,
    input [13:0]        iq_rxfifo_count_i,
    output              iq_rxfifo_rden_o
    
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
reg [31:0]     wr_test;
reg 			wr_rd_bit		;
reg [9:0]		reg_offset		;
reg [31:0]		reg_data		;

reg				wr_rd_en		;

reg	[31:0]		test_data		;

reg				rd_vld			;
reg	[31:0]		rd_data			;

reg [31:0]      wr_len_l        ;
reg [7:0]       wr_len_h        ;

/*************cfg reg write/read section**************/
assign reg_wr_wen 	= in_vld;
assign reg_wr_wdata = in_data;

assign reg_wr_ren = !reg_wr_empty;
always @(posedge wr_clk) begin
	wr_rd_en <= reg_wr_ren;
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
		wr_flag <= 1'b0;
		wr_addr <= 31'h0;
		wr_len <= 40'h0;
		time_sample_rst_o <= 1'b0;
		wr_chan_sel <= 32'h0;
		samplebegin_utcymd_o<=0;
		samplebegin_utchms_o<=0;
		time_sample_interval_o<=1024;
		time_sample_counter_o<=0;
		time_sample_valid_o<=1'b0;
		tx_channel_sel_o<=2'b00;
		tx_packet_number_max_o<=1024;
		ten_gb_tx_interval_o<=0;
		tx_packet_len_o<=1023;
		wr_stop <= 1'b1;
		decim_set_ok_o <= 2'b0;
	//	pps_sync_required_o<=1'b0;
	end
	else if(wr_rd_bit && wr_rd_en) begin
		case(reg_offset[7:0])
			8'd0: wr_flag 		<= reg_data[0];
			8'd1: wr_addr 		<= reg_data[31:0];
			8'd2: wr_len[31:0] 		<= reg_data;
			8'd3: wr_len[39:32]      <= reg_data[7:0];  //µ¥Î»£º4Byte
			8'd4: time_sample_rst_o  <= reg_data[0];
			8'd5: wr_chan_sel 	<= reg_data;
			8'd6: samplebegin_utcymd_o     <= reg_data;
			8'd7: samplebegin_utchms_o     <= reg_data;
			8'd8: time_sample_interval_o     <= reg_data;
			8'd9: time_sample_counter_o     <= reg_data;
			8'd10: time_sample_valid_o     <= reg_data[0];
			8'd11: tx_channel_sel_o 	<= reg_data;
			8'd12: tx_packet_number_max_o 	<= reg_data;
			8'd13: ten_gb_tx_interval_o 	<= reg_data;	
			8'd14: tx_packet_len_o     <= reg_data;
			8'd15: wr_stop     <= reg_data[0];    
			8'd16: decim_set_ok_o       <=reg_data[1:0];
		//	8'd11: pps_sync_required_o     <= reg_data[0];
			default: begin 
			   ;			    
			end
		endcase
	end
	else begin
	   time_sample_rst_o <= 1'b0;
	end
end

assign iq_rxfifo_rden_o=(!wr_rd_bit && wr_rd_en)& (reg_offset[7:0]==8'd9);
/*************cfg reg read resp section**************/
always @(posedge wr_clk) begin
	if(!wr_rd_bit && wr_rd_en) begin
		case(reg_offset[7:0])
			8'd0: rd_data <= wr_flag 			;
			8'd1: rd_data <= wr_addr 			;
			8'd2: rd_data <= wr_len 			;
			8'd3: rd_data <= ddr_pro_comp 		;
			8'd4: rd_data <= wr_test 		    ;
			8'd5: rd_data <= wr_chan_sel 		;
			8'd6: rd_data <= time_sample_round_counter_i 		;
			8'd7: rd_data <= ddr4_waddr_reg_i 		;
			8'd8: rd_data <= iq_rxfifo_data_i 		;
			8'd9: rd_data <= iq_rxfifo_count_i 		;
			default: ;
		endcase
	end
end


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


endmodule
