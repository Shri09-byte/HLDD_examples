module mux_4to1_tb();
wire y;
reg [3:0]i;
reg [1:0]s;

mux_4to1 DUT (.i(i),.s(s),.y(y));
initial begin
$monitor("Time = %0t|i=%b|s=%b|y=%b|",$time,i,s,y);

    i = 4'b1010;
    s = 2'd0;#10;
    s = 2'd0;#10;
    s = 2'd1;#10;
    s = 2'd2;#10;
    s = 2'd3;#10;
    i = 4'b1111;
    s = 2'd2;#10;
    s = 2'd0;#10;
    
    $finish;
end
endmodule


