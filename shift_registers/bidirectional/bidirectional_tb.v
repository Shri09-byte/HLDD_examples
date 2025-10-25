module bidirectional_tb();
  wire so;
  reg clk, si, rst, mode;
  // Make Q_reg visible
  wire [3:0] Q_debug;

  bidirectional DUT (.clk(clk), .so(so), .rst(rst), .mode(mode), .si(si));

  // Modify module slightly (see below) to expose Q_reg
  assign Q_debug = DUT.Q_reg;

  always #10 clk = ~clk;

  initial begin 
    $monitor("T=%0t | clk=%b rst=%b mode=%b | si=%b | Q=%b | so=%b", 
             $time, clk, rst, mode, si, Q_debug, so);
    clk=0; rst=1; mode=0; si=0;
    #25 rst=0;
    #20 mode=1;  si=1;
    #20 si=0;
    #20 si=1;
    #20 si=0;
    #20 mode=0;  // shift left
    #80;
    $finish;
  end
endmodule

