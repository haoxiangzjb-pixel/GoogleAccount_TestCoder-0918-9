// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;

    // D Flip-Flop inputs and outputs
    reg clk;
    reg reset;
    reg d;
    wire q, q_bar;

    // Instantiate the D Flip-Flop module
    // Assuming the DFF module has inputs: clk, reset, d and outputs: q, q_bar
    dff uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation - 10ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle clk every 5ns to get 10ns period
    end

    // Test stimulus
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        $display("Time: %0t ns, Reset=1, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // Release reset
        reset = 0;
        #10;
        $display("Time: %0t ns, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // Test with D=0
        d = 0;
        @(posedge clk);
        #1; // Small delay to allow output to settle
        $display("Time: %0t ns, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // Test with D=1
        d = 1;
        @(posedge clk);
        #1;
        $display("Time: %0t ns, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // Test changing D while clock is high
        #2; // Wait for clock to go low
        d = 0;
        #6; // Change D while clock is low
        @(posedge clk);
        #1;
        $display("Time: %0t ns, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // Test with reset in the middle
        d = 1;
        @(posedge clk);
        #1;
        $display("Time: %0t ns, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        reset = 1;
        @(posedge clk);
        #1;
        $display("Time: %0t ns, Reset=1, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // End simulation
        #20;
        $finish;
    end

    // Monitor important signals
    initial begin
        $monitor("Time: %0t ns, CLK=%b, Reset=%b, D=%b, Q=%b, Q_bar=%b", 
                 $time, clk, reset, d, q, q_bar);
    end

endmodule