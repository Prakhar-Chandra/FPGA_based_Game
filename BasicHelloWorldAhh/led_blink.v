`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 	IISER Bhopal
// Engineer: 	Divyam Sood
// 
// Create Date:    15:58:05 04/12/2026 
// Design Name: 
// Module Name:    led_blink 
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
module led_blink(
    input clk,
    output reg led,
	 output reg led2
);

reg [25:0] counter;

always @(posedge clk) begin
    counter <= counter + 1;
    led <= counter[23];
	 led2 <= counter[22];
end

endmodule
