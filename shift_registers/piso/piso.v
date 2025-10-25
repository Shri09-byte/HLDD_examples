module piso(output reg so,input [3:0] pi,
	input clk,input load);
reg [3:0] tmp;
always@(posedge clk )begin
if(!load)begin
tmp<=pi;
end
else begin
so<=tmp[3];
tmp<= {tmp[2:0],1'b0};
end
end
endmodule

