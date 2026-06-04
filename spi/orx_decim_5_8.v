//////////////////////////////////////////////////////////////////////////////////
// Company:     HLT
//
// Module Name: orx_decim_5_8
// Description: Four 16-bit ORX I/Q lanes through a 5/8 polyphase FIR resampler.
//              The module runs only on refx4_clk. For every 8 valid input samples,
//              it produces 5 valid output samples.
//////////////////////////////////////////////////////////////////////////////////

module orx_decim_5_8 (
    input  wire        clk,
    input  wire        rstn,
    input  wire [63:0] s_axis_tdata,
    input  wire        s_axis_tvalid,
    output wire [63:0] m_axis_tdata,
    output wire        m_axis_tvalid
);

wire [15:0] lane0_data;
wire [15:0] lane1_data;
wire [15:0] lane2_data;
wire [15:0] lane3_data;
wire        lane0_valid;
wire        lane1_valid;
wire        lane2_valid;
wire        lane3_valid;

assign m_axis_tdata  = {lane3_data, lane2_data, lane1_data, lane0_data};
assign m_axis_tvalid = lane0_valid & lane1_valid & lane2_valid & lane3_valid;

orx_decim_5_8_lane u_lane0_iq0_i (
    .clk            (clk                ),
    .rstn           (rstn               ),
    .s_axis_tdata   (s_axis_tdata[15:0] ),
    .s_axis_tvalid  (s_axis_tvalid      ),
    .m_axis_tdata   (lane0_data         ),
    .m_axis_tvalid  (lane0_valid        )
);

orx_decim_5_8_lane u_lane1_iq0_q (
    .clk            (clk                ),
    .rstn           (rstn               ),
    .s_axis_tdata   (s_axis_tdata[31:16]),
    .s_axis_tvalid  (s_axis_tvalid      ),
    .m_axis_tdata   (lane1_data         ),
    .m_axis_tvalid  (lane1_valid        )
);

orx_decim_5_8_lane u_lane2_iq1_i (
    .clk            (clk                ),
    .rstn           (rstn               ),
    .s_axis_tdata   (s_axis_tdata[47:32]),
    .s_axis_tvalid  (s_axis_tvalid      ),
    .m_axis_tdata   (lane2_data         ),
    .m_axis_tvalid  (lane2_valid        )
);

orx_decim_5_8_lane u_lane3_iq1_q (
    .clk            (clk                ),
    .rstn           (rstn               ),
    .s_axis_tdata   (s_axis_tdata[63:48]),
    .s_axis_tvalid  (s_axis_tvalid      ),
    .m_axis_tdata   (lane3_data         ),
    .m_axis_tvalid  (lane3_valid        )
);

endmodule

module orx_decim_5_8_lane (
    input  wire        clk,
    input  wire        rstn,
    input  wire [15:0] s_axis_tdata,
    input  wire        s_axis_tvalid,
    output reg  [15:0] m_axis_tdata,
    output reg         m_axis_tvalid
);

localparam COEF_FRAC_WIDTH = 17;
localparam PHASE_TAPS      = 13;

reg  [2:0]  input_mod_cnt;
reg  [15:0] delay_line [0:PHASE_TAPS-2];
reg  [2:0]  phase_sel;
reg         output_en;
reg signed [15:0] sample_s0 [0:PHASE_TAPS-1];
reg signed [17:0] coef_s0   [0:PHASE_TAPS-1];
(* use_dsp = "yes" *) reg signed [33:0] prod_s1 [0:PHASE_TAPS-1];
reg signed [35:0] sum_s2  [0:6];
reg signed [37:0] sum_s3  [0:3];
reg signed [39:0] acc_s4;
reg signed [22:0] scaled_s5;
reg                valid_s0;
reg                valid_s1;
reg                valid_s2;
reg                valid_s3;
reg                valid_s4;
reg                valid_s5;
integer prod_idx;
integer sh_idx;

