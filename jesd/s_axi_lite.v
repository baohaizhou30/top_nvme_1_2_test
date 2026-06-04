

module s_axi_lite
(
	input 				s_axi_ctrl_aclk    		, //200M
	input 				pre_clk    				, //491.52M
	input 				tx_refclk    			, //368.64M
	input 				rx_refclk    			, //368.64M
    input 				s_axi_ctrl_aresetn      ,

//write
    input	[31:0] 		s_axi_ctrl_awaddr       ,
    input				s_axi_ctrl_awvalid      ,
    output	reg			s_axi_ctrl_awready      ,

    input 	[31:0]		s_axi_ctrl_wdata        ,
    input 				s_axi_ctrl_wvalid       ,
    output 	reg			s_axi_ctrl_wready       ,

    output 	[1:0]		s_axi_ctrl_bresp        ,
    output 	reg			s_axi_ctrl_bvalid       ,
    input 				s_axi_ctrl_bready       ,

//read
    input 	[31:0]		s_axi_ctrl_araddr       ,
    input 				s_axi_ctrl_arvalid      ,
    output 				s_axi_ctrl_arready      ,

    output  reg [31:0]	s_axi_ctrl_rdata        ,
    output 	reg			s_axi_ctrl_rvalid       ,
    input 				s_axi_ctrl_rready       ,
    output 	[1:0]		s_axi_ctrl_rresp        ,

//reset signal
	output				cfr_resetn				,
	output				cpg_resetn				,
	output				dpd_resetn				,
	output				jesd_tx_resetn			,
	output				jesd_rx_resetn			,
	output	[1:0]		led_test				,
	
//orx signal
	output				recv_en					,
	output 	[15:0]		srx_cfg_vld				,
	output	[7:0]		srx_cfg_user			,

	output	[3:0]		test_valid				,
	output	[7:0]		chan_num				,
	
//PL register configuration
	input				rd_vld					,
	input [31:0]		rd_data					,
	output reg			wr_rd_vld				,
	output reg [42:0]	wr_rd_data				 //[42]:wr/rd(1:wr,0:rd),[41:32]:reg(the offset is increased by 1, not 4),[31:0]:data(if read ,data is novalid)
);

localparam  	IDLE        = 3'b001,
				RD_WAIT     = 3'b010,
				RD_RESP     = 3'b100;
localparam  	IDLE_BIT    = 0		,
				RD_WAIT_BIT = 1		,
				RD_RESP_BIT = 2		;
				
localparam		SYNC_WIDTH	= 8		;

wire [9:0]		mm_addr_word		;
reg [31:0]		mm_addr				;
reg [31:0]		mm_wr_data			;
reg 			mm_wr_en			;
reg [31:0]		mm_rd_data			;

reg 			mm_wr_rd_en			;

wire			cfr_rstn			;
wire			cpg_rstn			;
wire			dpd_rstn			;
wire			jesd_tx_rstn		;
wire			jesd_rx_rstn		;

reg [31:0] 		tmp_data_sel		;

reg [2:0] 		cur_state			;
reg [2:0] 		next_state			;
reg [2:0] 		last_state			;

reg [31:0] 		rst_reg				;
reg [31:0] 		led_reg				;
reg [0:0] 		orx_recv_en			;
reg [15:0] 		orx_srx_vld			;
reg [7:0] 		orx_srx_user		;

reg [3:0] 		test_mode_en		;
reg [7:0] 		test_chan_en		;

wire [6:0] 		rst_post			;
wire [6:0] 		rst_post_reg		;

reg 			wr_rd_bit			; //1:wr,0:rd

wire			jesd_tx_resetn_r	;
wire			jesd_rx_resetn_r	;

/***************axi lite write section **************/
//axi lite control
always @(posedge s_axi_ctrl_aclk) begin
	if(!s_axi_ctrl_aresetn)
		s_axi_ctrl_awready <= 1'b0;
	else
		s_axi_ctrl_awready <= 1'b1;
end

