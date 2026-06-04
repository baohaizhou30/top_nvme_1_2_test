`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/12/15 16:18:52
// Design Name: 
// Module Name: read_dna96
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


module read_dna96 (
    input  wire        clk,
    input  wire        rstn,
    output reg  [95:0] dna,
    output reg         dna_valid
);

    reg  rd;
    wire dout;
    wire read, shift;
    reg  [7:0] cnt;              // 0..195 需要 8 bit

    // UltraScale/UltraScale+：用 DNA_PORTE2
    DNA_PORTE2 #(
        .SIM_DNA_VALUE(96'h0)   // 仿真用
    ) u_dna (
        .CLK   (clk),
        .DIN   (dout),
        .READ  (read),
        .SHIFT (shift),
        .DOUT  (dout)
    );

    ila4x32 iladna(
    .clk(clk),
    .probe0(dna[31:0]),
    .probe1(dna[63:31]),
    .probe2(dna[95:64]),
    .probe3({read,cnt,dna_valid,shift})
    );

    assign read = cnt == 8'd63;
    assign shift = (cnt >= 8'd100) && (cnt <=195);
    
    always @(posedge clk) begin
        if (!rstn) begin
            rd        <= 1'b1;   // 上电给一个 READ 脉冲（保持 1 个周期即可）
            cnt       <= 7'd0;
            dna       <= 96'd0;
            dna_valid <= 1'b0;
        end else begin
            // READ 只打一拍
            rd <= 1'b0;

            if (!dna_valid) begin
                cnt <= cnt + 1'b1;
                
                dna <= {dout,dna[95:1]};
                

                if (cnt == 8'd195) begin
                    dna_valid <= 1'b1;
                end
            end
        end
    end

endmodule

