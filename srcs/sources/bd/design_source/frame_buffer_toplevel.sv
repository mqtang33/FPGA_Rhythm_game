`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.11.2024 18:07:34
// Design Name: 
// Module Name: frame_buffer_toplevel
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


module frame_buffer_toplevel(
    input logic Clk,
    input logic reset_rtl_0,

    //HDMI
    output logic hdmi_tmds_clk_n,
    output logic hdmi_tmds_clk_p,
    output logic [2:0]hdmi_tmds_data_n,
    output logic [2:0]hdmi_tmds_data_p,
    
    //HEX displays
    output logic [7:0] hex_segA,
    output logic [3:0] hex_gridA,
    output logic [7:0] hex_segB,
    output logic [3:0] hex_gridB,
    
    //Keycode
    input logic [7:0] keycode0_gpio
    );
    
    logic [23:0] map_data_A, map_data_B, map_data_C, map_data_D;
    logic clk_25MHz, clk_125MHz, clk_50MHz;
    logic locked;
    logic [9:0] drawX, drawY;

    logic hsync, vsync, vde;
    logic [7:0] red, green, blue, keycode;
    logic reset_ah;
    assign reset_ah = reset_rtl_0;
    logic [15:0] score;
    
    draw_pixel draw (
        .clk (Clk),
        .clk_25MHz (clk_25MHz),
        .clk_50MHz (clk_50MHz),
        .clk_60Hz (vsync),
        .vde (vde),
        .drawX (drawX),
        .drawY (drawY),
        .red (red),
        .green (green),
        .blue (blue),
        
        .map_data_A (map_data_A),
        .map_data_B (map_data_B),
        .map_data_C (map_data_C),
        .map_data_D (map_data_D),
        
        .keycode (keycode0_gpio),
        .score   (score)
    );
    
    clk_wiz_0 clk_wiz (
        .clk_out1(clk_25MHz),
        .clk_out2(clk_50MHz),
        .clk_out3(clk_125MHz),
        .reset(reset_ah),
        .locked(locked),
        .clk_in1(Clk)
    );

    vga_controller vga (
        .pixel_clk(clk_25MHz),
        .reset(reset_ah),
        .hs(hsync),
        .vs(vsync),
        .active_nblank(vde),
        .drawX(drawX),
        .drawY(drawY)
    ); 
    
    //Real Digital VGA to HDMI converter
    hdmi_tx_0 vga_to_hdmi (
        //Clocking and Reset
        .pix_clk(clk_25MHz),
        .pix_clkx5(clk_125MHz),
        .pix_clk_locked(locked),
        //Reset is active LOW
        .rst(reset_ah),
        //Color and Sync Signals
        .red(red),
        .green(green),
        .blue(blue),
        .hsync(hsync), 
        .vsync(vsync),
        .vde(vde),
        
        //aux Data (unused)
        .aux0_din(4'b0),
        .aux1_din(4'b0),
        .aux2_din(4'b0),
        .ade(1'b0),
        
        //Differential outputs
        .TMDS_CLK_P(hdmi_tmds_clk_p),          
        .TMDS_CLK_N(hdmi_tmds_clk_n),          
        .TMDS_DATA_P(hdmi_tmds_data_p),         
        .TMDS_DATA_N(hdmi_tmds_data_n)          
    );
    
        //Keycode HEX drivers
    hex_driver HexA (
        .clk(Clk),
        .reset(reset_ah),
        .in({map_data_A[7:4], map_data_A[3:0], map_data_B[7:4], map_data_B[3:0]}),
        .hex_seg(hex_segA),
        .hex_grid(hex_gridA)
    );
    
    hex_driver HexB (
        .clk(Clk),
        .reset(reset_ah),
        .in({score[15:12], score[11:8], score[7:4], score[3:0]}),
        .hex_seg(hex_segB),
        .hex_grid(hex_gridB)
    );
    
endmodule
