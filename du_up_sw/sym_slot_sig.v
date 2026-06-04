
//////////////////////////////////////////////////////////////////////////////////
// Company:     HLT
//
// Tools version	:	Vivado 2019.2
// 2021/2/21	zkj		v1.0	Initilized
//////////////////////////////////////////////////////////////////////////////////

/*
500/14=35.7 ,1us=35.7(IQ-point)

10ms_pulse:AJ17
diff_clock:AG16(p)-AH16(n),245.76M
*/

module sym_slot_sig (

	input               clk				,
	input               rst_n			,

	input               sycle_10ms		,

//cfg
	input [1:0]         mode_type_r		,
	input [19:0]        slot_mask_r		,
	input [31:0]        symbol_mask_r	,
	input [7:0]         fb_mode_r		,
	input [11:0]        orx_cal_sel_r	,
	input [7:0]        	rx_tx_enable_r	,
	input [15:0]        sw_point_r		, //only D->U
	input [15:0]        sw_point_up		, //only U->D

	output				rx_0_en			,
	output				rx_1_en			,
	output				rx_2_en			,
	output				rx_3_en			,

	output				tx_0_en			,
	output				tx_1_en			,
	output				tx_2_en			,
	output				tx_3_en			,

	output				orx_0_ctrl		,
	output				orx_1_ctrl		,
	output				orx_2_ctrl		,
	output				orx_3_ctrl		,

	//gpio
	output				orx_1_enable	,
	output				orx_3_enable	,
	output				orx_1_select	,
	output				orx_3_select	,

//feedback
	output              fb_ctr_0		,
	output              fb_ctr_1		,
	output              fb_ctr_2		,

//power amplifier interface
	output              txvon_0			,
	output              rxvon_0			,
	output              txvon_1			,
	output              rxvon_1			,
	output              txvon_2			,
	output              rxvon_2			,
	output              txvon_3			,
	output              rxvon_3			,

	output              ms10_flag		,
	output reg 			slot_pulse		,
	output reg 			symbol_pulse	,
	output reg 			ms10_pulse		,
    input  wire [31:0]  rfsw_debug		,

//10ms sts
	output reg [31:0]	tx_rf_num		,
	output reg [31:0]	rx_rf_num		,
	input [31:0]		sts_ms10_cfg		,
	input 		        sts_clr		,
	output	reg [31:0] 	cpld_cnt_max		,
	output	reg [31:0] 	cpld_cnt_min		,
	output	reg [15:0] 	cpld_err_cnt		

);


localparam			SYM_OTHER_POINT	=	4384;
localparam			SYM_FIR_POINT	=	4448;
localparam			SYMBOL_NUM		=	13	;


reg [19:0] 			pre_slot_mask	;
reg [19:0]        	slot_mask		;
reg [13:0]       	symbol_mask		;

reg               	slot_sig		;
reg              	sym_sig			;
wire               	symbol_bit		;
wire 				pre_slot_bit	;
wire               	slot_bit		;

reg 				sycle_10ms_r	;
reg 				sycle_10ms_2r	;
reg 				sycle_10ms_3r	;
wire 				pos_pulse_ms10	;
reg 				fir_aglin_ms10	;

reg 				dn_up_vld		;
reg 				dn_up_vld_r		;
reg 				dn_up_vld_2r	;
wire 				dn_up_flag		;

reg 				up_dn_pos		;
reg 				up_dn_flag		;
reg					S_sel_flag	= 0	;

wire [9:0] 			last_state		;
reg [13:0] 			sym_cnt			;
reg [13:0] 			sym_pre_cnt		;
reg [3:0]    		sym_idx			;

reg [15:0]          sw_point_up_r   ;
reg [15:0]          sw_point_2r   ;
/*
wire [19:0]        	slot_mask_r		;
wire [13:0]       	symbol_mask_r	;
wire [7:0]        	fb_mode_r		;
wire [7:0]        	rx_tx_enable_r	;

wire [1:0]      	mode_type_r	    ;
wire [15:0]        	sw_point_r		;
assign sw_point_r = 16'd614; //
always @(posedge clk) begin
	if(!rst_n)
		rx_tx_enable <= 8'b0;
	else
		rx_tx_enable <= rx_tx_enable_r;
end
*/
/******************10ms pulse********************/

