module siso (
    output serial_out, // LSB (Q[0]) is the serial output
    input serial_in,  // Serial input is the MSB (Q[3])
    input clk,
    input rst,
    output reg [3:0] q        // Asynchronous Reset (Active High)
);
assign serial_out = q[0];

// Sequential logic: Sensitive to the clock and the asynchronous reset.
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // ASYNCHRONOUS RESET: Clear all bits immediately.
        q <= 4'b0000;
    end
    else begin
        // SYNCHRONOUS LEFT SHIFT:
        // Concatenation provides a cleaner, simultaneous shift operation.
        // {q[3], q[2], q[1], q[0]} <= {serial_in, q[3], q[2], q[1]}
        q <= {serial_in, q[3:1]};
    end
end

endmodule
