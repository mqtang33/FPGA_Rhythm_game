`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.12.2024 14:35:45
// Design Name: 
// Module Name: hex_to_dec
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


module hex_to_dec(
    input logic         clk, reset,
    input logic [15:0]  score,

    output logic [3:0]  addr0,
                        addr1,
                        addr2,
                        addr3,
                        addr4
    );

    logic [15:0] comparator, comparator_nxt;

    always_ff @ (posedge clk)
    begin
        if (reset)
        begin
            comparator_nxt <= 0;
            addr0 <= 0;
            addr1 <= 0;
            addr2 <= 0;
            addr3 <= 0;
            addr4 <= 0;
        end
        else
        begin
            if (comparator_nxt == score)
                comparator_nxt <= comparator_nxt;
            else
            begin
                if (addr0 == 10)
                begin
                    addr0 <= 0;
                    addr1 <= (addr1 + 1);
                end
                else
                    addr0 <= (addr0 + 1);

                if (addr1 == 10)
                begin
                    addr1 <= 0;
                    addr2 <= (addr2 + 1);
                end

                if (addr2 == 10)
                begin
                    addr2 <= 0;
                    addr3 <= (addr3 + 1);
                end

                if (addr3 == 10)
                begin
                    addr3 <= 0;
                    addr4 <= (addr4 + 1);
                end

                comparator_nxt <= (comparator_nxt + 1);
            end
            comparator <= comparator_nxt;
        end
    end

endmodule
