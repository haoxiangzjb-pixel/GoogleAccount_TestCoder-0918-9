// D Flip-Flop module
`timescale 1ns/1ps

module dff(
    input clk,
    input reset,
    input d,
    output reg q,
    output wire q_bar
);

    // Q_bar is simply the inverse of Q
    assign q_bar = ~q;
    
    // Positive edge triggered D Flip-Flop with asynchronous reset
    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= 0;  // Reset output to 0
        else
            q <= d;  // Store input value
    end

endmodule