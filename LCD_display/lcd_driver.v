//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:33:03 04/14/2026 
// Design Name: 
// Module Name:    lcd_driver 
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
module lcd_driver (
    input wire clk,          // 12 MHz
    input wire reset,

    input wire [127:0] line1, // 16 chars × 8 bits
    input wire [127:0] line2,

    output reg lcd_rs,
    output reg lcd_e,
    output reg [7:0] data
);

    // FSM states
    localparam RESET1 = 0,
               RESET2 = 1,
               RESET3 = 2,
               FUNC_SET = 3,
               DISPLAY_OFF = 4,
               DISPLAY_CLEAR = 5,
               DISPLAY_ON = 6,
               MODE_SET = 7,
               WRITE = 8,
               SET_LINE = 9,
               TOGGLE_E = 10,
               HOLD = 11;

    reg [3:0] state, next_state;

    reg [4:0] char_index; // 0-15
    reg line_sel;         // 0 = line1, 1 = line2

    // slow clock (~400 Hz)
    reg [15:0] clk_div;
    reg tick;

    always @(posedge clk) begin
        if (reset) begin
            clk_div <= 0;
            tick <= 0;
        end else begin
            if (clk_div < 16'd15000) begin
                clk_div <= clk_div + 1;
            end else begin
                clk_div <= 0;
                tick <= ~tick;
            end
        end
    end

    // FSM
    always @(posedge tick or posedge reset) begin
        if (reset) begin
            state <= RESET1;
            lcd_e <= 1;
            lcd_rs <= 0;
            data <= 8'h38;
            char_index <= 0;
            line_sel <= 0;
        end else begin
            case (state)

                RESET1: begin
                    send_cmd(8'h38, RESET2);
                end

                RESET2: begin
                    send_cmd(8'h38, RESET3);
                end

                RESET3: begin
                    send_cmd(8'h38, FUNC_SET);
                end

                FUNC_SET: begin
                    send_cmd(8'h38, DISPLAY_OFF);
                end

                DISPLAY_OFF: begin
                    send_cmd(8'h08, DISPLAY_CLEAR);
                end

                DISPLAY_CLEAR: begin
                    send_cmd(8'h01, DISPLAY_ON);
                end

                DISPLAY_ON: begin
                    send_cmd(8'h0C, MODE_SET);
                end

                MODE_SET: begin
                    send_cmd(8'h06, WRITE);
                    char_index <= 0;
                    line_sel <= 0;
                end

                WRITE: begin
                    lcd_e <= 1;
                    lcd_rs <= 1;

                    if (line_sel == 0)
                        data <= line1[127 - char_index*8 -: 8];
                    else
                        data <= line2[127 - char_index*8 -: 8];
								
							if (char_index == 15) begin
								next_state <= SET_LINE;
								char_index <= 0;
								
							end else begin
								next_state <= WRITE;
								char_index <= char_index + 1;
							end
							

                    state <= TOGGLE_E;
                end

                SET_LINE: begin
                    lcd_rs <= 0;
                    lcd_e <= 1;

                    if (line_sel == 0) begin
                        data <= 8'hC0; // second line
                        line_sel <= 1;
                    end else begin
                        data <= 8'h80; // first line
                        line_sel <= 0;
                    end

                    char_index <= 0;
                    state <= TOGGLE_E;
                    next_state <= WRITE;
                end

                TOGGLE_E: begin
                    lcd_e <= 0;
                    state <= HOLD;
                end

                HOLD: begin
                    state <= next_state;
                end

            endcase
        end
    end

    // task for commands
    task send_cmd;
        input [7:0] cmd;
        input [3:0] next;
        begin
            lcd_e <= 1;
            lcd_rs <= 0;
            data <= cmd;
            state <= TOGGLE_E;
            next_state <= next;
        end
    endtask

endmodule
