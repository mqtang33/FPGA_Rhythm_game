`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.11.2024 12:10:49
// Design Name: 
// Module Name: map_rom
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


module map_rom(
    input logic  clk_100MHz,
    input logic  reset,
    input logic  game_clk,
    input logic  rom_en,
    input logic [7:0] keycode,
    
    output logic  game_end,
    output logic [23:0] map_data_A,
    output logic [23:0] map_data_B,
    output logic [23:0] map_data_C,
    output logic [23:0] map_data_D,
    
    output logic [15:0] score ,
    output logic [3:0]  addr0, addr1, addr2, addr3, addr4
    );

    parameter ADDR_WIDTH = 100;
    logic [ADDR_WIDTH - 1:0] map_A, map_B, map_C, map_D;
    logic [23:0] counter, counter_nxt;
    logic        game_end, clk;
    logic [3:0]  addr0, addr1, addr2, addr3, addr4;

    logic [23:0] map_data_A, map_data_B, map_data_C, map_data_D;

    //Judgement signals
    logic [1:0]  judgementB, judgementB, judgementC, judgementD;
    logic [15:0] score;

    always_comb
    begin
        map_A = 100'b1000001000001000001000001000001000001000001000001000001000001000001000001000001000001000001000001000;
        map_B = 100'b0100010100010100010100010100010100010100010100010100010100010100010100010100010100010100010100010000;
        map_C = 100'b0010100010100010100010100010100010100010100010100010100010100010100010100010100010100010100010100000;
        map_D = 100'b0001000001000001000001000001000001000001000001000001000001000001000001000001000001000001000001000000;
    end

    always_ff @ (posedge game_clk)
    begin
        game_end <= 1'b0;

        if (rom_en)
        begin   
            if ((counter_nxt >> 3) >= 100)
            begin
                counter_nxt <= 24'd0;
                game_end <= 1;
            end
            else
            begin
                counter_nxt <= (counter_nxt + 1);
            end
        end
        else
        begin
            counter_nxt <= 24'd0;
        end
        counter <= counter_nxt;
    end

    always_comb
    begin
        map_data_A = map_A[(counter_nxt >> 3) +: 24];
        map_data_B = map_B[(counter_nxt >> 3) +: 24];
        map_data_C = map_C[(counter_nxt >> 3) +: 24];
        map_data_D = map_D[(counter_nxt >> 3) +: 24];
    end

    judgement #(7) lane_A (
        .keycode    (keycode),
        .note       (map_data_A[1:0]),
        .counter (counter[2:0]),
        .judgement  (judgemnetA)
    );

    judgement #(9) lane_B (
        .keycode    (keycode),
        .note       (map_data_B[1:0]),
        .counter (counter[2:0]),
        .judgement  (judgementB)
    );

    judgement #(13) lane_C (
        .keycode    (keycode),
        .note       (map_data_C[1:0]),
        .counter (counter[2:0]),
        .judgement  (judgementC)
    );
    
    judgement #(14) lane_D (
        .keycode    (keycode),
        .note       (map_data_D[1:0]),
        .counter (counter[2:0]),
        .judgement  (judgementD)
    );
    
    score_counter score_counter (
        .clk (clk_100MHz),
        .reset (reset),
        .judgementA (judgementA),
        .judgementB (judgementB),
        .judgementC (judgementC),
        .judgementD (judgementD),
        .score (score)
    );

    hex_to_dec addr_translator (
        .clk (clk_100MHz),
        .reset (reset),
        .score (score),
        .addr0 (addr0),
        .addr1 (addr1),
        .addr2 (addr2),
        .addr3 (addr3),
        .addr4 (addr4)
    );
    
endmodule
    
module judgement #(parameter TRUE = 0) (
    input logic [7:0]   keycode,
    input logic [1:0]   note,
    input logic [2:0]   counter,

    output logic [1:0]   judgement
);
    logic [1:0] judgement;

    // Judgement 
    // 0: no note/no hit
    // 1: bad hit
    // 2: good hit
    // 3: perfect hit
    always_comb
    begin
        if (keycode == TRUE)
        begin
            if ((note[0] == 1) || (note[1] == 1))
            begin
                // Perfect Judgement
                if (((note[0] == 1) && (counter < 2)) ||
                    ((note[1] == 1) && (counter > 6)))
                    judgement = 2'd3;
                // Good Judgement
                else if (((note[0] == 1) && (counter < 3)) ||
                        ((note[1] == 1) && (counter > 5)))
                    judgement = 2'd2;
                // Bad Judgement
                else if (((note[0] == 1) && (counter < 4)) ||
                        ((note[1] == 1) && (counter > 4)))
                    judgement = 2'd1;
                else 
                    judgement = 2'd0;
            end
            else
                judgement = 2'd0;
        end
    end

endmodule

module score_counter (
    input logic clk,
    input logic reset,

    input logic [1:0] judgementA,
    input logic [1:0] judgementB,
    input logic [1:0] judgementC,
    input logic [1:0] judgementD,

    output logic [15:0] score
);
    logic [15:0] score_A, score_B, score_C, score_D, score;
    logic       flag_A, flag_B, flag_C, flag_D;

    always_ff @ (posedge clk)
    begin
        if (reset)
        begin
            score_A <= 10'd0;
            score_B <= 10'd0;
            score_C <= 10'd0;
            score_D <= 10'd0;
            flag_A <= 1'b0;
            flag_B <= 1'b0;
            flag_C <= 1'b0;
            flag_D <= 1'b0;
        end
        else
        begin
            if (flag_A == 0)
            begin
                if (judgementA == 3)
                begin
                    score_A <= (score_A + 5);
                    flag_A <= 1;
                end
                else if (judgementA == 2)
                begin
                    score_A <= (score_A + 3);
                    flag_A <= 1;
                end
                else if (judgementA == 1)
                begin
                    score_A <= (score_A + 1);
                    flag_A <= 1;
                end
                else 
                    score_A <= score_A;
            end
            else if (judgementA == 0)
                flag_A <= 0;

            if (flag_B == 0)
            begin
                if (judgementB == 3)
                begin
                    score_B <= (score_B + 5);
                    flag_B <= 1;
                end
                else if (judgementB == 2)
                begin
                    score_B <= (score_B + 3);
                    flag_B <= 1;
                end
                else if (judgementB == 1)
                begin
                    score_B <= (score_B + 1);
                    flag_B <= 1;
                end
                else 
                    score_B <= score_B;
            end
            else if (judgementB == 0)
                flag_B <= 0;

            if (flag_C == 0)
            begin
                if (judgementC == 3)
                begin
                    score_C <= (score_C + 5);
                    flag_C <= 1;
                end
                else if (judgementC == 2)
                begin
                    score_C <= (score_C + 3);
                    flag_C <= 1;
                end
                else if (judgementC == 1)
                begin
                    score_C <= (score_C + 1);
                    flag_C <= 1;
                end
                else 
                    score_C <= score_C;
            end
            else if (judgementC == 0)
                flag_C = 0;

            if (flag_D == 0)
            begin
                if (judgementD == 3)
                begin
                    score_D <= (score_D + 5);
                    flag_D <= 1;
                end
                else if (judgementD == 2)
                begin
                    score_D <= (score_D + 3);
                    flag_D <= 1;
                end
                else if (judgementD == 1)
                begin
                    score_D <= (score_D + 1);
                    flag_D <= 1;
                end
                else 
                    score_D <= score_D;
            end
            else if (judgementD == 0)
                flag_D = 0;
        end
    end

    assign score = score_A + score_B + score_C + score_D;
    
endmodule
    