always @(posedge s_axi_ctrl_aclk) begin
	if(s_axi_ctrl_awvalid)
		mm_addr <= s_axi_ctrl_awaddr[31:0];
	else if(s_axi_ctrl_arvalid && s_axi_ctrl_arready)
		mm_addr <= s_axi_ctrl_araddr[31:0];
end
assign mm_addr_word = mm_addr[11:2];


always @(posedge s_axi_ctrl_aclk) begin
	if(s_axi_ctrl_wvalid && s_axi_ctrl_wready)
		s_axi_ctrl_wready <= 1'b0;
	else if(s_axi_ctrl_awvalid)
		s_axi_ctrl_wready <= 1'b1;
end
always @(posedge s_axi_ctrl_aclk) begin
	if(s_axi_ctrl_wvalid && s_axi_ctrl_wready)
		mm_wr_data <= s_axi_ctrl_wdata;
end
always @(posedge s_axi_ctrl_aclk) begin
	if(s_axi_ctrl_bvalid && s_axi_ctrl_bready)
		s_axi_ctrl_bvalid <= 1'b0;
	else if(s_axi_ctrl_wvalid && s_axi_ctrl_wready)
		s_axi_ctrl_bvalid <= 1'b1;
end
assign s_axi_ctrl_bresp = 2'b0;

always @(posedge s_axi_ctrl_aclk) begin
	mm_wr_en <= s_axi_ctrl_wvalid & s_axi_ctrl_wready;
end

always @(posedge s_axi_ctrl_aclk) begin
	if(!s_axi_ctrl_aresetn) begin
		rst_reg <= 32'h8;
		led_reg <= 32'h2;
		orx_srx_vld <= 16'd1000;
	end
	else if(mm_wr_en && !(|mm_addr_word[9:8])) begin
		case(mm_addr_word[3:0])
			4'd0: rst_reg <= mm_wr_data;
			4'd1: led_reg <= mm_wr_data;
			4'd2: orx_recv_en <= mm_wr_data[0];
			4'd3: orx_srx_vld <= mm_wr_data[15:0];
			4'd4: orx_srx_user <= mm_wr_data[7:0];
			4'd5: test_mode_en <= mm_wr_data[3:0];
			4'd6: test_chan_en <= mm_wr_data[7:0];
			default: ;
		endcase
	end
end

always @(posedge s_axi_ctrl_aclk) begin
	if(s_axi_ctrl_wvalid && s_axi_ctrl_wready || s_axi_ctrl_arvalid && s_axi_ctrl_arready)
		mm_wr_rd_en <= 1'b1;
	else
		mm_wr_rd_en <= 1'b0;
end
always @(posedge s_axi_ctrl_aclk) begin
	if(|mm_addr_word[9:8])
		wr_rd_vld <= mm_wr_rd_en;
	else
		wr_rd_vld <= 1'b0;
end

always @(posedge s_axi_ctrl_aclk) begin
	if(s_axi_ctrl_wvalid && s_axi_ctrl_wready)
		wr_rd_bit <= 1'b1;
	else if(s_axi_ctrl_arvalid && s_axi_ctrl_arready)
		wr_rd_bit <= 1'b0;
end
always @(posedge s_axi_ctrl_aclk) begin
	wr_rd_data <= {wr_rd_bit,mm_addr_word,mm_wr_data};
end

/***************axi lite read section **************/
always @(posedge s_axi_ctrl_aclk) begin
	if(!s_axi_ctrl_aresetn) begin
		cur_state	<= IDLE;
		last_state 	<= IDLE;
	end
	else begin
		cur_state 	<= next_state;
		last_state 	<= cur_state;
	end
