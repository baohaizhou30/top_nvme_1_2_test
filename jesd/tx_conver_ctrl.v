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


module tx_conver_ctrl (
   input                clk			,
   input                resetn		,
   input   [23:0]      	antx_data	, //[23:12]:Q,[11:0]:I
   input                in_valid	,
   output reg [95:0]    out_data	,
   output reg           out_valid
);

reg  [1:0] 		iq_data_cnt		;
reg  [23:0] 	iq_data_d  [2:0];
wire [95:0] 	cyc4_data		;
wire 			cyc4_data_vld	;
wire [11:0]		 s_i	[3:0]	;
wire [11:0]		 s_q	[3:0]	;

always @(posedge clk) begin
	if(!resetn)
		iq_data_cnt <= 'd0;
	else if(in_valid)
		iq_data_cnt <= iq_data_cnt + 1'b1;
end
assign cyc4_data_vld = in_valid & (&iq_data_cnt);

always @(posedge clk) begin
	if(in_valid) begin
		iq_data_d[0] <= antx_data;
		iq_data_d[1] <= iq_data_d[0];
		iq_data_d[2] <= iq_data_d[1];
	end
end

assign s_i[0] = antx_data[11:0];
assign s_i[1] = iq_data_d[0][11:0];
assign s_i[2] = iq_data_d[1][11:0];
assign s_i[3] = iq_data_d[2][11:0];

assign s_q[0] = antx_data[23:12];
assign s_q[1] = iq_data_d[0][23:12];
assign s_q[2] = iq_data_d[1][23:12];
assign s_q[3] = iq_data_d[2][23:12];


assign cyc4_data = {
					s_q[0][0 +: 8], //
					s_i[0][0 +: 4], //
					s_q[0][8 +: 4],
					s_i[0][4 +: 8], //

					s_q[1][0 +: 8], //
				    s_i[1][0 +: 4], //				
					s_q[1][8 +: 4],
					s_i[1][4 +: 8], //

					s_q[2][0 +: 8], //
					s_i[2][0 +: 4], //					
					s_q[2][8 +: 4],
					s_i[2][4 +: 8], //

					s_q[3][0 +: 8], //
					s_i[3][0 +: 4], //					
					s_q[3][8 +: 4],
					s_i[3][4 +: 8]  //
					};

always @(posedge clk) begin
	out_valid <= cyc4_data_vld;
	out_data <= cyc4_data;
end


endmodule
