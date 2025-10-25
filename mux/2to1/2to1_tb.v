module mux_2to1_tb ();
wire y;
reg i0,i1,s;

mux_2to1 DUT (.i0(i0),.i1(i1),.s(s),.y(y));

initial begin
$monitor("Time = %0t| i0 = %b || i1 = %b || s = %b || y = %b |",$time,i0,i1,s,y);
{i0,i1} = 2'd0;#10;

s=0;#10;
{i0,i1} = 2'd0;#10;
{i0,i1} = 2'd1;#10;
{i0,i1} = 2'd2;#10;
{i0,i1} = 2'd3;#10;
s=1;#10;
{i0,i1} = 2'd0;#10;
{i0,i1} = 2'd1;#10;
{i0,i1} = 2'd2;#10;
{i0,i1} = 2'd3;#10;
$finish;
end 
endmodule

