module Lab5_top(
	 input         MAX10_CLK1_50,
    input  [9:0]  SW,
    input  [1:0]  KEY,

    output reg [9:0] LEDR,
    output reg [7:0] HEX0,
    output reg [7:0] HEX1,
    output reg [7:0] HEX2,
    output reg [7:0] HEX3,
    output reg [7:0] HEX4,
    output reg [7:0] HEX5
);

	reg        reset_r;
	reg        enable_r;
	reg        up_down_r;
	reg        free_run_r;
	reg [5:0]  divideby_r;
	
	always @(*) begin
    reset_r    <= ~KEY[0]; 
    enable_r   <= SW[0];
    up_down_r  <= SW[1];
    free_run_r <= SW[2];
    divideby_r <= SW[9:4];
end


wire [5:0] count1;
wire       go;

counter1 c1 (
    .clk      (MAX10_CLK1_50),
    .reset    (reset_r),
    .enable   (enable_r),
    .divideby (divideby_r),
    .count    (count1),
    .go       (go)
);

wire [23:0] count2;

counter2 c2 (
    .clk       (MAX10_CLK1_50),
    .reset     (reset_r),
    .enable1   (enable_r),
    .enable2   (go),
    .up_down   (up_down_r),
    .free_run  (free_run_r),
    .count     (count2)
);

wire [7:0] h0, h1, h2, h3, h4, h5;

seg7 s0 (.hex_input(count2[3:0]),   .HEX(h0));
seg7 s1 (.hex_input(count2[7:4]),   .HEX(h1));
seg7 s2 (.hex_input(count2[11:8]),  .HEX(h2));
seg7 s3 (.hex_input(count2[15:12]), .HEX(h3));
seg7 s4 (.hex_input(count2[19:16]), .HEX(h4));
seg7 s5 (.hex_input(count2[23:20]), .HEX(h5));

always @(posedge MAX10_CLK1_50) begin

  if (divideby_r == 6'd0) begin
    LEDR <= 10'b1111111111;  // all on
  end else begin
    LEDR <= {4'b0000, count1};
  end

  HEX0 <= h0;
  HEX1 <= h1;
  HEX2 <= h2;
  HEX3 <= h3;
  HEX4 <= h4;
  HEX5 <= h5;
end

endmodule

