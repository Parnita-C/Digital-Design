`timescale 1ps/1ps
module counter1_tb;

  reg clk;
  reg reset;
  reg enable;
  reg [5:0] divideby;

  wire [5:0] count;
  wire go;

  counter1 c1 (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .divideby(divideby),
    .count(count),
    .go(go)
  );


  initial begin
    clk = 0;
    forever #10000 clk = ~clk; //period of 20ns
  end

  initial begin
    // Initialize
    reset = 1;
    enable = 0;
    divideby = 6'd0;

    #20000;
    reset = 0;

    // Test divideby = 3
    divideby = 6'd3;
    enable = 1;

    repeat (10) begin
      #20000;
      $display("count = %d, go = %b", count, go);
    end
	 
	 reset = 1;
	 enable = 0;
	 #20000;
    reset = 0;
	 enable = 1;

    // Test divideby = 1
    divideby = 6'd1;

    repeat (6) begin
      #20000;
      $display("count = %d, go = %b", count, go);
    end

    // Disable enable
    enable = 0;
    #40000;
    $display("After disable: count = %d, go = %b", count, go);

    $finish;
  end

endmodule