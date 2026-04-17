`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Prakhar Chandra
// 
// Create Date:    22:52:12 04/14/2026 
// Design Name: 
// Module Name:    score_counter 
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
module score_counter(
    input clk,
    input reset,
    input game_tick,
    input started,
    input alive,

    output reg [15:0] score
);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        score <= 0;
    end else begin
        if (game_tick && started && alive)
            score <= score + 1;
    end
end

endmodule
