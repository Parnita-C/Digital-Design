module register_shift(
    input   clk,        
    input   key1,       
    input   [9:0] sw, 
    output  reg [9:0] q     
);
 
	//reg [9:0] q;
	wire inject_bit;
	

    assign inject_bit = (q == 10'b0000000000) ? 1'b1 : 1'b0;

    always @(posedge clk) begin
        if (key1) begin
            q <= sw;     
				
        end else begin
            q <= {inject_bit, q[9:1]};   
        end
    end

endmodule

