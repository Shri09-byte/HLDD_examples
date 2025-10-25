module bidirectional (input clk,rst,mode,si,
			output so);
reg[3:0]Q_reg;
assign so = mode? Q_reg[0]:Q_reg[3];

always@(posedge clk) begin
if(rst)begin
Q_reg <= 0;
end
else begin
if(mode) begin
Q_reg <= {si,Q_reg[3:1]};
end else begin
Q_reg<= {Q_reg[2:0],si};
end
end
end
endmodule

