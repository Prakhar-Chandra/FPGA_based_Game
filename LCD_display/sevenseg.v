`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:52:46 04/14/2026 
// Design Name: 
// Module Name:    sevenseg 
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
module sevenseg(
    input clk,
    output reg [6:0] seg,
    output reg [3:0] an
);

reg [1:0] sel = 0;
reg [15:0] div = 0;

// slow down switching (ONLY for visibility)
always @(posedge clk) begin
    div <= div + 1;
    if(div == 0)
        sel <= sel + 1;
end

always @(*) begin
    case(sel)
        2'b00: begin an = 4'b1110; seg = 7'b1111001; end // 1
        2'b01: begin an = 4'b1101; seg = 7'b0100100; end // 2
        2'b10: begin an = 4'b1011; seg = 7'b0110000; end // 3
        2'b11: begin an = 4'b0111; seg = 7'b0011001; end // 4
    endcase
end

endmodule