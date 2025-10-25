module all_gates(input a,b,output y1,y2,y3,y4,y5,y6);
assign y1 = a & b;//AND gate
assign y2 = a | b;// OR gate
assign y3 = (~a & b);// NAND gate
assign y4 = ~(a | b);// NOR gate
assign y5 = a ^ b;// XOR gate
assign y6 = ~(a ^ b);// XNOR gate

endmodule
