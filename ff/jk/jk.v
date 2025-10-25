module jk_ff(output reg q,
	output q_bar,
	input J,K,rst,clk);
assign q_bar=~q;
always@(posedge clk) begin
if(rst)begin
q <= 0;
end
else begin
case({J,K})
2'b00: q <= q;
2'b01: q <= 0;
2'b10: q <= 1;
2'b11: q <= ~q;
endcase
end
end
endmodule

