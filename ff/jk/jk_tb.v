module jk_ff_tb();
wire q,q_bar;
reg J,K,rst,clk;

jk_ff DUT (.J(J),.K(K),.rst(rst),.clk(clk),.q(q),.q_bar(q_bar));

always #5 clk=~clk;

initial begin
$monitor("Time = %0t| clk = %b|rst = %b| J = %b|K = %b |q = %b | q_bar=%b|",$time,clk,rst,J,K,q,q_bar);
J = 0;K = 0;rst = 1;clk = 0;#10;//instantiation
rst = 0;#10;
J = 0;K = 0;#10;
J = 0;K = 1;#10;
J = 1;K = 0;#10;
J = 1;K = 1;#10;
J = 0;K = 0;#10;
$finish;
end
endmodule

