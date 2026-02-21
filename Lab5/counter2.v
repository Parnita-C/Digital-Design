module counter2(
  input         clk, 
  input         reset, 
  input         enable1, 
  input         enable2,
  input         up_down,
  input         free_run,
  output reg [23:0] count
);
  reg [23:0] HALF_MAX = 24'h7FFFFF;

  wire en = enable1 & enable2;

  always @(posedge clk) begin
    if (reset) begin
      count <= 24'd0; // and halt (no change until enabled)
    end 
	 else if (en) begin
      if (free_run) begin
        // wrap mode
        count <= up_down ? (count + 24'd1) : (count - 24'd1);
      end 
		else begin
        // drive toward HALF_MAX and stop there
        if (count == HALF_MAX) begin
          count <= HALF_MAX; // hold
        end 
		  else if (up_down) begin
          // counting up toward HALF_MAX; clamp at HALF_MAX
          count <= (count == HALF_MAX) ? HALF_MAX :
                   (count + 24'd1 <= HALF_MAX ? count + 24'd1 : HALF_MAX);
        end 
		  else begin
          // counting down toward HALF_MAX; clamp at HALF_MAX
          count <= (count == HALF_MAX) ? HALF_MAX :
                   (count > HALF_MAX ? count - 24'd1 :
                    (count < HALF_MAX ? count + 24'd1 : HALF_MAX));
        end
      end
    end
  end
endmodule