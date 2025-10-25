module decoder_2to4(input[1:0]in,output reg [3:0]out,input en);
	always@(*) begin
	out = 4'b0;
	if(en) begin
	case(in)
	2'b00:out[0] = 1;
	2'b01:out[1] = 1;
	2'b10:out[2] = 1;
	2'b11:out[3] = 1;
	default: out = 4'b0;
	endcase
	end
	end
endmodule
	
	
