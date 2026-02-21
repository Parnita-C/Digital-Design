`timescale 1ps/1ps
module top_fullRun_tb;

	reg CLOCK_50;
	reg [9:0] SW;
	reg [1:0] KEY;

	wire [9:0] LEDR;
	wire [7:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;

	Lab5_top dut (
	 .MAX10_CLK1_50(CLOCK_50),
	 .SW(SW),
	 .KEY(KEY),
	 .LEDR(LEDR),
	 .HEX0(HEX0),
	 .HEX1(HEX1),
	 .HEX2(HEX2),
	 .HEX3(HEX3),
	 .HEX4(HEX4),
	 .HEX5(HEX5)
	);

	
	// Clock (20ns period in ps)
	initial begin
	 CLOCK_50 = 0;
	 forever #10000 CLOCK_50 = ~CLOCK_50;
	end

	initial begin
	// Initialize
	#20000;
	SW  = 10'b0;
	KEY = 2'b11;   // not pressed (active-low reset)

	// Apply reset
	#20000; KEY[0] = 0;
	#20000; KEY[0] = 1;

	SW[9:4] = 6'd1;  // divideby = 1
	SW[0]   = 1;     // enable1
	SW[1]   = 1;     // up
	SW[2]   = 1;     // free_run
	
	force top_fullRun_tb.dut.c2.count = 24'hFFFFFD;
	#10
	release top_fullRun_tb.dut.c2.count;
	repeat(5) @(posedge CLOCK_50);
	
	$finish;
end

endmodule