function signed [17:0] coef_at;
    input [2:0] phase;
    input [3:0] tap;
    begin
        case (phase)
            3'd0: begin
                case (tap)
                    4'd0: coef_at = -18'sd394;
                    4'd1: coef_at = -18'sd453;
                    4'd2: coef_at =  18'sd3241;
                    4'd3: coef_at = -18'sd2881;
                    4'd4: coef_at = -18'sd11385;
                    4'd5: coef_at =  18'sd36257;
                    4'd6: coef_at =  18'sd82117;
                    4'd7: coef_at =  18'sd36257;
                    4'd8: coef_at = -18'sd11385;
                    4'd9: coef_at = -18'sd2881;
                    4'd10: coef_at = 18'sd3241;
                    4'd11: coef_at = -18'sd453;
                    4'd12: coef_at = -18'sd394;
                    default: coef_at = 18'sd0;
                endcase
            end
            3'd1: begin
                case (tap)
                    4'd0: coef_at = -18'sd550;
                    4'd1: coef_at =  18'sd0;
                    4'd2: coef_at =  18'sd3588;
                    4'd3: coef_at = -18'sd6211;
                    4'd4: coef_at = -18'sd7205;
                    4'd5: coef_at =  18'sd50198;
                    4'd6: coef_at =  18'sd79821;
                    4'd7: coef_at =  18'sd22479;
                    4'd8: coef_at = -18'sd12770;
                    4'd9: coef_at =  18'sd0;
                    4'd10: coef_at = 18'sd2480;
                    4'd11: coef_at = -18'sd681;
                    default: coef_at = 18'sd0;
                endcase
            end
            3'd2: begin
                case (tap)
                    4'd0: coef_at = -18'sd673;
                    4'd1: coef_at =  18'sd689;
                    4'd2: coef_at =  18'sd3268;
                    4'd3: coef_at = -18'sd9446;
                    4'd4: coef_at =  18'sd0;
                    4'd5: coef_at =  18'sd62947;
                    4'd6: coef_at =  18'sd73188;
                    4'd7: coef_at =  18'sd10081;
                    4'd8: coef_at = -18'sd11887;
                    4'd9: coef_at =  18'sd2092;
                    4'd10: coef_at = 18'sd1561;
                    4'd11: coef_at = -18'sd734;
                    default: coef_at = 18'sd0;
                endcase
            end
            3'd3: begin
                case (tap)
                    4'd0: coef_at = -18'sd734;
                    4'd1: coef_at =  18'sd1561;
                    4'd2: coef_at =  18'sd2092;
                    4'd3: coef_at = -18'sd11887;
                    4'd4: coef_at =  18'sd10081;
                    4'd5: coef_at =  18'sd73188;
                    4'd6: coef_at =  18'sd62947;
                    4'd7: coef_at =  18'sd0;
                    4'd8: coef_at = -18'sd9446;
                    4'd9: coef_at =  18'sd3268;
                    4'd10: coef_at = 18'sd689;
                    4'd11: coef_at = -18'sd673;
                    default: coef_at = 18'sd0;
                endcase
            end
            3'd4: begin
                case (tap)
                    4'd0: coef_at = -18'sd681;
                    4'd1: coef_at =  18'sd2480;
                    4'd2: coef_at =  18'sd0;
                    4'd3: coef_at = -18'sd12770;
                    4'd4: coef_at =  18'sd22479;
                    4'd5: coef_at =  18'sd79821;
                    4'd6: coef_at =  18'sd50198;
                    4'd7: coef_at = -18'sd7205;
                    4'd8: coef_at = -18'sd6211;
                    4'd9: coef_at =  18'sd3588;
                    4'd10: coef_at = 18'sd0;
                    4'd11: coef_at = -18'sd550;
                    default: coef_at = 18'sd0;
                endcase
            end
            default: coef_at = 18'sd0;
        endcase
    end
endfunction

function signed [15:0] sample_at;
    input [3:0] tap;
    begin
        case (tap)
            4'd0: sample_at = $signed(s_axis_tdata);
            4'd1: sample_at = $signed(delay_line[0]);
            4'd2: sample_at = $signed(delay_line[1]);
            4'd3: sample_at = $signed(delay_line[2]);
            4'd4: sample_at = $signed(delay_line[3]);
            4'd5: sample_at = $signed(delay_line[4]);
            4'd6: sample_at = $signed(delay_line[5]);
            4'd7: sample_at = $signed(delay_line[6]);
            4'd8: sample_at = $signed(delay_line[7]);
            4'd9: sample_at = $signed(delay_line[8]);
            4'd10: sample_at = $signed(delay_line[9]);
            4'd11: sample_at = $signed(delay_line[10]);
            4'd12: sample_at = $signed(delay_line[11]);
            default: sample_at = 16'sd0;
        endcase
    end
endfunction

function signed [22:0] round_q17_to_s23;
    input signed [39:0] din;
    reg signed [22:0] truncated;
    begin
        truncated = din[39:COEF_FRAC_WIDTH];
        if (din[COEF_FRAC_WIDTH-1]) begin
            if (din[39])
                round_q17_to_s23 = truncated - 23'sd1;
            else
                round_q17_to_s23 = truncated + 23'sd1;
        end else begin
            round_q17_to_s23 = truncated;
        end
    end
endfunction

