module prescaler
    #(parameter PRESCALER_WIDTH = 8)
    (
        input logic clock,
        input logic reset,
        input logic [PRESCALER_WIDTH-1:0] limit,
        output logic pwm_tick
    );
    logic [PRESCALER_WIDTH-1:0] counter;


    always_ff @ (posedge clock) begin : prescaleModule
        if (reset) begin
            counter <= 0;
        end else begin
        counter <= counter + 1;
            if (counter == limit) begin
                pwm_tick <= 1;
                counter <= 0;
            end else begin
                pwm_tick <= 0;
            end;
        end
    end 

endmodule


// PWM controller
module PWM_controller 
(
    input logic clock,
    input logic reset,
    input logic [1:0] SW,
    input logic pwm_tick,
    output logic PWM
);
   logic [3:0] pwm_tick_count; 
   logic [3:0] limit;
   always_ff @ (posedge clock) begin : PWMcontrollerModule
             if(reset) begin
                PWM <= 0;
                
             end else if (pwm_tick) begin 
              pwm_tick_count <= pwm_tick_count + 1; 
                case(SW)
                    2'b00 : limit <= 4'b1000;
                    2'b01 : limit <= 4'b0100;
                    2'b10 : limit <= 4'b0010;    
                    2'b11 : limit <= 4'b0000;
                    default : limit <= 4'b0000;
                endcase
                if(pwm_tick_count >= limit) begin
                    PWM <= 0;
                end else begin
                    PWM <= 1;
                end
                
             end
   end

endmodule


module rgb_controller (
    input logic clock,
    input logic reset,
    input logic [5:0] SW,   
    output logic [2:0] RGB
);

// define parameters
localparam PRESCALER_WIDTH =  12;
localparam LIMIT = 3125;

// define the limit_value
logic [PRESCALER_WIDTH-1:0] limit_value;
assign limit_value = LIMIT;
logic pwmTick;
// instantiate the prescaler 
// produces a 32 kHz clock
prescaler 
    #(.PRESCALER_WIDTH(PRESCALER_WIDTH))
    myPrescaler(
    
    .clock(clock),
    .reset(reset),
    .limit(limit_value),
    .pwm_tick(pwmTick)
    );
// instantiate the PWM controller for the red LED
PWM_controller red(
    .clock(clock),
    .reset(reset),
    .SW(SW[1:0]),
    .pwm_tick(pwmTick),
    .PWM(RGB[0])
    );


// instantiate the PWM controller for the green LED
PWM_controller green(
.clock(clock),      
.reset(reset),    
.SW(SW[3:2]),     
.pwm_tick(pwmTick), 
.PWM(RGB[1])            
); 

// instantiate the PWM controller for the blue LED
PWM_controller blue(
           .clock(clock),                   
           .reset(reset),       
           .SW(SW[5:4]),        
           .pwm_tick(pwmTick),
           .PWM(RGB[2])   
);                   
endmodule