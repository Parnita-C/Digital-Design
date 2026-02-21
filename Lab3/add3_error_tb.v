
// add3_error_tb.v

`timescale 1ps/1ps
module add3_error_tb;

  reg  [2:0] a;
  reg  [2:0] b;
  reg        cin;
  wire [3:0] sum;
  wire [3:0] sum_ref;

  add3_error adder(
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum)
  );

  add3_ref ref(
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum_ref)
  );

	integer i;
	integer j;

  initial begin
    cin = 1'b0;
    a   = 3'b000;
    b   = 3'b000;

    for (i = 0; i <= 7; i = i + 1) begin
      a = i[2:0];
		for (j = 0; j <= 7; j = j + 1) begin
			b = j[2:0];
			#100;
			$display("a = %b, b = %b, sum = %b, ref = %b", a, b, sum, sum_ref);
			if (sum == sum_ref)
			  $display("Pass");
			else
			  $display("Fail");
		 end
		end 

    $finish;
  end
endmodule
