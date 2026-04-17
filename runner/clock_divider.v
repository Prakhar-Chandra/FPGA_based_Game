`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 	IISERB
// Engineer: 	Prakhar Chandra
// 
// Create Date:    22:27:28 04/14/2026 
// Design Name: 
// Module Name:    clock_divider 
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
module clock_divider(
    input clk,
    input reset,
    output reg game_tick
);

reg [25:0] count;  // enough for 1.2M

parameter MAX_COUNT = 12000000;
//parameter MAX_COUNT = 50; //for tb

always @(posedge clk or posedge reset) begin
    if (reset) begin
        count <= 0;
        game_tick <= 0;
    end else begin
        if (count == MAX_COUNT - 1) begin
            count <= 0;
            game_tick <= 1;   // pulse
        end else begin
            count <= count + 1;
            game_tick <= 0;
        end
    end
end

endmodule
