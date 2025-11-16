// Components for stopwatch
module timer_0001s // General Purpose counter        
    #(parameter PRESCALER_WIDTH = 14,
      parameter LIMIT = 10000)
    (
        input logic clock,
        input logic reset,
        input start,
        output logic time_tick
    );

    // implement the counter that counts from 0 t0 LIMIT-1
    // the counter width is PRESCALER_WIDTH
    // when the counter reaches LIMIT, time_tick should be high for one clock cycle
    logic [PRESCALER_WIDTH-1:0] counter;


    always_ff @ (posedge clock) begin : prescaleModule
        if (reset) begin
            counter <= 0;
        end else begin
        if (start) begin
            counter <= counter + 1;
                if (counter == LIMIT-1) begin
                    time_tick <= 1;
                    counter <= 0;
                end else begin
                    time_tick <= 0;
                end;
            end else begin 
                counter <= counter;
            end;
        end 
    end endmodule


// Components for stopwatch
module mod_counter 
#(
    parameter MOD_COUNTER = 10,
    parameter WIDTH = 4
)
(
    input logic clock,
    input logic reset,
    input logic increment,
    output logic [3:0] counter,
    output logic overflow
);


    // implement the counter that counts from 0 to MOD_COUNTER-1
    // the counter width is WIDTH
    // when increment is high, the counter should increment by 1
    // overflow_tick is equal to 1 when the counter reaches its final value and increment is high
    logic [WIDTH-1:0] counter2;

    assign overflow = (counter2 == MOD_COUNTER - 1) && increment ;
    always_ff @ (posedge clock) begin
            if (reset) begin
            counter2 <= 0;
        end else begin
            if (increment) begin
            counter2 <= counter2 + 1;
                if (counter2 >= MOD_COUNTER-1) begin
                    counter2 <= 0;
                end
            end
        end
    end
    
    
    
    assign counter = counter2;
    
    
endmodule

// Components for 7-segment display

module anode_assert (
    input logic clock, // 100 MHz
    input logic reset, 
    input logic clock_enable, // will be high every 0.002 seconds
    output logic [7:0] anode_select // 8-bit signal, look at  the image in section Nexys A7 and Seven segment display 
);

    // counter that counts from 0 to 7
    logic [2:0] count;

    // implemet the 3-bit counter which counts when clock_enable is high
    always_ff @(posedge clock) begin
        if(reset) begin
            count <= 0;
        end else begin
            if(clock_enable) begin
                count <= count + 1;
            end
        end
    end
    
    // assert anode_select
    assign anode_select = ~(1 << count);
    
endmodule


module value_to_digit(
    input logic [31:0] value,
    input logic [7:0] anode_select,
    output logic [3:0] digit
);
    always_comb
    begin
        case(anode_select)
                8'hFE : digit = value[3:0];
                8'hFD : digit = value[7:4];
                8'hFB : digit = value[11:8];
                8'hF7 : digit = value[15:12];
                8'hEF : digit = value[19:16];
                8'hDF : digit = value[23:20];
                8'hBF : digit = value[27:24];
                8'h7F : digit = value[31:28];
                default : digit = 4'b0000;
        endcase
    end
    // if anode_select is 0xFE, then digit is equal to value[3:0]
    // if anode_select is 0xFD, then digit is equal to value[7:4];
    // if anode_select is 0xFB, then digit is equal to value[11:8];
    // if anode_select is 0xF7, then digit is equal to value[15:12];
    // if anode_select is 0xEF, then digit is equal to value[19:16];
    // if anode_select is 0xDF, then digit is equal to value[23:20];
    // if anode_select is 0xBF, then digit is equal to value[27:24];
    // if anode_select is 0x7F, then digit is equal to value[31:28];

endmodule

// purely comb module 