function [15:0] sat_s23_to_s16;
    input signed [22:0] din;
    begin
        if (din > 23'sd32767)
            sat_s23_to_s16 = 16'h7fff;
        else if (din < -23'sd32768)
            sat_s23_to_s16 = 16'h8000;
        else
            sat_s23_to_s16 = din[15:0];
    end
endfunction

function signed [35:0] sx34_to_36;
    input signed [33:0] din;
    begin
        sx34_to_36 = {{2{din[33]}}, din};
    end
endfunction

function signed [37:0] sx36_to_38;
    input signed [35:0] din;
    begin
        sx36_to_38 = {{2{din[35]}}, din};
    end
endfunction

function signed [39:0] sx38_to_40;
    input signed [37:0] din;
    begin
        sx38_to_40 = {{2{din[37]}}, din};
    end
endfunction

always @(*) begin
    case (input_mod_cnt)
        3'd0: begin
            output_en = 1'b1;
            phase_sel = 3'd0;
        end
        3'd1: begin
            output_en = 1'b1;
            phase_sel = 3'd3;
        end
        3'd3: begin
            output_en = 1'b1;
            phase_sel = 3'd1;
        end
        3'd4: begin
            output_en = 1'b1;
            phase_sel = 3'd4;
        end
        3'd6: begin
            output_en = 1'b1;
            phase_sel = 3'd2;
        end
        default: begin
            output_en = 1'b0;
            phase_sel = 3'd0;
        end
    endcase
end

always @(posedge clk) begin
    if (!rstn) begin
        input_mod_cnt <= 3'd0;
        m_axis_tdata  <= 16'd0;
        m_axis_tvalid <= 1'b0;
        valid_s0      <= 1'b0;
        valid_s1      <= 1'b0;
        valid_s2      <= 1'b0;
        valid_s3      <= 1'b0;
        valid_s4      <= 1'b0;
        valid_s5      <= 1'b0;
        acc_s4        <= 40'sd0;
        scaled_s5     <= 23'sd0;
        for (sh_idx = 0; sh_idx < PHASE_TAPS-1; sh_idx = sh_idx + 1)
            delay_line[sh_idx] <= 16'd0;
        for (prod_idx = 0; prod_idx < PHASE_TAPS; prod_idx = prod_idx + 1) begin
            sample_s0[prod_idx] <= 16'sd0;
            coef_s0[prod_idx] <= 18'sd0;
            prod_s1[prod_idx] <= 34'sd0;
        end
        for (prod_idx = 0; prod_idx < 7; prod_idx = prod_idx + 1)
            sum_s2[prod_idx] <= 36'sd0;
        for (prod_idx = 0; prod_idx < 4; prod_idx = prod_idx + 1)
            sum_s3[prod_idx] <= 38'sd0;
    end else begin
        m_axis_tvalid <= valid_s5;
        if (valid_s5)
            m_axis_tdata <= sat_s23_to_s16(scaled_s5);

        valid_s1 <= valid_s0;
        valid_s2 <= valid_s1;
        valid_s3 <= valid_s2;
        valid_s4 <= valid_s3;
        valid_s5 <= valid_s4;

        for (prod_idx = 0; prod_idx < PHASE_TAPS; prod_idx = prod_idx + 1)
            prod_s1[prod_idx] <= sample_s0[prod_idx] * coef_s0[prod_idx];

        sum_s2[0] <= sx34_to_36(prod_s1[0])  + sx34_to_36(prod_s1[1]);
        sum_s2[1] <= sx34_to_36(prod_s1[2])  + sx34_to_36(prod_s1[3]);
        sum_s2[2] <= sx34_to_36(prod_s1[4])  + sx34_to_36(prod_s1[5]);
        sum_s2[3] <= sx34_to_36(prod_s1[6])  + sx34_to_36(prod_s1[7]);
        sum_s2[4] <= sx34_to_36(prod_s1[8])  + sx34_to_36(prod_s1[9]);
        sum_s2[5] <= sx34_to_36(prod_s1[10]) + sx34_to_36(prod_s1[11]);
        sum_s2[6] <= sx34_to_36(prod_s1[12]);

        sum_s3[0] <= sx36_to_38(sum_s2[0]) + sx36_to_38(sum_s2[1]);
        sum_s3[1] <= sx36_to_38(sum_s2[2]) + sx36_to_38(sum_s2[3]);
        sum_s3[2] <= sx36_to_38(sum_s2[4]) + sx36_to_38(sum_s2[5]);
        sum_s3[3] <= sx36_to_38(sum_s2[6]);

        acc_s4 <= sx38_to_40(sum_s3[0]) + sx38_to_40(sum_s3[1]) + sx38_to_40(sum_s3[2]) + sx38_to_40(sum_s3[3]);
        if (valid_s4)
            scaled_s5 <= round_q17_to_s23(acc_s4);

        if (s_axis_tvalid) begin
            delay_line[0] <= s_axis_tdata;
            for (sh_idx = 1; sh_idx < PHASE_TAPS-1; sh_idx = sh_idx + 1)
                delay_line[sh_idx] <= delay_line[sh_idx-1];

            if (output_en) begin
                for (prod_idx = 0; prod_idx < PHASE_TAPS; prod_idx = prod_idx + 1) begin
                    sample_s0[prod_idx] <= sample_at(prod_idx[3:0]);
                    coef_s0[prod_idx] <= coef_at(phase_sel, prod_idx[3:0]);
                end
            end

            valid_s0 <= output_en;
            input_mod_cnt <= input_mod_cnt + 3'd1;
        end else begin
            valid_s0 <= 1'b0;
        end
    end
end

endmodule
