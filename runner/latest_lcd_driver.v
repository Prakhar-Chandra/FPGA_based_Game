`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:	Divyam Sood
// 
// Create Date:    03:53:39 04/15/2026 
// Design Name: 
// Module Name:    latest_lcd_driver
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: Finally the one that worked after faulty_lcd_driver and new_lcd_driver
//
//////////////////////////////////////////////////////////////////////////////////

module latest_lcd_driver(
    input clk,
    input reset,
    input [127:0] line1,
    input [127:0] line2,
    output reg lcd_rs,
    output reg lcd_e,
    output reg [7:0] data
);

    // Timing constants for 100MHz clock (Adjust if your clk is different)
    // 1ms = 100,000 cycles
    parameter DELAY_40US = 4000;      // Standard command delay
    parameter DELAY_2MS  = 200000;    // Clear/Home delay (CRITICAL)
    parameter DELAY_E    = 50;        // E pulse width (~500ns)

    reg [19:0] delay_cnt;
    reg [6:0]  step; // Sequential step counter

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            step <= 0;
            delay_cnt <= 0;
            lcd_e <= 0;
            lcd_rs <= 0;
            data <= 8'h00;
        end else if (delay_cnt > 0) begin
            delay_cnt <= delay_cnt - 1;
        end else begin
            case (step)
                // --- INITIALIZATION ---
                0:  begin lcd_rs <= 0; data <= 8'h38; lcd_e <= 1; delay_cnt <= DELAY_E; step <= 1; end
                1:  begin lcd_e <= 0; delay_cnt <= DELAY_40US; step <= 2; end
                
                2:  begin lcd_rs <= 0; data <= 8'h0C; lcd_e <= 1; delay_cnt <= DELAY_E; step <= 3; end
                3:  begin lcd_e <= 0; delay_cnt <= DELAY_40US; step <= 4; end
                
                4:  begin lcd_rs <= 0; data <= 8'h06; lcd_e <= 1; delay_cnt <= DELAY_E; step <= 5; end
                5:  begin lcd_e <= 0; delay_cnt <= DELAY_40US; step <= 6; end
                
                6:  begin lcd_rs <= 0; data <= 8'h01; lcd_e <= 1; delay_cnt <= DELAY_E; step <= 7; end
                7:  begin lcd_e <= 0; delay_cnt <= DELAY_2MS;  step <= 8; end // Long delay for Clear

                // --- LINE 1 START ---
                8:  begin lcd_rs <= 0; data <= 8'h80; lcd_e <= 1; delay_cnt <= DELAY_E; step <= 9; end
                9:  begin lcd_e <= 0; delay_cnt <= DELAY_40US; step <= 10; end
                
                // Write 16 characters for Line 1
                10,12,14,16,18,20,22,24,26,28,30,32,34,36,38,40: begin
                    lcd_rs <= 1;
                    data <= line1[((step-10)/2)*8 +: 8];
                    lcd_e <= 1;
                    delay_cnt <= DELAY_E;
                    step <= step + 1;
                end
                11,13,15,17,19,21,23,25,27,29,31,33,35,37,39,41: begin
                    lcd_e <= 0;
                    delay_cnt <= DELAY_40US;
                    step <= step + 1;
                end

                // --- LINE 2 START ---
                42: begin lcd_rs <= 0; data <= 8'hC0; lcd_e <= 1; delay_cnt <= DELAY_E; step <= 43; end
                43: begin lcd_e <= 0; delay_cnt <= DELAY_40US; step <= 44; end

                // Write 16 characters for Line 2
                44,46,48,50,52,54,56,58,60,62,64,66,68,70,72,74: begin
                    lcd_rs <= 1;
                    data <= line2[((step-44)/2)*8 +: 8];
                    lcd_e <= 1;
                    delay_cnt <= DELAY_E;
                    step <= step + 1;
                end
                45,47,49,51,53,55,57,59,61,63,65,67,69,71,73,75: begin
                    lcd_e <= 0;
                    delay_cnt <= DELAY_40US;
                    step <= step + 1;
                end

                // --- REFRESH LOOP ---
                76: begin delay_cnt <= 1000000; step <= 8; end // 10ms Wait then loop to Step 8 (Set Line 1)
                
                default: step <= 0;
            endcase
        end
    end
endmodule