`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.10.2024 15:40:24
// Design Name: 
// Module Name: helloLed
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


module helloLed(
    input logic [15:0] SW,
    output logic [15:0] LED
    );
    logic a, b, c;
    //assign LED = SW;
    assign LED = {SW[7:0],SW[15:8]};
    assign a = LED[15];
    assign b = LED[14];
    assign c = LED[13];
    assign abrakadabra = {a, b, c};


endmodule
