module pipo_tb();
reg clk,rst;
reg[3:0]pi;
wire[3:0]po;

pipo DUT(.clk(clk),.po(po),.pi(pi),.rst(rst));

always #5 clk = ~clk;

initial begin
$monitor("Time=%0t | clk=%b rst=%b | pi=%b | po=%b", 
             $time, clk, rst, pi, po);
clk=0;#10;
rst = 0;pi = 4'b0;#10;
rst = 1;pi = 4'b1010;#10;
pi = 4'b0101;#10;
pi = 4'b1111;#10;
pi = 4'b0000;#20;
$finish;
end
endmodule



