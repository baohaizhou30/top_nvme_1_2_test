//////////////////////////////////////////////////////////////////////////////////
// Company:     HLT
//
// Module Name: orx_decim_1_2
// Description: ORX 2:1 decimator in refx4_clk domain.
//              s_axis_tvalid is counted as the sample strobe. One sample is
//              forwarded for every two valid input samples. By default the
//              first valid sample after reset is forwarded.
//////////////////////////////////////////////////////////////////////////////////

module orx_decim_1_2 #(
    parameter OUTPUT_PHASE = 1'b0
) (
    input  wire        clk,
    input  wire        rstn,
    input  wire [63:0] s_axis_tdata,
    input  wire        s_axis_tvalid,
    output reg  [63:0] m_axis_tdata,
    output reg         m_axis_tvalid
);

reg sample_phase;

always @(posedge clk) begin
    if (!rstn) begin
        sample_phase  <= 1'b0;
        m_axis_tdata  <= 64'd0;
        m_axis_tvalid <= 1'b0;
    end else begin
        m_axis_tvalid <= 1'b0;

        if (s_axis_tvalid) begin
            if (sample_phase == OUTPUT_PHASE) begin
                m_axis_tdata  <= s_axis_tdata;
                m_axis_tvalid <= 1'b1;
            end

            sample_phase <= ~sample_phase;
        end
    end
end

endmodule
