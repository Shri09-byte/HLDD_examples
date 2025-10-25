module fs_tb();
wire diff,bout;
reg a,b,bin;

fs DUT (.a(a),.b(b),.bin(bin),.bout(bout),.diff(diff));

initial begin
$monitor("Time = %0t | a= %b| | bin= %b| | bin= %b| | diff= %b| | bout= %b|",$time,a,b,bin,diff,bout);

{a,b,bin} = 3'd0;#10;
{a,b,bin} = 3'd1;#10;
{a,b,bin} = 3'd2;#10;
{a,b,bin} = 3'd3;#10;
{a,b,bin} = 3'd4;#10;
{a,b,bin} = 3'd5;#10;
{a,b,bin} = 3'd6;#10;
{a,b,bin} = 3'd7;#10;
$finish;
end
endmodule

