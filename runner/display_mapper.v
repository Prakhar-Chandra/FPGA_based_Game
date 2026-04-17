`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:	Divyam Sood
// 
// Create Date:    22:53:39 04/14/2026 
// Design Name: 
// Module Name:    display_mapper 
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
module display_mapper(
    input [15:0] row0,
    input [15:0] row1,
    input player_row,
    input started,
	 input wire[15:0] score,
	 input alive,

    output reg [127:0] line1,
    output reg [127:0] line2
);

integer i;

// Add these wires inside display_mapper
wire [3:0] hex3 = score[15:12];
wire [3:0] hex2 = score[11:8];
wire [3:0] hex1 = score[7:4];
wire [3:0] hex0 = score[3:0];

// Helper function to convert 4-bit hex to ASCII
function [7:0] to_ascii;
    input [3:0] hex;
    begin
        to_ascii = (hex < 4'hA) ? (hex + 8'h30) : (hex + 8'h37);
    end
endfunction

always @(*) begin
    // Initialize lines to spaces (ASCII 0x20) instead of 0
    // This prevents "garbage" characters on the screen
    line1 = {16{8'h20}}; 
    line2 = {16{8'h20}};

    if (!started) begin
        // START SCREEN - Assign characters by index to match the driver
        // Index 0 is the leftmost character on the LCD
        line1[0*8 +: 8] = "C"; line1[1*8 +: 8] = "H"; line1[2*8 +: 8] = "A"; 
        line1[3*8 +: 8] = "N"; line1[4*8 +: 8] = "G"; line1[5*8 +: 8] = "E";
        line1[7*8 +: 8] = "S"; line1[8*8 +: 8] = "W"; line1[9*8 +: 8] = "8";

        line2[0*8 +: 8] = "T"; line2[1*8 +: 8] = "O"; line2[3*8 +: 8] = "B";
        line2[4*8 +: 8] = "E"; line2[5*8 +: 8] = "G"; line2[6*8 +: 8] = "I";
        line2[7*8 +: 8] = "N"; line2[9*8 +: 8] = "G"; line2[10*8 +: 8] = "A"; 
		  line2[11*8 +: 8] = "M"; line2[12*8 +: 8] = "E";

    end 
	 else if (!alive) begin
			    line1 = {16{8'h20}}; 
				line2 = {16{8'h20}};
			//End Screen
			line1[0*8 +: 8] = "T"; line1[1*8 +: 8] = "H"; line1[2*8 +: 8] = "X"; 
        line1[3*8 +: 8] = " "; line1[4*8 +: 8] = "4"; line1[6*8 +: 8] = "P"; 
		  line1[7*8 +: 8] = "L"; line1[8*8 +: 8] = "A";line1[9*8 +: 8] = "Y"; 
			line1[10*8 +: 8] = "I"; line1[11*8 +: 8] = "N"; line1[12*8 +: 8] = "G";
			line1[13*8 +: 8] = "!";

        line2[0*8 +: 8] = "S"; line2[1*8 +: 8] = "C"; line2[2*8 +: 8] = "O";
        line2[3*8 +: 8] = "R"; line2[4*8 +: 8] = "E"; line2[5*8 +: 8] = ":";
        line2[7*8 +: 8] = to_ascii(hex3); 
			line2[8*8 +: 8] = to_ascii(hex2);
			line2[9*8 +: 8] = to_ascii(hex1);
			line2[10*8 +: 8] = to_ascii(hex0);
			end
			
    else begin
        for (i = 0; i < 16; i = i + 1) begin
            // TOP ROW (row1)
            if (row1[i])
                line1[i*8 +: 8] = "T"; // Obstacle
            else if (player_row == 1 && i == 0)
                line1[i*8 +: 8] = "A"; // Player (at index 0, the left side)
            else
                line1[i*8 +: 8] = " ";

            // BOTTOM ROW (row0)
            if (row0[i])
                line2[i*8 +: 8] = "T";
            else if (player_row == 0 && i == 0)
                line2[i*8 +: 8] = "A";
            else
                line2[i*8 +: 8] = " ";
        end
    end
end

endmodule

