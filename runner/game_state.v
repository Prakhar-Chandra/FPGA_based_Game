`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Prakhar Chandra
// 
// Create Date:    22:53:07 04/14/2026 
// Design Name: 
// Module Name:    game_state 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Revision 0.02 - Extra timescale removed
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module game_state(
    input clk,
    input reset,
    input game_tick,
    input started,
    input [15:0] rand,
    input player_row,

    output reg [15:0] row0,
    output reg [15:0] row1,
    output reg alive
);

// Optional: synchronize rand (recommended for FPGA stability)
reg rand_bit;

always @(posedge clk) begin
    rand_bit <= rand[0];
end

// Main game logic
always @(posedge clk or posedge reset) begin

    if (reset) begin
        row0 <= 16'b0;
        row1 <= 16'b0;
        alive <= 1'b1;
    end 
    else if (started && alive && game_tick) begin

        // Collision check
        if ((player_row == 0 && row0[0]) ||
            (player_row == 1 && row1[0])) begin
            alive <= 1'b0;
            $display("COLLISION DETECTED at time %0t", $time);
        end 
		  else begin
            // Shift and Spawn in ONE operation using concatenation {}
            // We shift row0 right and insert the new obstacle at the MSB (bit 15)
            //if (rand_bit == 0) begin
              //  row0 <= {1'b1, row0[15:1]}; 
                //row1 <= {1'b0, row1[15:1]};
            //end else begin
              //  row0 <= {1'b0, row0[15:1]};
               // row1 <= {1'b1, row1[15:1]};
            //end
				row0 <= row0 >> 1;
				row1 <= row1 >> 1;
				if (rand[15:13] == 4'b000) begin
					if (rand[2]) begin
						row1[15] <= 1'b1;
						end
					else begin
						row0[15] <= 1'b1;
						end
					end
        end
    end
end

endmodule