end
always @(*) begin
	case(1'b1)
		cur_state[IDLE_BIT]: begin
			if(s_axi_ctrl_arvalid)
				next_state = RD_WAIT;
			else
				next_state = IDLE; 
		end
		cur_state[RD_WAIT_BIT]: begin
			if(!(|mm_addr_word[9:8]) || rd_vld)
				next_state = RD_RESP;
			else
				next_state = RD_WAIT; 
		end
		cur_state[RD_RESP_BIT]: begin
			if(s_axi_ctrl_rvalid && s_axi_ctrl_rready)
				next_state = IDLE;
			else
				next_state = RD_RESP; 
		end
		default: next_state = IDLE;
	endcase
end

assign s_axi_ctrl_arready = cur_state[IDLE_BIT];

always @(posedge s_axi_ctrl_aclk) begin
        if(!(|s_axi_ctrl_araddr[11:10])) begin
                case(s_axi_ctrl_araddr[5:2])
                        4'd0: tmp_data_sel         <= rst_post_reg           ;
                        4'd1: tmp_data_sel         <= led_reg                ;
                        4'd2: tmp_data_sel  <= orx_recv_en         ;
                        4'd3: tmp_data_sel  <= orx_srx_vld         ;
                        4'd4: tmp_data_sel         <= orx_srx_user        ;
                        4'd5: tmp_data_sel         <= test_mode_en        ;
                        4'd6: tmp_data_sel         <= test_chan_en        ;
                        default: tmp_data_sel <= 32'h12345678;
                endcase
        end
end
always @(posedge s_axi_ctrl_aclk) begin
	if(rd_vld)
		mm_rd_data <= rd_data;
	else
		mm_rd_data <= tmp_data_sel;
end
always @(posedge s_axi_ctrl_aclk) begin
	if(cur_state[RD_RESP_BIT] && last_state[RD_WAIT_BIT])
		s_axi_ctrl_rdata <= mm_rd_data;
end

always @(posedge s_axi_ctrl_aclk) begin
	if(s_axi_ctrl_rvalid && s_axi_ctrl_rready)
		s_axi_ctrl_rvalid <= 1'b0;
	else if(cur_state[RD_RESP_BIT])
		s_axi_ctrl_rvalid <= 1'b1;
end
assign s_axi_ctrl_rresp = 2'b0;


//reset control
assign led_test = led_reg[1:0];

assign cfr_rstn = rst_reg[0];
assign cpg_rstn = rst_reg[1];
assign dpd_rstn = rst_reg[2];
assign jesd_tx_rstn = !rst_reg[3];
assign jesd_rx_rstn = !rst_reg[3];

//assign jesd_rx_resetn = 1'b0;
//assign jesd_tx_resetn = 1'b0;
assign jesd_rx_resetn = jesd_rx_resetn_r;
assign jesd_tx_resetn = jesd_tx_resetn_r;
assign rst_post = {jesd_rx_resetn,jesd_tx_resetn,jesd_rx_resetn_r,jesd_tx_resetn_r,dpd_resetn,cpg_resetn,cfr_resetn};
xpm_cdc_array_single #(
	.DEST_SYNC_FF	(4			),
	.INIT_SYNC_FF	(0			),
	.SIM_ASSERT_CHK	(0			),
	.SRC_INPUT_REG	(0			),
	.WIDTH			(7			) 
)
xpm_array_rst_post 	(
	.dest_out		(rst_post_reg		),

	.dest_clk		(s_axi_ctrl_aclk	),
	.src_clk		(0					),
	.src_in			(rst_post			)
);
/********************************************/
/********************************************/
xpm_cdc_async_rst #
(
    .DEST_SYNC_FF	(SYNC_WIDTH),    // DECIMAL; range: 2-10
    .INIT_SYNC_FF	(0),    		 // DECIMAL; 0=disable simulation init values, 1=enable simulation init values
    .RST_ACTIVE_HIGH(0)  			 // DECIMAL; 0=active low reset, 1=active high reset
)
xpm_async_rst_cfr (
    .dest_arst		(cfr_resetn	), // 1-bit output: src_arst asynchronous reset signal synchronized to destination
                             // clock domain. This output is registered. NOTE: Signal asserts asynchronously
                             // but deasserts synchronously to dest_clk. Width of the reset signal is at least
                             // (DEST_SYNC_FF*dest_clk) period.

    .dest_clk		(pre_clk	),   // 1-bit input: Destination clock.
    .src_arst		(cfr_rstn	)    // 1-bit input: Source asynchronous reset signal.
);

