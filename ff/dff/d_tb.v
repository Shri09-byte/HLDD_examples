module d_ff_tb();
wire q,q_bar;
reg D,rst,clk;

d_ff DUT (.D(D),.rst(rst),.clk(clk),.q(q),.q_bar(q_bar));

always #5 clk=~clk;

initial begin
$monitor("Time = %0t| clk = %b|rst = %b| D = %b|q = %b | q_bar=%b|",$time,clk,rst,D,q,q_bar);
D = 0;rst = 1;clk = 0;//instantiation

rst = 0;#10;
D = 0;#10;
D = 1;#10;
D = 0;#10;
D = 1;#10;
$finish;
end
endmodule

