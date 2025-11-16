`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.10.2024 15:21:18
// Design Name: 
// Module Name: counter1HZ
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


module counter1HZ(
    input logic clk,
    input logic rst,
    input logic upDown,
    output logic [3:0] binOut
    );
    
    logic [26:0] counter;
    logic [3:0] binCount;
    localparam LIMT = 100_000_000;
    always_ff @( posedge clk) begin
        if(rst) begin
            counter <= 27'd0 ;
            binCount <= 4'd0 ;
        end else begin
            counter <= counter + 1 ;
            if (counter == LIMT - 1) begin
                counter <= 27'd0 ;
                if(upDown) begin
                    binCount <= binCount + 1;
                end else begin
                    binCount <= binCount - 1;
                end
            end
        end
              
       end
    always_comb begin
        case(binCount)
            4'd1 : binOut <= 4'b0001;
            4'd2 : binOut <= 4'b0011;
            4'd3 : binOut <= 4'b0010;
            4'd4 : binOut <= 4'b0110;
            4'd5 : binOut <= 4'b0111;
            4'd6 : binOut <= 4'b0101;
            4'd7 : binOut <= 4'b0100;
            4'd8 : binOut <= 4'b1100;
            4'd9 : binOut <= 4'b1101;
            4'd10 : binOut <= 4'b1111;
            4'd11 : binOut <= 4'b1110;
            4'd12 : binOut <= 4'b1010;
            4'd13 : binOut <= 4'b1011;
            4'd14 : binOut <= 4'b1001;
            4'd15 : binOut <= 4'b1000;
            default: binOut <=4'b0000;
       endcase
    end
    
endmodule
