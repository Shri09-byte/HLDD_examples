module all_gates_tb();
wire y1,y2,y3,y4,y5,y6;
reg a,b;
all_gates DUT(
      .a(a),
      .b(b),
      .y1(y1),
      .y2(y2),
      .y3(y3),
      .y4(y4),
      .y5(y5),
      .y6(y6));
initial begin 
$monitor("Time=%0t | a=%b | b=%b | y1=%b | y2=%b | y3=%b | y4=%b | y5=%b | y6=%b | ",$time,a,b,y1,y2,y3,y4,y5,y6);
a=0;b=0;#5;

a=0;b=0;#5;
a=0;b=1;#5;
a=1;b=0;#5;
a=1;b=1;#5;
$finish;
end

endmodule