always @(posedge clk) begin
	if(!rst_n) begin
		sycle_10ms_r <= 1'b0;
		sycle_10ms_2r <= 1'b0;
		sycle_10ms_3r <= 1'b0;
	end
	else begin
		sycle_10ms_r <= sycle_10ms;
		sycle_10ms_2r <= sycle_10ms_r;
		sycle_10ms_3r <= sycle_10ms_2r;
	end
end
assign pos_pulse_ms10 = !sycle_10ms_3r & sycle_10ms_2r;
assign ms10_flag = pos_pulse_ms10;

always @(posedge clk) begin
	if(!rst_n)
		fir_aglin_ms10 <= 1'b0;
	else if(pos_pulse_ms10)
		fir_aglin_ms10 <= 1'b1;
end

always @(posedge clk) begin
	if(!rst_n) begin
		slot_mask <= 'b0;
		pre_slot_mask <= 'b0;
	end
	else if(pos_pulse_ms10) begin
		slot_mask <= slot_mask_r;
		pre_slot_mask <= {slot_mask_r[18:0],1'b0};
	end
	else if(slot_sig) begin
		slot_mask <= slot_mask << 1;
		pre_slot_mask <= pre_slot_mask << 1;
	end
end
assign slot_bit = slot_mask[19];
assign pre_slot_bit = pre_slot_mask[19];

always @(posedge clk) begin
	if(!rst_n)
		symbol_mask <= 'b0;
	else if(pos_pulse_ms10 || (sym_sig && (sym_idx == SYMBOL_NUM) && !S_sel_flag))
		symbol_mask <= symbol_mask_r[13:0];
	else if(sym_sig && (sym_idx == SYMBOL_NUM))
		symbol_mask <= symbol_mask_r[29:16];
	else if(sym_sig)
		symbol_mask <= symbol_mask << 1;
end
assign symbol_bit = symbol_mask[13];


always @(posedge clk) begin
	if(pos_pulse_ms10)
		S_sel_flag <= 1'b0;
	else if(up_dn_flag)
		S_sel_flag <= 1'b1;
end

//switch control
//D->U
always @(posedge clk) begin
	if(!rst_n)
		dn_up_vld <= 1'b0;
	else begin
		dn_up_vld 		<= slot_bit & symbol_bit;
		dn_up_vld_r 	<= dn_up_vld;
		dn_up_vld_2r 	<= dn_up_vld_r;
	end
end
assign dn_up_flag = !dn_up_vld_2r & dn_up_vld_r;


//U->D
always @(posedge clk) begin
	if(slot_bit && !pre_slot_bit) //pre_slot_bit ahead of slot_bit a alot
		up_dn_flag <= up_dn_pos; //the last symbol of the current slot
	else
		up_dn_flag <= 1'b0;
end

/********************* Generate frame structure *****************/
//generate slot flag
always @(posedge clk) begin
	if(!rst_n)
		sym_cnt <= 'd1;
	else if(|sym_idx && (sym_cnt == SYM_OTHER_POINT) || (sym_cnt == SYM_FIR_POINT) || pos_pulse_ms10)
		sym_cnt <= 'd1;
//	else if(fir_aglin_ms10) //for the first 10 ms alignment after reset
	else
		sym_cnt <= sym_cnt + 1'b1;
end
always @(posedge clk) begin
	if(|sym_idx && (sym_cnt == SYM_OTHER_POINT - 1'b1) || (sym_cnt == SYM_FIR_POINT - 1'b1))
		sym_sig <= 1'b1;
	else
		sym_sig <= 1'b0;
end
always @(posedge clk) begin
	if(!rst_n)
		sym_idx <= 'd0;
	else if(sym_sig && (sym_idx == SYMBOL_NUM) || pos_pulse_ms10)
		sym_idx <= 'd0;
	else if(sym_sig)
		sym_idx <= sym_idx + 1'b1;
end

always @(posedge clk) begin
	if(sym_sig && (sym_idx == SYMBOL_NUM - 1'b1)) //U->D at the last symbol transition
		sym_pre_cnt <= sw_point_2r;
	else if(sym_pre_cnt == SYM_OTHER_POINT)
		sym_pre_cnt <= SYM_OTHER_POINT;
	else
		sym_pre_cnt <= sym_pre_cnt + 1'b1;
end
always @(posedge clk) begin
	if(sym_pre_cnt == SYM_OTHER_POINT - 1'b1)
		up_dn_pos <= 1'b1;
	else
		up_dn_pos <= 1'b0;
end

always @(posedge clk) begin
	if((sym_idx == SYMBOL_NUM) && (sym_cnt == SYM_OTHER_POINT - 1'b1))
		slot_sig <= 1'b1;
	else
	    slot_sig <= 1'b0;
end

always @(posedge clk) begin
    if(pos_pulse_ms10) begin
        sw_point_up_r <= sw_point_up;
        sw_point_2r <= sw_point_r;
    end
end
up_dn_sw up_dn_sw_u
(
	.clk			(clk			),
	.rst_n			(rst_n			),

	.mode_type		(mode_type_r    ),

	.sw_point		(sw_point_up_r	),
	.fb_mode		(fb_mode_r		),
	.orx_cal_sel	(orx_cal_sel_r	),
	.rx_tx_enable	(rx_tx_enable_r	),

	.dn_up_flag		(dn_up_flag		),
	.up_dn_flag		(up_dn_flag		),

	.rx_0_en		(rx_0_en		),
	.rx_1_en		(rx_1_en		),
	.rx_2_en		(rx_2_en		),
	.rx_3_en		(rx_3_en		),

	.tx_0_en		(tx_0_en		),
	.tx_1_en		(tx_1_en		),
	.tx_2_en		(tx_2_en		),
	.tx_3_en		(tx_3_en		),

	.orx_0_ctrl		(orx_0_ctrl		),
	.orx_1_ctrl		(orx_1_ctrl		),
	.orx_2_ctrl		(orx_2_ctrl		),
	.orx_3_ctrl		(orx_3_ctrl		),

	.orx_1_enable	(orx_1_enable	),
	.orx_3_enable	(orx_3_enable	),
	.orx_1_select	(orx_1_select	),
	.orx_3_select	(orx_3_select	),

	.fb_ctr_0		(fb_ctr_0		),
	.fb_ctr_1		(fb_ctr_1		),
	.fb_ctr_2		(fb_ctr_2		),

	.txvon_0		(txvon_0		),
	.rxvon_0		(rxvon_0		),
	.txvon_1		(txvon_1		),
	.rxvon_1		(rxvon_1		),
	.txvon_2		(txvon_2		),
	.rxvon_2		(rxvon_2		),
	.txvon_3		(txvon_3		),
	.rxvon_3		(rxvon_3		),

	.last_state		(last_state		)

);


/**************debug section **************/
reg [7:0] slot_sig_shift;
reg [7:0] symbol_sig_shift;
reg [7:0] ms10_sig_shift;

always @(posedge clk) begin
	if(slot_sig)
		slot_sig_shift <= 8'h1;
	else
		slot_sig_shift <= slot_sig_shift << 1;
end
always @(posedge clk) begin
	if(sym_sig)
		symbol_sig_shift <= 8'h1;
	else
		symbol_sig_shift <= symbol_sig_shift << 1;
end
always @(posedge clk) begin
	if(ms10_flag)
		ms10_sig_shift <= 8'h1;
	else
		ms10_sig_shift <= ms10_sig_shift << 1;
end
always @(posedge clk) begin
	slot_pulse <= |slot_sig_shift;
	symbol_pulse <= |symbol_sig_shift;
	ms10_pulse <= |ms10_sig_shift;
end

/*
vio_slot_cfg slot_cfg
(
	.clk	       (clk				),
	.probe_out0	   (slot_mask_r		),
	.probe_out1	   (symbol_mask_r	),
	.probe_out2	   (fb_mode_r		),
	.probe_out3	   (rx_tx_enable_r	),
	.probe_out4	   (mode_type_r	    )
);
*/

reg [31:0] cpld_cnt_ms10;
reg [4:0] slot_cnt;

`ifdef DEBUG_SW
ila_rf_sw ila_rf_sw
(
    .clk               ( clk )          ,
    .probe0            ( {
                         rfsw_debug     ,
                         pos_pulse_ms10 ,
                         fir_aglin_ms10 ,
                         slot_sig       ,
                         sym_sig        ,
                         dn_up_flag     ,
                         up_dn_flag     ,
                         sym_idx        ,
                         last_state
                         }
                         )              ,
        .probe1        ( {
                         sym_cnt        ,
                         sym_pre_cnt    ,
                         cpld_cnt_ms10  ,
                         slot_cnt
                         }
                         )
                         ) ;
`endif                         
//always @(posedge clk) begin
//    if(pos_pulse_ms10)
//        slot_cnt <= 'd0;
//    else if(slot_sig)
//        slot_cnt <= slot_cnt + 1'b1;
//end

/******************************reg sts************************************/
localparam			MS10_NUM	= 	32'd1228799		;

wire				sts_ms10_clr	;
wire [3:0]			tx_sel			;
wire [15:0]			sts_ms10_offset	;
reg [31:0]			tx_rf_cnt	;
reg [31:0]			rx_rf_cnt	;

wire				tx_rf			;
reg					tx_rf_r			;
wire				rx_rf			;
reg					rx_rf_r			;

assign sts_ms10_clr 	= sts_ms10_cfg[31]		;
assign sts_ms10_offset 	= sts_ms10_cfg[15:0]	;
assign tx_sel 			= sts_ms10_cfg[19:16]	;

assign tx_rf = tx_sel[1] ? txvon_1 :
			   tx_sel[2] ? txvon_2 :
			   tx_sel[3] ? txvon_3 : txvon_0;
assign rx_rf = tx_sel[1] ? rxvon_1 :
			   tx_sel[2] ? rxvon_2 :
			   tx_sel[3] ? rxvon_3 : rxvon_0;


always @(posedge clk) begin
    tx_rf_r <= tx_rf;
    rx_rf_r <= rx_rf;
end
always @(posedge clk) begin
    if(tx_rf)
        tx_rf_cnt <= tx_rf_cnt + 1'b1;
	else
		tx_rf_cnt <= 'd0;
end
always @(posedge clk) begin
    if(tx_rf_r && !tx_rf)
        tx_rf_num <= tx_rf_cnt;
end

always @(posedge clk) begin
    if(rx_rf)
        rx_rf_cnt <= rx_rf_cnt + 1'b1;
	else
		rx_rf_cnt <= 'd0;
end
always @(posedge clk) begin
    if(rx_rf_r && !rx_rf)
        rx_rf_num <= rx_rf_cnt;
end


always @(posedge clk) begin
    if(pos_pulse_ms10)
        cpld_cnt_ms10 <= 'd0;
    else
        cpld_cnt_ms10 <= cpld_cnt_ms10 + 1'b1;
end
always @(posedge clk) begin
    if(sts_clr)
		cpld_cnt_max <= 'd0;
	else if(pos_pulse_ms10 && (cpld_cnt_max < cpld_cnt_ms10))
		cpld_cnt_max <= cpld_cnt_ms10;
end
always @(posedge clk) begin
    if(sts_clr)
		cpld_cnt_min <= 32'hffffffff;
	else if(pos_pulse_ms10 && (cpld_cnt_min > cpld_cnt_ms10))
		cpld_cnt_min <= cpld_cnt_ms10;
end
always @(posedge clk) begin
    if(sts_ms10_clr)
		cpld_err_cnt <= 'd0;
	else if(pos_pulse_ms10 && ((cpld_cnt_ms10 <= (MS10_NUM - sts_ms10_offset)) || (cpld_cnt_ms10 >= (MS10_NUM + sts_ms10_offset))))
		cpld_err_cnt <= cpld_err_cnt + 1'b1;
end


endmodule

