// +FHDR----------------------------------------------------------------------------
// Copyright (c) 2014, Reserved
// ---------------------------------------------------------------------------------
// FILE NAME : byt_cdc_dff.v
// TYPE : verilog module
// AUTHOR : Jony (Fengbo Liang)
// AUTHOR'S EMAIL : fbliang@yeah.net
// ---------------------------------------------------------------------------------
// Release history
// VERSION   Date        DESCRIPTION    
// 1.0a      2014/06/29  Original version
// 22.00     2022/11/24  Update "sync_ff" synthesis attribute
// ---------------------------------------------------------------------------------
// KEYWORDS : CDC, Level
// ---------------------------------------------------------------------------------
// PURPOSE  : Clock Domain Cross of level signal
// -FHDR----------------------------------------------------------------------------

(* dont_touch="true" *)
module byt_cdc_dff #(
  parameter  DST_SYNC_FF = 4) // 2~6
  (
  // clock and reset
  input         clk,
  input         srst,
  // control signals
  input         sin,
  output        sout,
  output  reg   sout_q);

  // -------------------------------------------------------------------------------
  // internal signals
  // -------------------------------------------------------------------------------
  (* ASYNC_REG="true", SHIFT_EXTRACT = "NO", dont_touch="true" *) reg  [DST_SYNC_FF-1:0]  sync_ff;

  // -------------------------------------------------------------------------------
  // Sample "sin" (cross domain)
  // -------------------------------------------------------------------------------
  always@(posedge clk) begin
    if(srst)
      sync_ff <= {DST_SYNC_FF{1'b0}};
    else
      sync_ff <= {sync_ff[DST_SYNC_FF-2:0], sin};
  end

  assign  sout = sync_ff[DST_SYNC_FF-1];

  always@(posedge clk) begin
    if(srst)
      sout_q <= 1'b0;
    else
      sout_q <= sout;
  end

endmodule