xpm_cdc_async_rst #
(
    .DEST_SYNC_FF	(SYNC_WIDTH),    // DECIMAL; range: 2-10
    .INIT_SYNC_FF	(0),    		 // DECIMAL; 0=disable simulation init values, 1=enable simulation init values
    .RST_ACTIVE_HIGH(0)  			 // DECIMAL; 0=active low reset, 1=active high reset
)
xpm_async_rst_cpg (
    .dest_arst		(cpg_resetn	), // 1-bit output: src_arst asynchronous reset signal synchronized to destination
                             // clock domain. This output is registered. NOTE: Signal asserts asynchronously
                             // but deasserts synchronously to dest_clk. Width of the reset signal is at least
                             // (DEST_SYNC_FF*dest_clk) period.

    .dest_clk		(pre_clk	),   // 1-bit input: Destination clock.
    .src_arst		(cpg_rstn	)    // 1-bit input: Source asynchronous reset signal.
);


xpm_cdc_async_rst #
(
    .DEST_SYNC_FF	(SYNC_WIDTH),    // DECIMAL; range: 2-10
    .INIT_SYNC_FF	(0),    		 // DECIMAL; 0=disable simulation init values, 1=enable simulation init values
    .RST_ACTIVE_HIGH(0)  			 // DECIMAL; 0=active low reset, 1=active high reset
)
xpm_async_rst_dpd (
    .dest_arst		(dpd_resetn	), // 1-bit output: src_arst asynchronous reset signal synchronized to destination
                             // clock domain. This output is registered. NOTE: Signal asserts asynchronously
                             // but deasserts synchronously to dest_clk. Width of the reset signal is at least
                             // (DEST_SYNC_FF*dest_clk) period.

    .dest_clk		(pre_clk	),   // 1-bit input: Destination clock.
    .src_arst		(dpd_rstn	)    // 1-bit input: Source asynchronous reset signal.
);

xpm_cdc_async_rst #
(
    .DEST_SYNC_FF	(SYNC_WIDTH),    // DECIMAL; range: 2-10
    .INIT_SYNC_FF	(0),    		 // DECIMAL; 0=disable simulation init values, 1=enable simulation init values
    .RST_ACTIVE_HIGH(0)  			 // DECIMAL; 0=active low reset, 1=active high reset
)
async_tx_jesd (
    .dest_arst		(jesd_tx_resetn_r	), // 1-bit output: src_arst asynchronous reset signal synchronized to destination
                             // clock domain. This output is registered. NOTE: Signal asserts asynchronously
                             // but deasserts synchronously to dest_clk. Width of the reset signal is at least
                             // (DEST_SYNC_FF*dest_clk) period.

    .dest_clk		(pre_clk		),   // 1-bit input: Destination clock.
    .src_arst		(jesd_tx_rstn	)    // 1-bit input: Source asynchronous reset signal.
);
xpm_cdc_async_rst #
(
    .DEST_SYNC_FF	(SYNC_WIDTH),    // DECIMAL; range: 2-10
    .INIT_SYNC_FF	(0),    		 // DECIMAL; 0=disable simulation init values, 1=enable simulation init values
    .RST_ACTIVE_HIGH(0)  			 // DECIMAL; 0=active low reset, 1=active high reset
)
async_rx_jesd (
    .dest_arst		(jesd_rx_resetn_r	), // 1-bit output: src_arst asynchronous reset signal synchronized to destination
                             // clock domain. This output is registered. NOTE: Signal asserts asynchronously
                             // but deasserts synchronously to dest_clk. Width of the reset signal is at least
                             // (DEST_SYNC_FF*dest_clk) period.

    .dest_clk		(pre_clk		),   // 1-bit input: Destination clock.
    .src_arst		(jesd_rx_rstn	)    // 1-bit input: Source asynchronous reset signal.
);

