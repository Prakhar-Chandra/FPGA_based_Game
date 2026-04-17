`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   22:44:46 04/14/2026
// Design Name:   lfsr_random
// Module Name:   C:/Xilinx/runner/TBlfsr_random.v
// Project Name:  runner
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: lfsr_random
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module TBlfsr_random;

	// Inputs
	reg clk;
	reg reset;

	// Outputs
	wire [7:0] rand;

	// Instantiate the Unit Under Test (UUT)
	lfsr_random uut (
		.clk(clk), 
		.reset(reset), 
		.rand(rand)
	);
	
	always #5 clk = ~clk;

	initial begin
		// Initialize Inputs
		clk = 0;
		reset = 1;
		
		#20
		reset = 0;

		// Wait 100 ns for global reset to finish
		#500;
        
		// Add stimulus here
		$finish;

	end
      
endmodule

