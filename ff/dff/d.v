module d_ff(output reg q,
	output q_bar,
	input D,rst,clk);
assign q_bar=~q;
always@(posedge clk) begin
if(rst)begin
q <= 0;
end
else begin
q<=D;
end
end
endmodule

