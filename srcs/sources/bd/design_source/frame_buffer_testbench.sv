`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.11.2024 22:57:55
// Design Name: 
// Module Name: frame_buffer_testbench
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


module frame_buffer_testbench();

    timeunit 10ns;  
    timeprecision 1ns;
    
    logic Clk;
    logic reset_rtl_0;

    logic hdmi_tmds_clk_n;
    logic hdmi_tmds_clk_p;
    logic [2:0]hdmi_tmds_data_n;
    logic [2:0]hdmi_tmds_data_p;

    logic [7:0] hex_segA;
    logic [3:0] hex_gridA;
    logic [7:0] hex_segB;
    logic [3:0] hex_gridB;

	initial begin: CLOCK_INITIALIZATION
	   Clk = 1'b1;
    end 
       
    always begin : CLOCK_GENERATION
        #5 Clk = ~Clk;
    end

    logic [7:0] pixel_rgb[3];
    logic [9:0] drawX, drawY;
    
    logic clk_25MHz;
    logic clk_50MHz;
    logic clk_125MHz;
    logic hsync, vsync;
    
    logic [23:0] map_data_A, map_data_B, map_data_C, map_data_D, map_rom_counter;
    logic        game_clk, clk, rom_en;
    logic [7:0]  clk_counter;
    
    logic       title_clk;
    logic [3:0] title_rgb[3];

    frame_buffer_toplevel frame_buffer_top (.*);
    
    assign pixel_rgb[0] = draw_pixel.red; 
    assign pixel_rgb[1] = draw_pixel.green;
    assign pixel_rgb[2] = draw_pixel.blue;

    assign drawX = vga_controller.drawX; 
    assign drawY = vga_controller.drawY;
    
    assign clk_25MHz = frame_buffer_toplevel.clk_25MHz;
    assign clk_50MHz = frame_buffer_toplevel.clk_50MHz;
    assign clk_125MHz = frame_buffer_toplevel.clk_125MHz;
    assign hsync = frame_buffer_toplevel.hsync;
    assign vsync = frame_buffer_toplevel.vsync;

    assign addrX = draw_game.addrX_nxt;
    assign addrY = draw_game.addrY_nxt;
    assign vram_data = draw_game.vram_temp;
    
    assign map_data_A = map_rom.map_data_A;
    assign map_data_B = map_rom.map_data_B;
    assign map_data_C = map_rom.map_data_C;
    assign map_data_D = map_rom.map_data_D;
    assign game_clk = map_rom.game_clk;
    assign clk = map_rom.clk_100MHz;
    
    assign title_clk = title_screen_example.vga_clk;
    assign title_rgb[0] = title_screen_example.palette_red;
    assign title_rgb[1] = title_screen_example.palette_green;
    assign title_rgb[2] = title_screen_example.palette_blue;

    initial begin: TEST_VECTORS
    reset_rtl_0 <= 1'b1;
    
    repeat (8) @ (posedge Clk);
    reset_rtl_0 <= 1'b0;
    
    repeat (1000000) @ (posedge Clk);
        $finish();
    end
endmodule
