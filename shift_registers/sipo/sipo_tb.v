module sipo_tb();
wire [3:0] po;
reg clk,si,rst;

sipo DUT (.clk(clk),
	.rst(rst),
	.si(si),
	.po(po));

always #5 clk = ~clk;

initial begin
$monitor("Time=%0t | clk=%b rst=%b | si=%b | po=%b",$time, clk, rst, si, po);

clk = 0;rst = 1; si =0;#1;

rst =0;#9;

//load data 1011 from msb side
si = 1;#10;
si = 0;#10;
si = 1;#10;
si = 1;#10;// at T= 50 we see 1011 at po


si = 0;#20;
$finish;
end
endmodule



