

module tm_dn_top
(
	input 				clk    				, //245.76
	input 				radio_clk    		, //491.52
	input 				clk_491	    		, //491.52
	input 				rst_n				,

	input				tri_10ms			, //for align
	input	[15:0]		tm_adv_point		, //compensation for path delay
	output wire  	    tm_pp_vld			,

	input				tm_start_flag		,
	input				tm_once_mode		,
	input [63:0]		tm_len				,
	input [31:0]		tm_gap_cycle		,
	input				tm_half_rate_mode	,
	input				tm_skip_32b_mode	,
	
	//addr section
	output  	[48:0]	axi_araddr			,
	output 		[1:0]	axi_arburst			,
	output 		[3:0]	axi_arcache			,
	output 		[5:0]	axi_arid			,
	output   	[7:0]	axi_arlen			,
	output 				axi_arlock			,
	output 		[2:0]	axi_arprot			,
	output 		[3:0]	axi_arqos			,
	input 				axi_arready			,
	output 		[2:0]	axi_arsize			,
	output 				axi_aruser			,
	output 				axi_arvalid			,
//data section
	input 		[127:0]	axi_rdata			,
	input 		[5:0]	axi_rid				,
	input 				axi_rlast			,
	output 				axi_rready			,
	input 		[1:0]	axi_rresp			,
	input 				axi_rvalid			,

    output      [31:0]  o_debug             ,

    output    [31:0]    o_loop_dout     	,
    output              o_loop_dvld     	,

    input   [31:0]      i_tm_coe       	 	,
	output reg			out_vld				,
	output reg [31:0]	out_data			,
	
	output reg [31:0] 	ps_rf_data	    ,
	output reg 			ps_rf_en				

);

wire [31:0]         i_data_data 		;
wire                i_data_dvld 		;
reg  [31:0] 		hb_data_in			;
reg 		 		hb_data_vld			;

	
wire [127:0]		m_axis_mm2s_tdata	;
wire [15:0]			m_axis_mm2s_tkeep	; //4096B align,all:16'hffff
wire 				m_axis_mm2s_tlast	;
wire  				m_axis_mm2s_tready	;
wire 				m_axis_mm2s_tvalid	;

reg [7:0] 			pp_vld			;
reg 				comp_flag		;
reg 	 			cross_pp_vld	;
reg 	 			cross_pp_vld_r	;

reg 	 			rd_comp_set		;
wire 	 			rd_comp_clr		;

wire				tm_enable		;
wire				tm_once_mode_sync;
wire				tm_half_rate_mode_sync;
wire				tm_skip_32b_mode_radio_sync;
wire [63:0]			tm_trans_num	;
wire [31:0]			tm_gap_cycle_sync;

reg					tm_enable_r		;
reg					tm_once_mode_r	;
reg [63:0]			tm_trans_num_r	;
reg [31:0]			tm_gap_cycle_r	;
reg [10:0]			tm_skip_word_cnt;
wire				tm_skip_word	;

reg					hb_interp_have_prev		;
reg					hb_interp_avg_pending	;
reg					hb_interp_wait_next		;
reg [31:0]			hb_interp_prev			;
reg [31:0]			hb_interp_avg			;

function [15:0] signed_avg16;
	input [15:0] a;
	input [15:0] b;
	reg signed [16:0] sum;
	begin
		sum = {a[15], a} + {b[15], b};
		signed_avg16 = sum >>> 1;
	end
endfunction

wire [31:0]			hb_interp_avg_next;

assign hb_interp_avg_next = {signed_avg16(hb_interp_prev[31:16], hb_data_in[31:16]),
							 signed_avg16(hb_interp_prev[15:0], hb_data_in[15:0])};

/*********************************************/
xpm_cdc_single #(
	.DEST_SYNC_FF		(4),
	.INIT_SYNC_FF		(0),
	.SIM_ASSERT_CHK		(0),
	.SRC_INPUT_REG		(0) 
)
xpm_dma_start (
	.dest_out	(tm_enable		),

	.dest_clk	(clk			),
	.src_clk	(0				),
	.src_in		(tm_start_flag	) 
);

xpm_cdc_single #(
	.DEST_SYNC_FF		(4),
	.INIT_SYNC_FF		(0),
	.SIM_ASSERT_CHK		(0),
	.SRC_INPUT_REG		(0)
)
xpm_dma_once_mode (
	.dest_out	(tm_once_mode_sync	),

	.dest_clk	(clk				),
	.src_clk	(0					),
	.src_in		(tm_once_mode		)
);

