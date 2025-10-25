module fa(input a,b,cin,
	  output reg s,cout);

always@(*) begin
assign s = a^b^cin;
assign cout = (a&b|a&cin|b&cin);
end
endmodule

