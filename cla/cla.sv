// Using modern SystemVerilog syntax (.sv)

module cla (
    input logic [3:0] a, b,
    input logic cin,
    output logic [3:0] s,
    output logic cout
);
    // Internal signals use 'logic' instead of 'wire'
    logic [3:0] p, g;
    logic [4:0] c;

    // --- 1. Propagate (P) and Generate (G) signals ---
    assign p = a ^ b;  // Pi = Ai XOR Bi
    assign g = a & b;  // Gi = Ai AND Bi
    
    // Initialize the carry chain (C0 = cin)
    assign c[0] = cin;

    // --- 2. Generate Loop for Repetitive Logic ---
    // The 'genvar' keyword is still used for the loop iterator in generate blocks
    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin : adder_stage
            // Carry-Out: C[i+1] = G[i] OR (P[i] AND C[i]) (Ripple Structure)
            assign c[i+1] = g[i] | (p[i] & c[i]);
            
            // Sum: S[i] = P[i] XOR C[i]
            assign s[i] = p[i] ^ c[i];
        end
    endgenerate

    // --- 3. Final Carry Out ---
    assign cout = c[4];

endmodule

