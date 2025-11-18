`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.11.2024 10:52:54
// Design Name: 
// Module Name: draw_game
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


module draw_game(
    input logic clk,
    input logic clk_25MHz,
    input logic clk_60Hz,
    input logic clk_50MHz,
    input logic reset,
    
    input logic [8:0] drawX,
    input logic [8:0] drawY,

    output logic [8:0] addrX,
    output logic [8:0] addrY,

    output logic [7:0] vram_temp,
    output logic [6:0] state_out,
    
    //debug
    output logic [23:0] map_data_A,
    output logic [23:0] map_data_B,
    output logic [23:0] map_data_C,
    output logic [23:0] map_data_D,
    output logic        num_print,
    
    //Keycode
    input logic [7:0] keycode,
    output logic [15:0] score
    );  
      
    logic [7:0] vram_temp;
    logic [8:0] addrX_nxt, addrY_nxt, drawX, drawY;
    logic       clk_50MHz, num_print;
    logic [23:0] map_data_A, map_data_B, map_data_C, map_data_D;
    logic       rom_en;
    logic [6:0] state_out;
    logic [7:0] keycode;
    logic [15:0] score;
    logic [3:0]  addr0, addr1, addr2, addr3, addr4;
    logic [7:0]  data0, data1, data2, data3, data4;
    logic [8:0] index;
    
    
    
    enum logic [6:0] {
        title_screen,
        init_game,
        draw_note,
        pause
    } state, state_next;

    // When reset signal is activated, clear game screen
    always_ff @ (posedge clk)
    begin
        if (reset)
        begin
            state <= title_screen;
        end
        else
        begin
            state <= state_next;
        end
    end 

    always_comb
    begin
        state_out = 6'd0;
        rom_en = 1'b0;
        vram_temp = 1'b0;
        addrX_nxt = 9'd0;
        addrY_nxt = 9'd0;
        num_print = 0;
        index = drawX % 8;

        case (state)
        title_screen:
        begin   
            state_out = 6'd1;
        end
        
        init_game :
        begin
            state_out = 6'd2;
            rom_en = 1'b1;

            if ((drawX >= 280) && (drawX < 320) &&
                (drawY >= 0) && (drawY < 16))
            begin
                if ((drawX >= 280) && (drawX < 288))
                    num_print = data0[index];

                if ((drawX >= 288) && (drawX < 296))
                    num_print = data1[index];

                if ((drawX >= 296) && (drawX < 304))
                    num_print = data2[index];

                if ((drawX >= 304) && (drawX < 312))
                    num_print = data3[index];

                if ((drawX >= 312) && (drawX < 320))
                    num_print = data4[index];
            end

            if ((drawX == 160) ||
                (drawX == 190) || 
                (drawX == 220) ||
                (drawX == 130) || 
                (drawX == 100))
            begin
                vram_temp = 8'd79;
            end
            else if ((drawX > 100) && (drawX < 220) && (drawY == 230))
            begin
                vram_temp = 8'd79;
            end

            // Lane 1 =======================================================================================
            if (map_data_A[23])
            begin
                if ((drawY >= 0) && (drawY < 10) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[22])
            begin
                if ((drawY >= 10) && (drawY < 20) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[21])
            begin
                if ((drawY >= 20) && (drawY < 30) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[20])
            begin
                if ((drawY >= 30) && (drawY < 40) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[19])
            begin
                if ((drawY >= 40) && (drawY < 50) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[18])
            begin
                if ((drawY >= 50) && (drawY < 60) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[17])
            begin
                if ((drawY >= 60) && (drawY < 70) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[16])
            begin
                if ((drawY >= 70) && (drawY < 80) &&
                    (drawX > 100) && (drawX < 130))
                begin;
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[15])
            begin
                if ((drawY >= 80) && (drawY < 90) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[14])
            begin
                if ((drawY >= 90) && (drawY < 100) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[13])
            begin
                if ((drawY >= 100) && (drawY < 110) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[12])
            begin
                if ((drawY >= 110) && (drawY < 120) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[11])
            begin
                if ((drawY >= 120) && (drawY < 130) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[10])
            begin
                if ((drawY >= 130) && (drawY < 140) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[9])
            begin
                if ((drawY >= 140) && (drawY < 150) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[8])
            begin
                if ((drawY >= 150) && (drawY < 160) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[7])
            begin
                if ((drawY >= 160) && (drawY < 170) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[6])
            begin
                if ((drawY >= 170) && (drawY < 180) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[5])
            begin
                if ((drawY >= 180) && (drawY < 190) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[4])
            begin
                if ((drawY >= 190) && (drawY < 200) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[3])
            begin
                if ((drawY >= 200) && (drawY < 210) &&
                    (drawX > 100) && (drawX < 130))
                begin;
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[2])
            begin
                if ((drawY >= 210) && (drawY < 220) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[1])
            begin
                if ((drawY >= 220) && (drawY < 230) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_A[0])
            begin
                if ((drawY >= 230) && (drawY < 240) &&
                    (drawX > 100) && (drawX < 130))
                begin
                    vram_temp = 8'd15;
                end
            end
        

        // Lane 2 =======================================================================================
            if (map_data_B[23])
            begin
                if ((drawY >= 0) && (drawY < 10) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[22])
            begin
                if ((drawY >= 10) && (drawY < 20) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[21])
            begin
                if ((drawY >= 20) && (drawY < 30) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[20])
            begin
                if ((drawY >= 30) && (drawY < 40) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[19])
            begin
                if ((drawY >= 40) && (drawY < 50) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[18])
            begin
                if ((drawY >= 50) && (drawY < 60) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[17])
            begin
                if ((drawY >= 60) && (drawY < 70) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[16])
            begin
                if ((drawY >= 70) && (drawY < 80) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[15])
            begin
                if ((drawY >= 80) && (drawY < 90) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[14])
            begin
                if ((drawY >= 90) && (drawY < 100) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[13])
            begin
                if ((drawY >= 100) && (drawY < 110) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[12])
            begin
                if ((drawY >= 110) && (drawY < 120) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[11])
            begin
                if ((drawY >= 120) && (drawY < 130) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[10])
            begin
                if ((drawY >= 130) && (drawY < 140) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[9])
            begin
                if ((drawY >= 140) && (drawY < 150) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[8])
            begin
                if ((drawY >= 150) && (drawY < 160) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end;
            end
            if (map_data_B[7])
            begin
                if ((drawY >= 160) && (drawY < 170) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[6])
            begin
                if ((drawY >= 170) && (drawY < 180) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[5])
            begin
                if ((drawY >= 180) && (drawY < 190) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[4])
            begin
                if ((drawY >= 190) && (drawY < 200) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[3])
            begin
                if ((drawY >= 200) && (drawY < 210) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[2])
            begin
                if ((drawY >= 210) && (drawY < 220) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end;
            end
            if (map_data_B[1])
            begin
                if ((drawY >= 220) && (drawY < 230) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_B[0])
            begin
                if ((drawY >= 230) && (drawY < 240) &&
                    (drawX > 130) && (drawX < 160))
                begin
                    vram_temp = 8'd15;
                end
            end

        // Lane 3 =======================================================================================
            if (map_data_C[23])
            begin
                if ((drawY >= 0) && (drawY < 10) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[22])
            begin
                if ((drawY >= 10) && (drawY < 20) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[21])
            begin
                if ((drawY >= 20) && (drawY < 30) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[20])
            begin
                if ((drawY >= 30) && (drawY < 40) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end;
            end
            if (map_data_C[19])
            begin
                if ((drawY >= 40) && (drawY < 50) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[18])
            begin
                if ((drawY >= 50) && (drawY < 60) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[17])
            begin
                if ((drawY >= 60) && (drawY < 70) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[16])
            begin
                if ((drawY >= 70) && (drawY < 80) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[15])
            begin
                if ((drawY >= 80) && (drawY < 90) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[14])
            begin
                if ((drawY >= 90) && (drawY < 100) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[13])
            begin
                if ((drawY >= 100) && (drawY < 110) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[12])
            begin
                if ((drawY >= 110) && (drawY < 120) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[11])
            begin
                if ((drawY >= 120) && (drawY < 130) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[10])
            begin
                if ((drawY >= 130) && (drawY < 140) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[9])
            begin
                if ((drawY >= 140) && (drawY < 150) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[8])
            begin
                if ((drawY >= 150) && (drawY < 160) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[7])
            begin
                if ((drawY >= 160) && (drawY < 170) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[6])
            begin
                if ((drawY >= 170) && (drawY < 180) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[5])
            begin
                if ((drawY >= 180) && (drawY < 190) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[4])
            begin
                if ((drawY >= 190) && (drawY < 200) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[3])
            begin
                if ((drawY >= 200) && (drawY < 210) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[2])
            begin
                if ((drawY >= 210) && (drawY < 220) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[1])
            begin
                if ((drawY >= 220) && (drawY < 230) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_C[0])
            begin
                if ((drawY >= 230) && (drawY < 240) &&
                    (drawX > 160) && (drawX < 190))
                begin
                    vram_temp = 8'd15;
                end
            end

        // Lane 4 =======================================================================================
            if (map_data_D[23])
            begin
                if ((drawY >= 0) && (drawY < 10) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[22])
            begin
                if ((drawY >= 10) && (drawY < 20) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[21])
            begin
                if ((drawY >= 20) && (drawY < 30) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[20])
            begin
                if ((drawY >= 30) && (drawY < 40) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[19])
            begin
                if ((drawY >= 40) && (drawY < 50) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[18])
            begin
                if ((drawY >= 50) && (drawY < 60) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[17])
            begin
                if ((drawY >= 60) && (drawY < 70) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[16])
            begin
                if ((drawY >= 70) && (drawY < 80) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[15])
            begin
                if ((drawY >= 80) && (drawY < 90) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[14])
            begin
                if ((drawY >= 90) && (drawY < 100) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[13])
            begin
                if ((drawY >= 100) && (drawY < 110) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[12])
            begin
                if ((drawY >= 110) && (drawY < 120) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[11])
            begin
                if ((drawY >= 120) && (drawY < 130) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[10])
            begin
                if ((drawY >= 130) && (drawY < 140) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[9])
            begin
                if ((drawY >= 140) && (drawY < 150) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[8])
            begin
                if ((drawY >= 150) && (drawY < 160) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[7])
            begin
                if ((drawY >= 160) && (drawY < 170) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[6])
            begin
                if ((drawY >= 170) && (drawY < 180) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[5])
            begin
                if ((drawY >= 180) && (drawY < 190) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[4])
            begin
                if ((drawY >= 190) && (drawY < 200) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[3])
            begin
                if ((drawY >= 200) && (drawY < 210) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[2])
            begin
                if ((drawY >= 210) && (drawY < 220) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[1])
            begin
                if ((drawY >= 220) && (drawY < 230) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
            if (map_data_D[0])
            begin
                if ((drawY >= 230) && (drawY < 240) &&
                    (drawX > 190) && (drawX < 220))
                begin
                    vram_temp = 8'd15;
                end
            end
        end

        pause: 
        vram_temp = 8'd2;

        endcase
    end
    


    always_comb
    begin
        // Default next state
        state_next = state;

        unique case (state)
            title_screen: 
            begin
                if (keycode == 8'h28)
                    state_next = init_game;
                else
                    state_next = state;
            end
            
            init_game   : 
            begin
                if (game_end)
                    state_next = pause;
                else
                    state_next = state;
            end

            pause       : state_next = pause;
        endcase
    end
    
   

    map_rom map (
        .clk_100MHz (clk),
        .reset      (reset),
        .game_clk   (clk_60Hz),
        .rom_en     (rom_en),
        .game_end   (game_end),
        .map_data_A (map_data_A),
        .map_data_B (map_data_B),
        .map_data_C (map_data_C),
        .map_data_D (map_data_D),
        .keycode    (keycode),
        .score      (score),
        .addr0 (addr0),
        .addr1 (addr1),
        .addr2 (addr2),
        .addr3 (addr3),
        .addr4 (addr4)
    );

    font_rom font (
        .addr0 (addr0),
        .addr1 (addr1),
        .addr2 (addr2),
        .addr3 (addr3),
        .addr4 (addr4),
        .data0 (data0),
        .data1 (data1),
        .data2 (data2),
        .data3 (data3),
        .data4 (data4)
    );
endmodule
