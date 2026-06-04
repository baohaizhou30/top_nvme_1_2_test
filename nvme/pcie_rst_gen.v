module pcie_rst_gen #(
  parameter  RESET_CYCLE = 10,
  parameter  CYCLE_CYCLE = 20)
  (
  input        clk,
  input        srst,
  input        release_okay,
  output       rst_n);

  // Input clock 100MHz: 10ns
  // Reset 10ms: 50,000
  localparam  RST_CYCLE = (RESET_CYCLE*1000*1000)/CYCLE_CYCLE;

  // Uer a 16-bits Counter to generate safe reset source
  reg  [31:0]  cnt;
  reg          rst_n_reg;

  // some system may need PCIe clock configuration durign POWER ON
  // start release when configuration is finished
  always@(posedge clk) begin
    if(srst)
      cnt <= 32'h0;
    else if(!release_okay)
      cnt <= 32'h0;
    else if(cnt < RST_CYCLE)
      cnt <= cnt + 1'b1;
  end

  // Asynchronous reset for PCIe system
  always@(posedge clk) begin
    if(srst)
      rst_n_reg <= 1'b0;
    else if(!release_okay)
      rst_n_reg <= 1'b0;
    else if(cnt == RST_CYCLE)
      rst_n_reg <= 1'b1;
    else
      rst_n_reg <= 1'b0;
  end

  assign  rst_n = rst_n_reg;

endmodule
