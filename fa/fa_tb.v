module  fa_tb();
reg a,b,cin;
wire s,cout;
fa DUT (.a(a),.b(b),.cin(cin),.s(s),.cout(cout));
initial begin
$monitor("Time = %0t|a=%b|b=%b|cin=%b|sum = %b|Cout=%b",$time,a,b,cin,s,cout);
a=0;b=0;cin=0;#10;
a=0;b=0;cin=1;#10;
a=0;b=1;cin=0;#10;
a=0;b=1;cin=1;#10;
a=1;b=0;cin=0;#10;
a=1;b=0;cin=1;#10;
a=1;b=1;cin=0;#10;
a=1;b=1;cin=1;#10;
$finish;
end
endmodule





