`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: IISERB
// Engineer: Prakhar Chandra
// 
// Create Date:    22:31:27 04/14/2026 
// Design Name: 
// Module Name:    start_controller 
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
module start_controller(
    input clk,
    input reset,
    input start_switch,
    output reg started
);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        started <= 0;
    end else begin
        if (start_switch)
            started <= 1;   // latch ON
    end
end

endmodule