xpm_cdc_array_single #(
	.DEST_SYNC_FF	(4	),
	.INIT_SYNC_FF	(0	),
	.SIM_ASSERT_CHK	(0	),
	.SRC_INPUT_REG	(0	),
	.WIDTH			(64	) 
)
xpm_dma_len (
	.dest_out	(tm_trans_num	),

	.dest_clk	(clk			),
	.src_clk	(0				),
	.src_in		(tm_len			)
);

xpm_cdc_array_single #(
	.DEST_SYNC_FF	(4	),
	.INIT_SYNC_FF	(0	),
	.SIM_ASSERT_CHK	(0	),
	.SRC_INPUT_REG	(0	),
	.WIDTH			(32	)
)
xpm_dma_gap_cycle (
	.dest_out	(tm_gap_cycle_sync	),

	.dest_clk	(clk				),
	.src_clk	(0					),
	.src_in		(tm_gap_cycle		)
);

xpm_cdc_single #(
	.DEST_SYNC_FF		(4),
	.INIT_SYNC_FF		(0),
	.SIM_ASSERT_CHK		(0),
	.SRC_INPUT_REG		(0)
)
xpm_tm_half_rate_mode (
	.dest_out	(tm_half_rate_mode_sync	),

	.dest_clk	(radio_clk				),
	.src_clk	(0						),
	.src_in		(tm_half_rate_mode		)
);

xpm_cdc_single #(
	.DEST_SYNC_FF		(4),
	.INIT_SYNC_FF		(0),
	.SIM_ASSERT_CHK		(0),
	.SRC_INPUT_REG		(0)
)
xpm_tm_skip_32b_mode (
	.dest_out	(tm_skip_32b_mode_radio_sync	),

	.dest_clk	(radio_clk				),
	.src_clk	(0						),
	.src_in		(tm_skip_32b_mode		)
);




/*********************************************/
always @(posedge radio_clk) begin
	if(!rst_n)
		pp_vld <= 8'b0;
	else if(tm_pp_vld)
		pp_vld <= 8'h1;
	else
		pp_vld <= pp_vld << 1;
end
always @(posedge radio_clk) begin
	comp_flag <= |pp_vld;
end

always @(posedge clk) begin
	if(!rst_n) begin
		cross_pp_vld <= 1'b0;
		cross_pp_vld_r <= 1'b0;

	end
	else begin
		cross_pp_vld <= comp_flag;
		cross_pp_vld_r <= cross_pp_vld;
	end
end
always @(posedge clk) begin
	if(!cross_pp_vld_r && cross_pp_vld)
		rd_comp_set <= 1'b1;
	else if(rd_comp_clr)
		rd_comp_set <= 1'b0;
end


/*********************************************/
reg 		pp_fir_comp				;
reg [3:0] 	pp_fir_cnt				;

reg 		radio_trans_flag_r		;
reg 		radio_trans_flag		;

reg 		pulse_10ms_r			;
reg 		pulse_10ms_2r			;
reg 		pulse_10ms				;
reg 		cross_pulse_10ms		;
reg [7:0]	pulse_10ms_shift	= 0	;

reg [15:0]	tm_pre_point			;
reg [15:0]	tm_pre_point_r			;

always @(posedge clk) begin
	if(!rst_n)
		pp_fir_cnt <= 4'b0;
	else if(!tm_enable_r)
		pp_fir_cnt <= 4'b0;
	else if(m_axis_mm2s_tvalid && m_axis_mm2s_tlast)
		pp_fir_cnt <= pp_fir_cnt + 1'b1;
