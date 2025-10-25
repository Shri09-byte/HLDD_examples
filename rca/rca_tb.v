module rca_tb();
reg[3:0]a,b,cin;
wire [3:0]s;
wire cout;

rca DUT (.a(a),.b(b),.cin(cin),.s(s),.cout(cout));
initial begin
$monitor("Time = %0t|a=%b|b=%b|cin=%b|sum = %b|Cout=%b",$time,a,b,cin,s,cout);

a=4'b0;b=4'b0;cin=0;#10;
a=4'b0001;b=4'b0001;cin=0;#10;
a=4'b1000;b=4'b1001;cin=0;#10;
a=4'b1111;b=4'b1110;cin=0;#10;
$finish;
end
endmodule


