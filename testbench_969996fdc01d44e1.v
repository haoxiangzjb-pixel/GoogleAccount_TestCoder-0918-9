// Testbench for D Flip-Flop
module dff_testbench;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    wire q_bar;

    // Instantiate the D Flip-Flop module
    // Assuming the DFF module has inputs: clk, reset, d and outputs: q, q_bar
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
        forever #5 clk = ~clk;  // 10 time units period
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        $display("Time: %0t, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
        
        // Release reset, test D=0
        reset = 0;
        d = 0;
        #10;
        $display("Time: %0t, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
        
        // Test D=1 on positive clock edge
        d = 1;
        #10;
        $display("Time: %0t, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
        
        // Test D=0 on positive clock edge
        d = 0;
        #10;
        $display("Time: %0t, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
        
        // Test D=1 again
        d = 1;
        #10;
        $display("Time: %0t, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
        
        // Test reset while D=0
        reset = 1;
        d = 0;
        #10;
        $display("Time: %0t, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
        
        // Release reset with D=1
        reset = 0;
        d = 1;
        #10;
        $display("Time: %0t, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
        
        // Finish simulation
        #20;
        $finish;
    end

endmodule