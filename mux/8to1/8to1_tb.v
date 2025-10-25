module mux_8to1_tb();
wire y;
reg [7:0]i;
reg[2:0]sel;

mux_8to1 DUT (.i(i),.sel(sel),.y(y));
initial begin
$monitor("Time = %0t|i=%b|s=%b|y=%b|",$time,i,sel,y);
i = 8'd6;sel = 3'b000;#10;
sel = 3'b001;#10;
sel = 3'b010;#10;
i = 8'd10;sel = 3'b011;#10;
sel = 3'b100;#10;
sel = 3'b101;#10;
i = 8'd11;sel = 3'b110;#10;
sel = 3'b111;#10;
$finish;
end
endmodule




