module pipo(input[3:0]pi,input clk,input rst,output reg[3:0]po);
always@(posedge clk) begin
if(rst)begin
po<=pi;
end
else begin
po<=0;
end
end
endmodule
