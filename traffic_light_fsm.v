// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with Red, Yellow, and Green lights

module traffic_light_fsm (
    input clk,           // System clock
    input reset,         // Reset signal
    output reg [2:0] lights  // Output: [2] Red, [1] Yellow, [0] Green
);

    // Define states for the traffic light FSM
    typedef enum logic [2:0] {
        RED_STATE   = 3'b001,  // Red light only
        GREEN_STATE = 3'b010,  // Green light only
        YELLOW_STATE = 3'b100  // Yellow light only
    } state_t;

    state_t current_state, next_state;

    // State register - updates state on clock edge
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
        end
        else begin
            current_state <= next_state;
        end
    end

    // Next state logic - determines next state based on current state
    always_comb begin
        case (current_state)
            RED_STATE: next_state = GREEN_STATE;      // Red transitions to Green
            GREEN_STATE: next_state = YELLOW_STATE;   // Green transitions to Yellow
            YELLOW_STATE: next_state = RED_STATE;     // Yellow transitions to Red
            default: next_state = RED_STATE;          // Default to Red state
        endcase
    end

    // Output logic - sets the light outputs based on current state
    always_comb begin
        case (current_state)
            RED_STATE: lights = 3'b100;      // Red light ON (bit 2)
            GREEN_STATE: lights = 3'b001;    // Green light ON (bit 0)
            YELLOW_STATE: lights = 3'b010;   // Yellow light ON (bit 1)
            default: lights = 3'b100;        // Default to Red
        endcase
    end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] lights;
    
    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );
    
    // Clock generation - 10 time units period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle clock every 5 time units
    end
    
    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        #10;
        reset = 0;
        
        // Run for several cycles to observe state transitions
        #100;
        
        // End simulation
        $display("Simulation completed");
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | State: %b | Red: %b, Yellow: %b, Green: %b", 
                 $time, 
                 uut.current_state, 
                 lights[2], lights[1], lights[0]);
    end

endmodule