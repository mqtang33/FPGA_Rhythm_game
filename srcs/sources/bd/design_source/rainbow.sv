`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.11.2024 13:23:45
// Design Name: 
// Module Name: rainbow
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


module rainbow(
    input logic clk_60Hz,
    input logic [7:0] colour_index,

    output logic [7:0] rainbow 
    );
    // Logic to cycle lane colour
    logic [7:0] colour_counter;

    always_ff @ (posedge clk_60Hz)
    begin
        if (colour_index == 8'd79)
        if (colour_counter >= 192)
        begin
            colour_counter = 0;
        end
        else
        begin
            colour_counter += 1;
        end
        rainbow = colour_index + (colour_counter >> 3);
    end
endmodule
