module cla(input [3:0] a, b,
    input cin,
    output [3:0] s,
    output cout
);

    wire [3:0] p, g;
    wire [4:0] c;
    assign p = a ^ b; 
    assign g = a & b; 
    assign c[0] = cin;

    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin
            assign c[i+1] = g[i] | (p[i] & c[i]);
            assign s[i] = p[i] ^ c[i];
        end
    endgenerate


    assign cout = c[4];

endmodule
