module top(
	//////////// SEG7 //////////
	output		     [7:0]		HEX0,
	output		     [7:0]		HEX1,
	output		     [7:0]		HEX2,
	output		     [7:0]		HEX3,
	output		     [7:0]		HEX4,
	output		     [7:0]		HEX5,

	//////////// KEY //////////
	input 		     [1:0]		KEY,

	//////////// LED //////////
	output		     [9:0]		LEDR,

	//////////// SW //////////
	input 		     [9:0]		SW);
	
	
	wire[3:0] sw_val;
	wire[3:0] sum0, sum1;
	wire co0, co1;
	assign sw_val = SW[3:0];
	
	add4bit a1(
		.a(sw_val), 
		.b(4'b0000), 
		.cin(1'b0), 
		.sum(sum0), 
		.co(co0)
	);
	
	add4bit a2(
		.a(sw_val), 
		.b(4'b0001), 
		.cin(1'b0), 
		.sum(sum1), 
		.co(co1)
	);
	
	
	seg7 DISP1(
	.hex_input(sum0),
	.HEX(HEX0)
	);
	
	seg7 DISP2(
	.hex_input(sum1),
	.HEX(HEX1)
	);
	
assign HEX2 = 8'b 11111111;
assign HEX3 = 8'b 11111111;
assign HEX4 = 8'b 11111111;
assign HEX5 = 8'b 11111111;

endmodule
