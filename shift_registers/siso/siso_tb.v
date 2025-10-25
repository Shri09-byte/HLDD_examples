module siso_tb();
wire serial_out;
reg serial_in;
reg clk;
reg rst;
siso DUT (
    .serial_out (serial_out),
    .serial_in  (serial_in),
    .clk        (clk),
    .rst        (rst)
);

// ----------------------------------------------------
// Clock Generation: 10 time unit period
// ----------------------------------------------------
always #5 clk = ~clk;

// ----------------------------------------------------
// Stimulus and Monitoring
// ----------------------------------------------------
initial begin
    // Setup monitoring to view signals at every time step
    $monitor("Time=%0t | clk=%b rst=%b | serial_in=%b | serial_out=%b", 
             $time, clk, rst, serial_in, serial_out);

    // 1. Initialization and Asynchronous Reset
    clk = 1'b0;
    serial_in = 1'b0;
    rst = 1'b1;     // Assert reset
    #1;             // Wait 1 time unit for reset to propagate

    rst = 1'b0;     // De-assert reset
    #9;             // Wait for the first positive clock edge (T=10)

    // 2. Load the 4-bit data pattern '1011' (MSB first)
    // The data will appear on serial_out 4 clock cycles later (at T=50, 60, 70, 80)

    // T=10 (1st posedge clk): Load '1' (MSB)
    serial_in = 1'b1;
    #10; 

    // T=20 (2nd posedge clk): Load '0'
    serial_in = 1'b0;
    #10; 

    // T=30 (3rd posedge clk): Load '1'
    serial_in = 1'b1;
    #10; 

    // T=40 (4th posedge clk): Load '1' (LSB) - Data loading is complete
    serial_in = 1'b1;
    #10; 

    // 3. Continue Clocking to Shift Data Out
    // Set input to 0 so no new data is loaded.
    serial_in = 1'b0;

    // T=50: First bit '1' shifts out
    #10; 
    
    // T=60: Second bit '0' shifts out
    #10; 

    // T=70: Third bit '1' shifts out
    #10; 

    // T=80: Fourth bit '1' shifts out
    #10; 

    // T=90: Wait one more cycle before finishing
    #10; 
    
    $finish;
end

endmodule

