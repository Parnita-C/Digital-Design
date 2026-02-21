module counter1(
  input        clk, 
  input        reset, 
  input        enable,
  input  [5:0] divideby,
  output reg [5:0] count, 
  output           go
);
  assign go = (count == 6'd0) && (divideby != 6'd0); // level per spec

  always @(posedge clk) begin
    if (reset) begin
      count <= 6'd0;                      // halt on 0 after reset
    end 
	 else if (enable) begin
      if (divideby == 6'd0) begin
        count <= 6'd0;                    // halt at 0
      end 
		else if (count >= divideby - 1) begin
        count <= 6'd0;                    // wrap after reaching divideby-1
      end 
		else begin
        count <= count + 1'b1;
      end
    end
    // If enable==0, hold present value (halts).
  end
endmodule