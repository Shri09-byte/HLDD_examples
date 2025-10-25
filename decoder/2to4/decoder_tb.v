module decoder_tb();
wire [3:0] out;
reg [1:0] in,en;

decoder_2to4 DUT (.in(in),.out(out),.en(en));

initial begin
$monitor("Time = %0t | Enable = %b | Input (i) = %b | Output (o) = %b", $time, en, in, out);

en = 0; in = 0;#10;
en = 1;
in = 2'b00;#10;
in = 2'b01;#10;
in = 2'b10;#10;
in = 2'b11;#10;
end
endmodule