end
always @(posedge clk) begin
	if(!rst_n)
		pp_fir_comp <= 1'b0;
	else if(!tm_enable_r)
		pp_fir_comp <= 1'b0;
	else if(m_axis_mm2s_tvalid && m_axis_mm2s_tlast && (pp_fir_cnt == 4'd1))
		pp_fir_comp <= 1'b1;
end
always @(posedge radio_clk) begin
	radio_trans_flag_r 	<= pp_fir_comp;
	radio_trans_flag	 <= radio_trans_flag_r;
end

always @(posedge radio_clk) begin
	pulse_10ms_r 	<= tri_10ms		;
	pulse_10ms_2r	<= pulse_10ms_r	;
end
always @(posedge radio_clk) begin
	pulse_10ms 		<= !pulse_10ms_2r & pulse_10ms_r;
end

always @(posedge radio_clk) begin
	if(!pulse_10ms_2r & pulse_10ms_r)
		pulse_10ms_shift <= 8'b1;
	else
		pulse_10ms_shift <= pulse_10ms_shift << 1;
end
always @(posedge radio_clk) begin
	cross_pulse_10ms <= |pulse_10ms_shift;
end

always @(posedge radio_clk) begin
	tm_pre_point 	<= tm_adv_point;
	tm_pre_point_r 	<= tm_pre_point;
end


dma_axi_rd dma_axi_rd_u
(
	.clk    			(clk    			), //245.76
	.rst_n				(rst_n				),

	.rd_comp_set		(rd_comp_set		),
	.rd_comp_clr		(rd_comp_clr		),

	.tm_enable			(tm_enable_r		),
	.tm_once_mode		(tm_once_mode_r		),
	.tm_trans_num		(tm_trans_num_r		),
	.tm_gap_cycle		(tm_gap_cycle_r		),

	.axi_araddr			(axi_araddr			),
	.axi_arburst		(axi_arburst		),
	.axi_arcache		(axi_arcache		),
	.axi_arid			(axi_arid			),
	.axi_arlen			(axi_arlen			),
	.axi_arlock			(axi_arlock			),
	.axi_arprot			(axi_arprot			),
	.axi_arqos			(axi_arqos			),
	.axi_arready		(axi_arready		),
	.axi_arsize			(axi_arsize			),
	.axi_aruser			(axi_aruser			),
	.axi_arvalid		(axi_arvalid		),

	.axi_rdata			(axi_rdata			),
	.axi_rid			(axi_rid			),
	.axi_rlast			(axi_rlast			),
	.axi_rready			(axi_rready			),
	.axi_rresp			(axi_rresp			),
	.axi_rvalid			(axi_rvalid			),

	.m_axis_mm2s_tdata	(m_axis_mm2s_tdata	),
	.m_axis_mm2s_tkeep	(m_axis_mm2s_tkeep	), //4096B align,all:16'hffff
	.m_axis_mm2s_tlast	(m_axis_mm2s_tlast	),
	.m_axis_mm2s_tready	(m_axis_mm2s_tready	),
	.m_axis_mm2s_tvalid	(m_axis_mm2s_tvalid	)
);

tm_debug tm_debug_u
(
	.clk    			(clk    			), //245.76
	.radio_clk    		(radio_clk			), //491.52
	.rst_n				(rst_n				), //!m245_rst

	.tri_10ms			(pulse_10ms			), //for align
	.tm_adv_point		(tm_pre_point_r		), //compensation for path delay
	.tm_start_flag		(radio_trans_flag	), //ensure 10ms alignment every time
	.tm_half_rate_mode	(tm_half_rate_mode_sync),
	.tm_pp_vld			(tm_pp_vld			),

	.m_axis_mm2s_tdata	(m_axis_mm2s_tdata	),
	.m_axis_mm2s_tkeep	(m_axis_mm2s_tkeep	), //4096B align,all:16'hffff
	.m_axis_mm2s_tlast	(m_axis_mm2s_tlast	),
	.m_axis_mm2s_tready	(m_axis_mm2s_tready	),
	.m_axis_mm2s_tvalid	(m_axis_mm2s_tvalid	),

	.out_vld			(i_data_dvld		),
	.out_data			(i_data_data		)
);

assign tm_skip_word = tm_skip_32b_mode_radio_sync && i_data_dvld && (tm_skip_word_cnt < 11'd8);

always @(posedge radio_clk) begin
	if(!rst_n || !radio_trans_flag || !tm_skip_32b_mode_radio_sync)
		tm_skip_word_cnt <= 11'b0;
	else if(i_data_dvld) begin
		if(tm_skip_word_cnt == 11'd2047)
			tm_skip_word_cnt <= 11'b0;
		else
			tm_skip_word_cnt <= tm_skip_word_cnt + 1'b1;
	end
end

always @(posedge radio_clk) begin
    hb_data_vld <= i_data_dvld && !tm_skip_word;
//    hb_data_in <= {i_data_data[7:0],i_data_data[15:8],i_data_data[23:16],i_data_data[31:24]};
    hb_data_in <= {i_data_data[23:16],i_data_data[31:24],i_data_data[7:0],i_data_data[15:8]};  //  //20230612 adding for zkj :swap iq     
end
always @(posedge radio_clk) begin
	if(!rst_n) begin
		out_vld 				<= 1'b0;
		out_data 				<= 32'b0;
		hb_interp_have_prev 	<= 1'b0;
		hb_interp_avg_pending 	<= 1'b0;
		hb_interp_wait_next 	<= 1'b0;
		hb_interp_prev 			<= 32'b0;
		hb_interp_avg 			<= 32'b0;
	end
	else if(!tm_half_rate_mode_sync) begin
		out_vld 				<= hb_data_vld;
		out_data 				<= hb_data_in;
		hb_interp_have_prev 	<= 1'b0;
		hb_interp_avg_pending 	<= 1'b0;
		hb_interp_wait_next 	<= 1'b0;
		hb_interp_prev 			<= 32'b0;
		hb_interp_avg 			<= 32'b0;
	end
	else begin
		out_vld <= 1'b0;

		if(hb_interp_avg_pending) begin
			out_vld 				<= 1'b1;
			out_data 				<= hb_interp_avg;
			hb_interp_avg_pending 	<= 1'b0;
			hb_interp_wait_next 	<= 1'b0;
		end
		else if(hb_data_vld) begin
			if(hb_interp_have_prev) begin
				out_vld 				<= 1'b1;
				out_data 				<= hb_interp_prev;
				hb_interp_avg 			<= hb_interp_avg_next;
				hb_interp_avg_pending 	<= 1'b1;
				hb_interp_wait_next 	<= 1'b0;
			end
			else begin
				hb_interp_have_prev 	<= 1'b1;
				hb_interp_wait_next 	<= 1'b1;
			end
			hb_interp_prev <= hb_data_in;
		end
		else if(hb_interp_have_prev) begin
			if(hb_interp_wait_next) begin
				hb_interp_wait_next <= 1'b0;
			end
			else begin
				out_vld 				<= 1'b1;
				out_data 				<= hb_interp_prev;
				hb_interp_have_prev 	<= 1'b0;
			end
		end
	end
end
/*
etm_hb etm_hb_u
(
	.asy_rst     		(!rst_n     	),
    .clk_491     		(clk_491     	),
    .clk_122     		(radio_clk     	),
    .clk_245     		(clk         	),
    .i_data_data 		(hb_data_in 	),
    .i_data_dvld 		(hb_data_vld 	),

    .o_dout      		(out_data      	),
    .o_dvld      		(out_vld   		),
    
    .i_tm_coe           (i_tm_coe       ),
    .o_loop_dout        (o_loop_dout    ),
    .o_loop_dvld        (o_loop_dvld    ),    
    
    .o_debug            (o_debug        )
);
*/

reg [7:0] hd_10ms_shift;
always @(posedge clk) begin
    hd_10ms_shift[7:0] <= {hd_10ms_shift[6:0],cross_pulse_10ms};
end

//***********************
always @(posedge clk) begin
	if(!rst_n) begin
		tm_enable_r <= 1'b0;
		tm_once_mode_r <= 1'b0;
		tm_trans_num_r <= 64'b0;
		tm_gap_cycle_r <= 32'b0;
	end
	else begin
		tm_enable_r <= hd_10ms_shift[4:3] ==2'b01 ? tm_enable : tm_enable_r;   //edit for ul loop;
		tm_once_mode_r <= hd_10ms_shift[4:3] ==2'b01 ? tm_once_mode_sync : tm_once_mode_r;
		tm_trans_num_r <= tm_trans_num;
		tm_gap_cycle_r <= tm_gap_cycle_sync;
	end
end


/*************************************************************/
///*
reg  			cross_wen		;
reg  [31:0]		cross_wdata		;
wire	  		corss_full		;

wire	  		cross_ren		;
wire	  		corss_empty		;
wire  [31:0]	cross_rdata		;


always @(posedge radio_clk) begin
	cross_wen <= hb_data_vld ;
	cross_wdata <= hb_data_in ;
end

	
assign cross_ren = !corss_empty;
always @(posedge clk_491) begin
	ps_rf_en 	<= cross_ren;
	ps_rf_data 	<= cross_rdata;
end

dis_w64x32b_r64_f ps2pl_ddr_buff
(
    .rst           ( !rst_n             	),
    .wr_clk        ( radio_clk             	),
    .rd_clk        ( clk_491             	),
    .din           ( cross_wdata   			),
    .wr_en         ( cross_wen        		),
    .rd_en         ( cross_ren        		),
    .dout          ( cross_rdata		 	),  //read_latency=0
    .full          ( corss_full          	),
//    .prog_full     ( corss_pfull         	),
    .empty         ( corss_empty         	)
);
//*/

ila1x32 ila_tmtop_clk
(
    .clk(clk),
    .probe0({pp_fir_cnt,
             pp_fir_comp,
             cross_pp_vld,
              cross_pp_vld_r,
              rd_comp_set}) 
);

ila1x32 ila_tmtop_radio_clk
(
    .clk(radio_clk),
    .probe0({radio_trans_flag,
             tm_pp_vld}) 
);
endmodule

