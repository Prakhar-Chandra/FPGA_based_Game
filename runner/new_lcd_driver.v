`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    01:23:43 04/15/2026 
// Design Name: 
// Module Name:    new_lcd_driver 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module new_lcd_driver(
    input clk,              // 12 MHz
    input reset,
    input game_tick,        // 10 Hz

    input [127:0] line1,
    input [127:0] line2,

    output reg lcd_rs,
    output reg lcd_e,
    output reg [7:0] lcd_data
);

//-----------------------------------------
// CLOCK DIVIDER (~50 us tick)
//-----------------------------------------
reg [15:0] clk_div = 0;
reg tick_50us = 0;

always @(posedge clk) begin
    if (clk_div == 600) begin // 12MHz / 600 ˜ 20kHz ? 50us
        clk_div <= 0;
        tick_50us <= 1;
    end else begin
        clk_div <= clk_div + 1;
        tick_50us <= 0;
    end
end

//-----------------------------------------
// STATE MACHINE
//-----------------------------------------
reg [7:0] state = 0;
reg [7:0] delay_count = 0;

reg [127:0] prev_line1 = 0;
reg [127:0] prev_line2 = 0;

reg [5:0] index = 0; // 0-31

//-----------------------------------------
// HELPERS
//-----------------------------------------
function [7:0] get_char;
    input [5:0] idx;
    begin
        if (idx < 16)
            get_char = line1[idx*8 +: 8];
        else
            get_char = line2[(idx-16)*8 +: 8];
    end
endfunction

function [7:0] get_prev_char;
    input [5:0] idx;
    begin
        if (idx < 16)
            get_prev_char = prev_line1[idx*8 +: 8];
        else
            get_prev_char = prev_line2[(idx-16)*8 +: 8];
    end
endfunction

//-----------------------------------------
// MAIN FSM
//-----------------------------------------
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= 0;
        lcd_e <= 0;
        delay_count <= 0;
        index <= 0;
    end else if (tick_50us) begin

        case (state)

        //---------------------------------
        // INIT SEQUENCE
        //---------------------------------
        0: begin // wait >15ms
            delay_count <= delay_count + 1;
            if (delay_count == 300) begin
                delay_count <= 0;
                state <= 1;
            end
        end

        1: begin // function set
            lcd_rs <= 0;
            lcd_data <= 8'h38;
            lcd_e <= 1;
            state <= 2;
        end

        2: begin
            lcd_e <= 0;
            state <= 3;
        end

        3: begin // display ON
            lcd_rs <= 0;
            lcd_data <= 8'h0C;
            lcd_e <= 1;
            state <= 4;
        end

        4: begin
            lcd_e <= 0;
            state <= 5;
        end

        5: begin // clear display
            lcd_rs <= 0;
            lcd_data <= 8'h01;
            lcd_e <= 1;
            state <= 6;
        end

        6: begin
            lcd_e <= 0;
            state <= 7;
        end

        //---------------------------------
        // IDLE ? WAIT FOR GAME TICK
        //---------------------------------
        7: begin
            if (game_tick) begin
                index <= 0;
                state <= 10;
            end
        end

        //---------------------------------
        // SCAN FOR CHANGES
        //---------------------------------
        10: begin
            if (index < 32) begin
                if (get_char(index) != get_prev_char(index)) begin
                    state <= 11;
                end else begin
                    index <= index + 1;
                end
            end else begin
                prev_line1 <= line1;
                prev_line2 <= line2;
                state <= 7;
            end
        end

        //---------------------------------
        // SET CURSOR
        //---------------------------------
        11: begin
            lcd_rs <= 0;

            if (index < 16)
                lcd_data <= 8'h80 + index;       // row 0
            else
                lcd_data <= 8'hC0 + (index-16);  // row 1

            lcd_e <= 1;
            state <= 12;
        end

        12: begin
            lcd_e <= 0;
            state <= 13;
        end

        //---------------------------------
        // WRITE DATA
        //---------------------------------
        13: begin
            lcd_rs <= 1;
            lcd_data <= get_char(index);
            lcd_e <= 1;
            state <= 14;
        end

        14: begin
            lcd_e <= 0;
            index <= index + 1;
            state <= 10;
        end

        default: state <= 0;

        endcase
    end
end

endmodule