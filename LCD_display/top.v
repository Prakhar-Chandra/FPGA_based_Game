//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:00:53 04/14/2026 
// Design Name: 
// Module Name:    top 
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
module top (
    input wire clk,        // 12 MHz
    input wire reset,

    output wire lcd_rs,
    output wire lcd_e,
    output wire [7:0] data,
	 
	 //output wire SIG_A,
	 //output wire SIG_B,
	 //output wire SIG_C,
    //output wire SIG_D,
    //output wire SIG_E,
    //output wire SIG_F,
    //output wire SIG_G,
	 output wire [6:0] seg,
	 output wire [3:0] an
);

    // ----------------------------------------
    // Example display content (replace later)
    // ----------------------------------------

    wire [127:0] line1;
    wire [127:0] line2;

    // Line 1: "CAR GAME        "
    assign line1 = {
        "C","A","R"," "," ","G","A","M","E",
        " "," "," "," "," "," "," "
    };

    // Line 2: "READY           "
    assign line2 = {
        "R","E","A","D","Y"," ",
        " "," "," "," "," "," "," "," "," "," "
    };

    // ----------------------------------------
    // LCD Driver Instance
    // ----------------------------------------

    lcd_driver lcd_inst (
        .clk(clk),
        .reset(reset),

        .line1(line1),
        .line2(line2),

        .lcd_rs(lcd_rs),
        .lcd_e(lcd_e),
        .data(data)
    );
	 
	 sevenseg seg_inst (
			.clk(clk),
			//.SIG_A(SIG_A),
		//.SIG_B(SIG_B),
		//.SIG_C(SIG_C),
		//.SIG_D(SIG_D),
		//.SIG_E(SIG_E),
		//.SIG_F(SIG_F),
		//.SIG_G(SIG_G),
			.seg(seg),
			.an(an)
		);
	 

endmodule