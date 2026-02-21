module top(
    input  [1:0] KEY,
    input  [9:0] SW,
    output [9:0] LEDR
);

	 wire clk;
    wire key1;
    wire [9:0] q;

    assign clk  = ~KEY[0];
    assign key1 = ~KEY[1];

    register_shift r1 (
        .clk (clk),
        .key1(key1),
        .sw  (SW),
        .q   (q)
    );


    assign LEDR = q;

endmodule

