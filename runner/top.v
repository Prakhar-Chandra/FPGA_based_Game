module top(
    input clk,
    input start_switch,
    input btn_up,
    input btn_down,

    output lcd_rs,
    output lcd_e,
    output [7:0] data,
	 
	 output led_r,
	 output led_g,
	 output led_b,
	 output led1,
	 output led7
	 );

// =========================
// INTERNAL WIRES
// =========================

wire game_tick;
wire started;
wire [15:0] rand;
wire player_row;

wire [15:0] row0;
wire [15:0] row1;
wire alive;

wire [15:0] score;

wire [127:0] line1;
wire [127:0] line2;

// Create an internal reset signal
reg [15:0] por_counter = 0;
wire reset;

// The reset signal will be '1' for the first 65,535 clock cycles, then '0' forever
assign reset = (por_counter < 16'hFFFF);

always @(posedge clk) begin
    if (por_counter < 16'hFFFF)
        por_counter <= por_counter + 1;
end

//===================
//Status LEDs
//================
// 1. BLUE: Only when NOT started (Idle)
assign led_b = (!started && !alive); 

// 2. GREEN: Only when started AND alive (Playing)
assign led_g = (started && alive); 

// 3. RED: Only when started AND NOT alive (Collision)
assign led_r = (started && !alive);

assign led1 = !btn_up || !btn_down;
//assign led7 = !btn_down;

// =========================
// MODULE INSTANTIATIONS
// =========================

// CLOCK DIVIDER
clock_divider u_clock (
    .clk(clk),
    .reset(reset),
    .game_tick(game_tick)
);

// START CONTROLLER
start_controller u_start (
    .clk(clk),
    .reset(reset),
    .start_switch(start_switch),
    .started(started)
);

// RANDOM GENERATOR
lfsr_random u_rand (
    .clk(clk),
    .reset(reset),
    .rand(rand)
);

// PLAYER CONTROL
player_controller u_player (
    .clk(clk),
    .reset(reset),
    .btn_up(btn_up),
    .btn_down(btn_down),
    .player_row(player_row)
);

// GAME STATE
game_state u_game (
    .clk(clk),
    .reset(reset),
    .game_tick(game_tick),
    .started(started),
    .rand(rand),
    .player_row(player_row),
    .row0(row0),
    .row1(row1),
    .alive(alive)
);

// SCORE COUNTER
score_counter u_score (
	.clk(clk),
    .reset(reset),
    .game_tick(game_tick),
    .started(started),
	 .alive(alive),
	 .score(score)
	);

// DISPLAY MAPPER
display_mapper u_display (
    .row0(row0),
    .row1(row1),
    .player_row(player_row),
    .started(started),
    .line1(line1),
    .line2(line2),
	 .score(score),
	 .alive(alive)
);

// LCD DRIVER
latest_lcd_driver u_lcd (
    .clk(clk),
    .reset(reset),
    .line1(line1),
    .line2(line2),
    .lcd_rs(lcd_rs),
    .lcd_e(lcd_e),
    //.lcd_data(data) //for new
	 .data(data) //for latest
);




endmodule
