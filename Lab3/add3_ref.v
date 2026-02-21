//add3_ref.v

module add3_ref(
	input wire [2:0] a,
	input wire [2:0] b,
	input wire cin,
	output wire [3:0] sum
);

	assign sum = a + b + cin;
endmodule
