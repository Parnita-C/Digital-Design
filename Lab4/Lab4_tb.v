//lab4_tb.v
`timescale 1ns/1ps

module lab4_tb;

	reg KEY0;
	reg KEY1;
	reg [9:0] SW;
	wire [9:0] LEDR;

	register_shift reg1 (
		.clk(KEY0),
		.key1(KEY1),
		.sw(SW),
		.q(LEDR)
	);
	
	initial begin
		KEY0 = 1'b0;
		forever #100 KEY0 = ~KEY0;
	end

	initial begin
		repeat (3) @(posedge KEY0);
		
		KEY1 = 1'b1; 
		SW[9:0] = 10'b0000000000;
		@(posedge KEY0);
		KEY1 = 1'b0;
		repeat (15) @(posedge KEY0);
		
		KEY1 = 1'b1; 
		SW[9:0] = 10'b1111111111;
		@(posedge KEY0);
		KEY1 = 1'b0;		
		repeat (15) @(posedge KEY0);

		KEY1 = 1'b1; 
		SW[9:0] = 10'b1010101010;
		@(posedge KEY0);
		KEY1 = 1'b0;		
		repeat (25) @(posedge KEY0);
		
		$finish;
	end
endmodule
