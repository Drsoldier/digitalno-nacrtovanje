`timescale 1ns / 1ps

module Main(
    input logic clk,
    input logic reset,
    input logic display_image,
    
    //VGA output
    output logic [3:0] vga_r,
    output logic [3:0] vga_g,
    output logic [3:0] vga_b,
    output logic hsync,
    output logic vsync
);
 // instatiate MCS
 logic IO_addr_strobe;
 logic [31 : 0] IO_address;
 logic [3 : 0] IO_byte_enable;
 logic [31 : 0] IO_read_data;
 logic IO_read_strobe;
 logic IO_ready;
 logic [31 : 0] IO_write_data;
 logic IO_write_strobe;
    
  

   
  
  // instantiate bridge 
  logic fp_video_cs;
  logic fp_mmio_cs;
  logic fp_wr;
  logic fp_rd;
  logic [20:0] fp_addr;
  logic [31:0] fp_wr_data;
  logic [31:0] fp_rd_data;
  
  localparam  BRG_BASE = 32'hc000_0000;
  
microblaze_mcs_0 your_instance_name (
  .Clk(clock),                          // input wire Clk
  .Reset(reset),                      // input wire Reset
  .IO_addr_strobe(IO_addr_strobe),    // output wire IO_addr_strobe
  .IO_address(IO_address),            // output wire [31 : 0] IO_address
  .IO_byte_enable(IO_byte_enable),    // output wire [3 : 0] IO_byte_enable
  .IO_read_data(IO_read_data),        // input wire [31 : 0] IO_read_data
  .IO_read_strobe(IO_read_strobe),    // output wire IO_read_strobe
  .IO_ready(IO_ready),                // input wire IO_ready
  .IO_write_data(IO_write_data),      // output wire [31 : 0] IO_write_data
  .IO_write_strobe(IO_write_strobe)  // output wire IO_write_strobe
);
  
 
    logic [3:0] generated_color;
    logic new_pixel_request;
    logic [9:0] new_pixel_x;
    logic [9:0] new_pixel_y;
    
    VGA_output uut_vga_output(
        .clk(clk),
        .reset(reset),
        .display_image(display_image),
        .grayscale_pixel(generated_color),
        .vga_r(vga_r),
        .vga_g(vga_g),
        .vga_b(vga_b),
        .hsync(hsync),
        .vsync(vsync),
        .new_pixel_request(new_pixel_request),
        .new_pixel_x(new_pixel_x),
        .new_pixel_y(new_pixel_y)
    );

    color_generator uut_color_generator(
        .clk(clk),
        .reset(reset),
        .output_tick(new_pixel_request),
        .x_next(new_pixel_x),
        .y_next(new_pixel_y),
        .grayscale_color(generated_color)
    );
    
endmodule
