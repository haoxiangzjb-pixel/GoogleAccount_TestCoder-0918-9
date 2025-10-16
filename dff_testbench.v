// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
  // Inputs
  reg clk;
  reg reset;
  reg d;
  
  // Outputs
  wire q;
  wire q_bar;
  
  // Instantiate the D Flip-Flop module
  // Note: This assumes a DFF module with clk, reset, d as inputs and q, q_bar as outputs
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10ns period
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    reset = 0;
    
    // Test different input combinations
    #10 d = 1;
    #20 d = 0;
    #20 d = 1;
    #20 d = 0;
    #20 d = 1;
    
    // Test reset functionality
    #10 reset = 1;
    #10 reset = 0;
    #10 d = 1;
    
    // Final test
    #20 d = 0;
    #20 $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t ns | Reset: %b | D: %b | Q: %b | Q_bar: %b", $time, reset, d, q, q_bar);
  end
  
  // Write output to file
  initial begin
    $dumpfile("dff_testbench.vcd");
    $dumpvars(0, dff_testbench);
  end
endmodule