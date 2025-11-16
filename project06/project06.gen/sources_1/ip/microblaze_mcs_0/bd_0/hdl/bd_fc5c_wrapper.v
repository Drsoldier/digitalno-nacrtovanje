//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Command: generate_target bd_fc5c_wrapper.bd
//Design : bd_fc5c_wrapper
//Purpose: IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module bd_fc5c_wrapper
   (Clk,
    GPIO1_tri_i,
    GPIO1_tri_o,
    Reset);
  input Clk;
  input [31:0]GPIO1_tri_i;
  output [31:0]GPIO1_tri_o;
  input Reset;

  wire Clk;
  wire [31:0]GPIO1_tri_i;
  wire [31:0]GPIO1_tri_o;
  wire Reset;

  bd_fc5c bd_fc5c_i
       (.Clk(Clk),
        .GPIO1_tri_i(GPIO1_tri_i),
        .GPIO1_tri_o(GPIO1_tri_o),
        .Reset(Reset));
endmodule
