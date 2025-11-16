module kernelBuffer (
    input logic clk,
    input logic reset,
    input logic enRead,
    output logic [100:0] outputMatrix
);
    logic a;
    logic b;
    logic c;
    logic d;
    logic [100:0] yipee; //pomnilnisko preslikano, 
    logic [5:0] counter;
    always_ff @(posedge clk) begin
        if (reset) begin
            counter <= 0;
            yipee <= 0;
        end else begin
            if(enRead) begin
                yipee <= outputMatrix;
            end
        end
        
    end
    
endmodule