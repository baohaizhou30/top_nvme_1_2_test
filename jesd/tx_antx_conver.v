//////////////////////////////////////////////////////////////////////////////////
// Company:     HLT
// Author:      zkj
// Configuration:
//   version: 1
//   input_octets_per_lane: 4
//   output_sample_octets: 0
//   output_data_octets: 
//   sample_pad_lsbs: 0
// Supported modes:
//   L   M   F   S  N'  CF
//   4   8   3   1  12   0
//////////////////////////////////////////////////////////////////////////////////


module tx_antx_conver (
   input                clk			,
   input                resetn		,
   input   [95:0]      	antx_data	,
   input                in_valid	,
   output  [383:0]     	out_data	,
   output              	out_valid
);

reg [23:0] 	ant_data_in [3:0]	;
reg [3:0] 	ant_in_vld			;


wire [95:0] ant_data_out [3:0]	;
wire [3:0] 	ant_out_vld			;


generate
genvar	i;
	for(i=0;i<4;i=i+1) begin :ant_ctrl
		always @(posedge clk) begin
			ant_in_vld[i] <= in_valid;
			ant_data_in[i] <= antx_data[i*24+:24];
		end

		tx_conver_ctrl tx_conver_ctrl_u
		(
			.clk			 (clk				),
			.resetn		     (resetn			),
			.antx_data	     (ant_data_in[i]	),
			.in_valid	     (ant_in_vld[i]		),
			.out_data	     (ant_data_out[i]	),
			.out_valid       (ant_out_vld[i]	)
		);
	end
endgenerate

assign out_data = {ant_data_out[3],ant_data_out[2],ant_data_out[1],ant_data_out[0]};
assign out_valid = ant_out_vld[0];


//ila_trx ila_tx_conver
//(
//    .clk    	(clk		),
//    .probe0    ({ant_data_in[0][23:0],ant_data_out[0][95:0]}),
//    .probe1    ({ant_in_vld[0],ant_out_vld[0]})
//);
endmodule

