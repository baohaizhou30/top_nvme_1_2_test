//////////////////////////////////////////////////////////////////////////////////
// Company:     Analog Devices, Inc.
// Author:      Automatically Generated
// Description: This module converts lane data to interleaved sample data
// Configuration:
//   version: 1
//   input_octets_per_lane: 4
//   output_sample_octets: 0
//   output_data_octets: 24
//   sample_pad_lsbs: 0
// Supported modes:
//   L   M   F   S  N'  CF
//   2   8   6   1  12   0
//////////////////////////////////////////////////////////////////////////////////

`default_nettype none

module sample_assembly (
   input  wire                clk,
   input  wire                resetn,
   input  wire  [  63:0]      lane_data,
   input  wire                in_valid,
   output logic [ 191:0]      out_data,
   output logic               out_valid
);

logic frame_data_valid;
logic il_valid;
logic pad_valid;
logic pad_valid_d;
logic [2:0][1:0][31:0] lane_data_d;

logic [1:0] frame_max_cnt;
logic [1:0] frame_cnt;

//------------------------------------------------------------------------------
// For each mode, calculate number of cycles of data to concatenate to
// be able to assemble the JESD204 frames.
//------------------------------------------------------------------------------
always_comb begin
   //case({jesd204_l, jesd204_np, jesd204_m, jesd204_f})
   //   {1'd1,4'd11,3'd7,3'd5}: frame_max_cnt = 2;
   //   default: frame_max_cnt = 0;
   //endcase
   frame_max_cnt = 2;
end

// Keep track of cycle count.
always_ff @(posedge clk) begin
   if(!resetn) begin
      frame_cnt <= '0;
   end else begin
      if(in_valid) begin
         if(frame_cnt == frame_max_cnt) begin
            frame_cnt <= '0;
         end else begin
            frame_cnt <= frame_cnt + 1'b1;
         end
   end
      end
end

// Generate frame valid signal based on JESD204 configuration.
assign frame_data_valid = in_valid && (frame_cnt == frame_max_cnt);

// Register and pipeline input data and frame markers.
always_ff @(posedge clk) begin
   if(in_valid) begin
      lane_data_d[2:1] <= lane_data_d[1:0];
   end
end

genvar ii;
for(ii = 0; ii < 2; ii=ii+1) begin : lane_data_2d_gen
   assign lane_data_d[0][ii] = lane_data[ii*32+:32];
end

//------------------------------------------------------------------------------
// Construct frames from lane data, for all supported combinations of L and F.
//------------------------------------------------------------------------------

logic [191:0]  frame_data_l_2_f_6_cycles_3;
assign frame_data_l_2_f_6_cycles_3 = {
   lane_data_d[ 0][ 1][ 24 +: 8] ,
   lane_data_d[ 0][ 1][ 16 +: 8] ,
   lane_data_d[ 0][ 1][  8 +: 8] ,
   lane_data_d[ 0][ 1][  0 +: 8] ,
   lane_data_d[ 1][ 1][ 24 +: 8] ,
   lane_data_d[ 1][ 1][ 16 +: 8] ,
   lane_data_d[ 0][ 0][ 24 +: 8] ,
   lane_data_d[ 0][ 0][ 16 +: 8] ,
   lane_data_d[ 0][ 0][  8 +: 8] ,
   lane_data_d[ 0][ 0][  0 +: 8] ,
   lane_data_d[ 1][ 0][ 24 +: 8] ,
   lane_data_d[ 1][ 0][ 16 +: 8] ,
   lane_data_d[ 1][ 1][  8 +: 8] ,
   lane_data_d[ 1][ 1][  0 +: 8] ,
   lane_data_d[ 2][ 1][ 24 +: 8] ,
   lane_data_d[ 2][ 1][ 16 +: 8] ,
   lane_data_d[ 2][ 1][  8 +: 8] ,
   lane_data_d[ 2][ 1][  0 +: 8] ,
   lane_data_d[ 1][ 0][  8 +: 8] ,
   lane_data_d[ 1][ 0][  0 +: 8] ,
   lane_data_d[ 2][ 0][ 24 +: 8] ,
   lane_data_d[ 2][ 0][ 16 +: 8] ,
   lane_data_d[ 2][ 0][  8 +: 8] ,
   lane_data_d[ 2][ 0][  0 +: 8]
   };

//------------------------------------------------------------------------------
// Remove control and tail bits for CF != 0 cases.
//------------------------------------------------------------------------------

logic [191:0] depadded_data_l_2_f_6_cycles_3_cf_0;
assign depadded_data_l_2_f_6_cycles_3_cf_0 = frame_data_l_2_f_6_cycles_3;

//------------------------------------------------------------------------------
// Interleave samples from each virtual converter, for all supported
// combinations of L, M, N', and S
//------------------------------------------------------------------------------

logic [191:0] il_data_l_2_np12_m8_s1_cf_0;
assign il_data_l_2_np12_m8_s1_cf_0 = {
   depadded_data_l_2_f_6_cycles_3_cf_0[184 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[176 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[188 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[180 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[172 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[168 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[160 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[152 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[164 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[156 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[148 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[144 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[136 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[128 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[140 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[132 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[124 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[120 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[112 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[104 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[116 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[108 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[100 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 96 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 88 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 80 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 92 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 84 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 76 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 72 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 64 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 56 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 68 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 60 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 52 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 48 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 40 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 32 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 44 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 36 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 28 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 24 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 16 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[  8 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 20 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[ 12 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[  4 +: 4] ,
   depadded_data_l_2_f_6_cycles_3_cf_0[  0 +: 4]
   };


always_ff @(posedge clk) begin
   if(!resetn) begin
      il_valid <= 1'b0;
   end else begin
      il_valid <= frame_data_valid;
   end
end

//------------------------------------------------------------------------------
// For each depadded data width, choose selected L, N', M, and S.
//------------------------------------------------------------------------------

logic [191:0] il_data_192;

always_ff @(posedge clk) begin 
   il_data_192 <= il_data_l_2_np12_m8_s1_cf_0;
end

always_ff @(posedge clk) begin
   if(!resetn) begin
      pad_valid <= 1'b0;
      pad_valid_d <= 1'b0;
   end else begin
      pad_valid <= il_valid;
      pad_valid_d <= pad_valid;
   end
end

//------------------------------------------------------------------------------
// For all supported combinations of depadded width and N',
// pad samples if necessary and change byte endianness of samples.
//------------------------------------------------------------------------------

logic [191:0] il_data_endian_192_np_12;
logic [191:0] padded_data_192_np_12;

assign il_data_endian_192_np_12 = {
   il_data_192[180 +: 8] ,
   il_data_192[188 +: 4] ,
   il_data_192[168 +: 8] ,
   il_data_192[176 +: 4] ,
   il_data_192[156 +: 8] ,
   il_data_192[164 +: 4] ,
   il_data_192[144 +: 8] ,
   il_data_192[152 +: 4] ,
   il_data_192[132 +: 8] ,
   il_data_192[140 +: 4] ,
   il_data_192[120 +: 8] ,
   il_data_192[128 +: 4] ,
   il_data_192[108 +: 8] ,
   il_data_192[116 +: 4] ,
   il_data_192[ 96 +: 8] ,
   il_data_192[104 +: 4] ,
   il_data_192[ 84 +: 8] ,
   il_data_192[ 92 +: 4] ,
   il_data_192[ 72 +: 8] ,
   il_data_192[ 80 +: 4] ,
   il_data_192[ 60 +: 8] ,
   il_data_192[ 68 +: 4] ,
   il_data_192[ 48 +: 8] ,
   il_data_192[ 56 +: 4] ,
   il_data_192[ 36 +: 8] ,
   il_data_192[ 44 +: 4] ,
   il_data_192[ 24 +: 8] ,
   il_data_192[ 32 +: 4] ,
   il_data_192[ 12 +: 8] ,
   il_data_192[ 20 +: 4] ,
   il_data_192[  0 +: 8] ,
   il_data_192[  8 +: 4] 
   };

assign padded_data_192_np_12 = il_data_endian_192_np_12;

//------------------------------------------------------------------------------
// For each padded data bus width, choose selected L, N', M, S.
//------------------------------------------------------------------------------

logic [191:0] padded_data_width_192;
logic [191:0] padded_data_width_d_192;

always_ff @(posedge clk) begin 
   padded_data_width_192 <= padded_data_192_np_12;
end

always_ff @(posedge clk) begin 
   padded_data_width_d_192 <= padded_data_width_192;
end


//------------------------------------------------------------------------------
// For each padded data width, pipeline to output data bus width.
//------------------------------------------------------------------------------

logic [ 0:0] out_cnt;
logic [ 0:0] out_max_cnt;

assign out_max_cnt = 0;

always_ff @(posedge clk) begin
    if(!resetn) begin
        out_cnt <= '0;
    end else begin
        if(pad_valid_d) begin
           if(out_cnt == out_max_cnt) begin
               out_cnt <= '0;
           end else begin
               out_cnt <= out_cnt + 1'b1;
           end
        end
    end
end

logic         out_valid_192;
logic [191:0] out_data_extended_192;

always_ff @(posedge clk) begin
   if(!resetn) begin
      out_valid_192 <= 1'b0;
      out_data_extended_192 <= 'X;
   end else begin
      if(pad_valid_d) begin
         out_data_extended_192 <= padded_data_width_d_192;
         out_valid_192 <= 1'b1;
      end else begin
         out_valid_192 <= 1'b0;
      end
   end
end


//------------------------------------------------------------------------------
// Choose selected padded data width and register outputs.
//------------------------------------------------------------------------------

always_ff @(posedge clk) begin
   if(!resetn) begin
      out_valid <= 1'b0;
      out_data <= 'X;
   end else begin
      out_data <= out_data_extended_192;
      out_valid <= out_valid_192;
   end
end

endmodule

`default_nettype wire


