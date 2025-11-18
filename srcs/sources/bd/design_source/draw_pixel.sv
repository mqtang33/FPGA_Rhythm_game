`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.11.2024 21:45:02
// Design Name: 
// Module Name: draw_pixel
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


module draw_pixel(
    input logic clk,
    input logic clk_25MHz,
    input logic clk_60Hz,
    input logic clk_50MHz,
    input logic reset,
    
    input logic vde,
    
    // X and Y Co-ordinates
    input logic [9:0] drawX,
    input logic [9:0] drawY,
    
    // RGB Colour Index
    output logic [7:0] red,
    output logic [7:0] green,
    output logic [7:0] blue,
    
    output logic [23:0] map_data_A,
    output logic [23:0] map_data_B,
    output logic [23:0] map_data_C,
    output logic [23:0] map_data_D,
    
    //Keycode
    input logic [7:0] keycode,
    output logic [15:0] score
    );
    
    logic clk_50MHz, vde;
    
    logic [23:0] palette_output;
    logic [7:0]  palette_addr, vram_temp, rainbow, keycode;
    logic [9:0]  drawX, drawY;
    logic [23:0] map_data_A, map_data_B, map_data_C, map_data_D;
    logic [3:0]  title_red, title_green, title_blue;
    logic [6:0]  state;
    logic [15:0] score;
    logic        num_print;
    
    draw_game draw_game_logic (
        .clk   (clk),
        .clk_25MHz (clk_25MHz),
        .clk_50MHz (clk_50MHz),
        .clk_60Hz (clk_60Hz),
        .reset (reset),
        .drawX (drawX[9:1]),
        .drawY (drawY[9:1]),
        .addrX (addrX),
        .addrY (addrY),
        .state_out (state),
        .vram_temp(vram_temp),
        
        .map_data_A (map_data_A),
        .map_data_B (map_data_B),
        .map_data_C (map_data_C),
        .map_data_D (map_data_D),
        
        .num_print (num_print),
        .keycode (keycode),
        .score   (score)
    );

    always_comb
    begin
        if (num_print)
            palette_addr = 8'd15;
        else
            palette_addr = vram_temp;
    end

    rainbow rainbow_shifting (
        .clk_60Hz (clk_60Hz),
        .colour_index (vram_out),
        .rainbow (rainbow)
    );
    
    palette_rom palette (
        .addr (palette_addr),
        .data (palette_output)
    );

    always_comb begin 
        if (state == 1)
        begin
            red = {title_red, 4'h0};
            green = {title_green, 4'h0};
            blue = {title_blue, 4'h0};
        end
        else
        begin
            red = palette_output[23:16];
            green = palette_output[15:8];
            blue = palette_output[7:0];
        end
    end
    
    title_screen_example title_screen (
        .vga_clk (clk_25MHz),
        .DrawX (drawX),
        .DrawY (drawY),
        .blank (vde),
        .red (title_red),
        .green (title_green),
        .blue (title_blue)
    );
    
endmodule
