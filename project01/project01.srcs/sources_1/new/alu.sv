`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.10.2024 16:22:08
// Design Name: 
// Module Name: alu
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


module alu(
    input [5:0] a,
    input [5:0] b,
    input [2:0] alu_control,
    output [5:0] c
    );
    
    assign c = (alu_control == 3'b000) ? (a+b) :
     (alu_control == 3'b001) ? (a + (!b)) :
     (alu_control == 3'b010) ? (a&b) :
     (alu_control == 3'b011) ? (a | b) :
     (alu_control == 3'b100) ? (a ^ b) :
     (alu_control == 3'b101) ? (a == b) :
     (alu_control == 3'b110) ? (a) :
     (alu_control == 3'b111) ? (b) :
     6'b000000; // Default case ;
endmodule