module digit_to_segments (
    input logic [3:0] digit,
    output logic [6:0] segs
);
    always_comb
    begin
        case(digit)          //GFEDCBA  
            7'd0 : segs = ~(7'b0111111);
            7'd1 : segs = (7'b1111001);
            7'd2 : segs = (7'b0100100);
            7'd3 : segs = (7'b0110000);
            7'd4 : segs = (7'b0011001);
            7'd5 : segs = (7'b0010010);
            7'd6 : segs = (7'b0000010);
            7'd7 : segs = ~(7'b0000111);
            7'd8 : segs = (7'b0000000);
            7'd9 : segs = (7'b0010000);
            default : segs = ~(7'b0111111);
     endcase
     end

    // if digit is 0, then segs is 7'b1000000
    // if digit is 1, then segs is 7'b1111001
    // etc.

endmodule


    module SevSegDisplay (
    input logic clock,
    input logic reset,
    input logic [3:0] digit1, // Least significant digit
    input logic [3:0] digit2, // Next digit
    input logic [3:0] digit3, // Next digit
    input logic [3:0] digit4,
    input logic [3:0] digit5,
    input logic [3:0] digit6,
    input logic [3:0] digit7,
    input logic [3:0] digit8, // Most significant digit
    output logic [7:0] anode_select,
    output logic [6:0] segs
);

    logic [6:0] digitToSegOut;
    logic [3:0] valueToDigitOut;
    logic [7:0] anodeSelect;
    logic [31:0] digit;
    logic timeTick2;
    timer_0001s // General Purpose counter        
    #( .LIMIT(20000),
        .PRESCALER_WIDTH(15))
    tim002(
        .clock(clock),
        .reset(reset),
        .start(1),
        .time_tick(timeTick2)
    );
    always_comb begin
        digit = {digit8, digit7, digit6, digit5, digit4, digit3, digit2, digit1};
    end
   
    
    anode_assert abc (
    .clock(clock),
    .reset(reset),
    .clock_enable(timeTick2),
    .anode_select(anodeSelect));
    
    
    value_to_digit vtd (
    .value(digit),
    .anode_select(anodeSelect),
    .digit(valueToDigitOut));
    
    digit_to_segments dts(
        .digit(valueToDigitOut),
        .segs(digitToSegOut));
        
    assign segs = digitToSegOut;
        assign anode_select = anodeSelect;

   
    
endmodule


module stopwatch (
    input logic clock,
    input logic reset,
    input logic start,
    output logic[7:0] anode_assert,
    output logic[6:0] segs
);
logic [7:0] anodeSelect;
logic [6:0] seg2;
logic [3:0] digit1, digit2, digit3, digit4, digit5, digit6, digit7, digit8;
logic overflow1, overflow2, overflow3, overflow4, overflow5, overflow6, overflow7, overflow8 ;
logic [7:0] modOutput;
logic timeTick, timeTick2;
timer_0001s tim001(// General Purpose counter        
        .clock(clock),
        .reset(reset),
        .start(start),
        .time_tick(timeTick)
    );
    


//MOD 4,10
mod_counter d1(
.reset(reset),
.clock(clock),
.increment(timeTick),
.overflow(overflow1),
.counter(digit1)
);
mod_counter d2(
.reset(reset),
.clock(clock),
.increment(overflow1),
.overflow(overflow2),
.counter(digit2)
);
mod_counter d3(
.reset(reset),
.clock(clock),
.increment(overflow2),
.overflow(overflow3),
.counter(digit3)
);
mod_counter d4(
.reset(reset),
.clock(clock),
.increment(overflow3),
.overflow(overflow4),
.counter(digit4)
);
mod_counter d5(
.reset(reset),
.clock(clock),
.increment(overflow4),
.overflow(overflow5),
.counter(digit5)
);
mod_counter d7(
.reset(reset),
.clock(clock),
.increment(overflow6),
.overflow(overflow7),
.counter(digit7)
);

//MOD(4,6)
mod_counter 
#( .MOD_COUNTER(6)) 
    d6(
    .reset(reset),
    .clock(clock),
    .increment(overflow5),
    .overflow(overflow6),
    .counter(digit6)
);

mod_counter 
#( .MOD_COUNTER(6)) 
    d8(
    .reset(reset),
    .clock(clock),
    .increment(overflow7),
    .overflow(overflow8),
    .counter(digit8)
);
 
SevSegDisplay displayMod(
.clock(clock),
.reset(reset),
    .digit1(digit1),
    .digit2(digit2),
    .digit3(digit3),
    .digit4(digit4),
    .digit5(digit5),
    .digit6(digit6),
    .digit7(digit7),
    .digit8(digit8),
    .anode_select(anodeSelect),
    .segs(seg2)
);
assign anode_assert = anodeSelect;
assign segs = seg2;



endmodule