/********************************************/
/********************************************/
//data-source enable for test dpd
xpm_cdc_single #(
	.DEST_SYNC_FF(4),   // DECIMAL; range: 2-10
	.INIT_SYNC_FF(0),   // DECIMAL; 0=disable simulation init values, 1=enable simulation init values
	.SIM_ASSERT_CHK(0), // DECIMAL; 0=disable simulation messages, 1=enable simulation messages
	.SRC_INPUT_REG(0)   // DECIMAL; 0=do not register input, 1=register input
)
xpm_recv_en (
	.dest_out	(recv_en), // 1-bit output: src_in synchronized to the destination clock domain. This output is
                        // registered.

	.dest_clk	(pre_clk), // 1-bit input: Clock signal for the destination clock domain.
	.src_clk	(0),   // 1-bit input: optional; required when SRC_INPUT_REG = 1
	.src_in		(orx_recv_en)      // 1-bit input: Input signal to be synchronized to dest_clk domain.
);

//sync capture period for test dpd capturemode_1
xpm_cdc_array_single #(
	.DEST_SYNC_FF	(4),   // DECIMAL; range: 2-10
	.INIT_SYNC_FF	(0),   // DECIMAL; 0=disable simulation init values, 1=enable simulation init values
	.SIM_ASSERT_CHK	(0), // DECIMAL; 0=disable simulation messages, 1=enable simulation messages
	.SRC_INPUT_REG	(0),  // DECIMAL; 0=do not register input, 1=register input
	.WIDTH			(16)           // DECIMAL; range: 1-1024
)
xpm_srx_vld (
	.dest_out	(srx_cfg_vld), // 1-bit output: src_in synchronized to the destination clock domain. This output is
                        // registered.

	.dest_clk	(pre_clk), // 1-bit input: Clock signal for the destination clock domain.
	.src_clk	(0),   // 1-bit input: optional; required when SRC_INPUT_REG = 1
	.src_in		(orx_srx_vld)      // 1-bit input: Input signal to be synchronized to dest_clk domain.
);

//sync capture trigger for test dpd capturemode_1
xpm_cdc_array_single #(
	.DEST_SYNC_FF	(4),   // DECIMAL; range: 2-10
	.INIT_SYNC_FF	(0),   // DECIMAL; 0=disable simulation init values, 1=enable simulation init values
	.SIM_ASSERT_CHK	(0), // DECIMAL; 0=disable simulation messages, 1=enable simulation messages
	.SRC_INPUT_REG	(0),  // DECIMAL; 0=do not register input, 1=register input
	.WIDTH			(8)           // DECIMAL; range: 1-1024
)
xpm_array_srx_cfg (
	.dest_out	(srx_cfg_user), // WIDTH-bit output: src_in synchronized to the destination clock domain. This
                        // output is registered.

	.dest_clk	(pre_clk), // 1-bit input: Clock signal for the destination clock domain.
	.src_clk	(0),   // 1-bit input: optional; required when SRC_INPUT_REG = 1
	.src_in		(orx_srx_user)      // WIDTH-bit input: Input single-bit array to be synchronized to destination clock
                        // domain. It is assumed that each bit of the array is unrelated to the others. This
                        // is reflected in the constraints applied to this macro. To transfer a binary value
                        // losslessly across the two clock domains, use the XPM_CDC_GRAY macro instead.

);


/********************************************/
/********************************************/
//tx data-source mode select for test jesd
xpm_cdc_array_single #(
	.DEST_SYNC_FF	(4	),
	.INIT_SYNC_FF	(0	),
	.SIM_ASSERT_CHK	(0	),
	.SRC_INPUT_REG	(0	),
	.WIDTH			(4	) 
)
xpm_array_test_mode (
	.dest_out	(test_valid		),

	.dest_clk	(pre_clk		),
	.src_clk	(0				),
	.src_in		(test_mode_en	)
);

//tx data-source type select for test jesd
xpm_cdc_array_single #(
	.DEST_SYNC_FF	(4	),
	.INIT_SYNC_FF	(0	),
	.SIM_ASSERT_CHK	(0	),
	.SRC_INPUT_REG	(0	),
	.WIDTH			(8	) 
)
xpm_array_chan_sel (
	.dest_out	(chan_num		),

	.dest_clk	(pre_clk		),
	.src_clk	(0				),
	.src_in		(test_chan_en	)
);


endmodule

