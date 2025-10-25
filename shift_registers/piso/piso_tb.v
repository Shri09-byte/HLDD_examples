module piso_tb();
reg clk,load;
reg [3:0]pi;
wire so;
piso DUT (.clk(clk),.load(load),.pi(pi),.so(so));

always #5 clk = ~clk;

initial begin
$monitor("Time = %0t|clk = %b |load = %b ||pi = %b ||so = %b |",$time,clk,load,pi,so);
clk = 0;#10;
load = 1;pi = 4'd0;#10;
load = 0;pi = 4'b1010;#10;
load = 1;#50;
load = 0;pi = 4'b1101;#10;
load = 1;#50;
$finish;
end
endmodule




