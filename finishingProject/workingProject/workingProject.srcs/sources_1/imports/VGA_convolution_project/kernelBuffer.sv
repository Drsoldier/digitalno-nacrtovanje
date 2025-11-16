module kernelBuffer (
    input logic clk,
    input logic reset,
    input logic [100:0] inputMatrix,
    input logic enRead,
    input logic enWr,
    output logic [100:0] outputMatrix
);

    logic [100:0] yipee;
    
    always_ff @(posedge clk) begin
        if (reset) begin
            yipee <= 0;
        end else begin
            if(enRead) begin
                outputMatrix <= yipee;
            end else if(enWr) begin
                yipee <= inputMatrix;
            end
        end
        
    end

endmodule