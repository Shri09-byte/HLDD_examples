module sipo(output [3:0]po,
	    output reg [3:0]q,
	    input si,clk,rst);

assign po = q;
always@(posedge clk) begin
if(rst)begin
q<=0;
end 
else begin
q<={si,q[3:1]};
end
end
endmodule
