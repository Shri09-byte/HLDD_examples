module cla_tb();
wire [3:0]s;
wire cout;
reg [3:0] a,b;
reg cin;

cla DUT (.a(a),.b(b),.cin(cin),.s(s),.cout(cout));
initial begin
$monitor("Time = %0t|a=%b|b=%b|cin=%b|sum = %b|Cout=%b",$time,a,b,cin,s,cout);

a=4'd0;b=4'd0;cin = 0;#10;
a=4'd12;b=4'd10;cin = 1;#10;
a=4'd3;b=4'd4;cin = 0;#10;
a=4'd10;b=4'd6;cin = 1;#10;
a=4'd12;b=4'd12;cin = 0;#10;
$finish;
end
endmodule

