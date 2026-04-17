`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: IISERB	
// Engineer: Prakhar Chandra
// 
// Create Date:    22:32:12 04/14/2026 
// Design Name: 
// Module Name:    player_controller 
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
module player_controller(
    input clk,
    input reset,
    input btn_up,       // 0 when pressed
    input btn_down,     // 0 when pressed
    output reg player_row
);
    // 1. Synchronizer Stages (Inverting the input here!)
    reg [1:0] sync_up, sync_down;
    
    // 2. Debounce Counter (20ms at 100MHz = 2,000,000 cycles)
    reg [20:0] count_up, count_down;
    reg debounced_up, debounced_down;
    reg prev_debounced_up, prev_debounced_down;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            player_row <= 1;
            sync_up <= 2'b00; sync_down <= 2'b00;
            count_up <= 0; count_down <= 0;
            debounced_up <= 0; debounced_down <= 0;
            prev_debounced_up <= 0; prev_debounced_down <= 0;
        end else begin
            // --- STEP 1: INVERTED SYNCHRONIZATION ---
            // Using '!' to flip the logic: 0 becomes 1 (Active)
            sync_up <= {sync_up[0], !btn_up};
            sync_down <= {sync_down[0], !btn_down};

            // --- STEP 2: DEBOUNCING ---
            // If the inverted signal is 1, the button is physically HELD DOWN
            if (sync_up[1] == 1) begin
                if (count_up < 1000000) count_up <= count_up + 1;
                else debounced_up <= 1;
            end else begin
                count_up <= 0;
                debounced_up <= 0;
            end

            if (sync_down[1] == 1) begin
                if (count_down < 1000000) count_down <= count_down + 1;
                else debounced_down <= 1;
            end else begin
                count_down <= 0;
                debounced_down <= 0;
            end

            // --- STEP 3: EDGE DETECTION ---
            if (debounced_up && !prev_debounced_up)
                player_row <= 1;
            else if (debounced_down && !prev_debounced_down)
                player_row <= 0;

            prev_debounced_up <= debounced_up;
            prev_debounced_down <= debounced_down;
        end
    end
endmodule
