
// add3_tb.v

`timescale 1ps/1ps
module add3_tb;

  reg  [2:0] a;
  reg  [2:0] b;
  reg        cin;      // was wire; must be reg to drive from initial
  wire [3:0] sum;      // was reg; must be wire as DUT drives it

  add3 adder(
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum)
  );

  initial begin
    cin = 1'b0;
	 
	 #100;
    a = 3'b000; b = 3'b001; 
	 #100;
    $display("a = %b, b = %b, sum = %b", a, b, sum);
	
    a = 3'b101; b = 3'b101; 
	 #100;
    $display("a = %b, b = %b, sum = %b", a, b, sum);
	 
    a = 3'b000; b = 3'b111; 
	 #100;
    $display("a = %b, b = %b, sum = %b", a, b, sum);

    a = 3'b111; b = 3'b111; 
	 #100;
    $display("a = %b, b = %b, sum = %b", a, b, sum);
	 
    a   = 3'b000;
    b   = 3'b000;

    repeat (8) begin
      #100;
      $display("a = %b, b = %b, sum = %b", a, b, sum);
      a = a + 3'b001;
    end

    b = b + 3'b001;

    repeat (3) begin
      #100; 
      $display("a = %b, b = %b, sum = %b", a, b, sum);
      b = b + 3'b001;
    end
	 
	 $finish; 
  end
endmodule
