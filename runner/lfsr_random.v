`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:	IISERB
// Engineer: Divyam Sood
// 
// Create Date:    22:29:53 04/14/2026 
// Design Name: 
// Module Name:    lfsr_random 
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
module lfsr_random(
    input clk,
    input reset,
    output [15:0] rand
);

reg [15:0] lfsr;

wire feedback;

assign feedback = lfsr[15] ^ lfsr[13] ^ lfsr[12] ^ lfsr[10];

always @(posedge clk or posedge reset) begin
    if (reset) begin
        lfsr <= 16'hEAE2;   // non-zero seed
    end else begin
        lfsr <= {lfsr[14:0], feedback};
    end
end

assign rand = lfsr;

endmodule
