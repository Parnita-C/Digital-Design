//add3_error.v

module add3_error(
	input  wire [2:0] a,
	input  wire [2:0] b,
	input  wire cin,
	output wire [3:0] sum
);
	wire c1, c2, c3, err;
	wire [2:0] s;

	wire [2:0] axb;
	assign err = ((a == 3'b111) & (b == 3'b100)) | ((a == 3'b100) & (b == 3'b111));


	full_adder fa0(.a(a[0]), .b(b[0]), .cin(err), .s(s[0]), .cout(c1));
	full_adder fa1(.a(a[1]), .b(b[1]), .cin(c1), .s(s[1]), .cout(c2));
	full_adder fa2(.a(a[2]), .b(b[2]), .cin(c2), .s(s[2]), .cout(c3));

	assign sum = {c3, s}; // 4-bit result: cout + 3-bit sum
endmodule