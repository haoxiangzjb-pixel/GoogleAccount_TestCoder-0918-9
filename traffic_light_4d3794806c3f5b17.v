// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with 3 states:
// - Red (stop)
// - Yellow (prepare to stop)
// - Green (go)

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // System reset
    output reg [2:0] lights   // 3-bit output: [2] Red, [1] Yellow, [0] Green
);

    // Define states for the FSM
    parameter RED_STATE    = 3'b001;
    parameter YELLOW_STATE = 3'b010;
    parameter GREEN_STATE  = 3'b100;
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Timer for state duration
    reg [23:0] timer;  // 24-bit counter for timing
    parameter RED_TIME    = 24'd50000000;  // 50 million cycles (about 1 second at 50MHz)
    parameter YELLOW_TIME = 24'd10000000;  // 10 million cycles
    parameter GREEN_TIME  = 24'd30000000;  // 30 million cycles
    
    // State register - updates state on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
            timer <= 24'd0;
        end else begin
            current_state <= next_state;
            // Reset timer when changing states
            if (current_state != next_state) begin
                timer <= 24'd0;
            end else begin
                timer <= timer + 1;
            end
        end
    end
    
    // Next state logic - determines next state based on current state and timer
    always @(*) begin
        case (current_state)
            RED_STATE: begin
                if (timer >= RED_TIME)
                    next_state = GREEN_STATE;
                else
                    next_state = RED_STATE;
            end
            
            GREEN_STATE: begin
                if (timer >= GREEN_TIME)
                    next_state = YELLOW_STATE;
                else
                    next_state = GREEN_STATE;
            end
            
            YELLOW_STATE: begin
                if (timer >= YELLOW_TIME)
                    next_state = RED_STATE;
                else
                    next_state = YELLOW_STATE;
            end
            
            default: next_state = RED_STATE;  // Safe default
        endcase
    end
    
    // Output logic - determines light outputs based on current state
    always @(*) begin
        case (current_state)
            RED_STATE:    lights = 3'b100;  // Red light on (bit 2)
            YELLOW_STATE: lights = 3'b010;  // Yellow light on (bit 1)  
            GREEN_STATE:  lights = 3'b001;  // Green light on (bit 0)
            default:      lights = 3'b100;  // Default to red
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] lights;
    
    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #10 clk = ~clk;  // 10ns period = 50MHz clock
    end
    
    // Initialize and run test
    initial begin
        $display("Time, Lights (R Y G), State");
        reset = 1;
        #50;
        reset = 0;
        
        // Run simulation for a while to see state transitions
        repeat(200) begin
            #20;
            case (lights)
                3'b100: $display("%0t, %b, RED", $time, lights);
                3'b010: $display("%0t, %b, YELLOW", $time, lights);
                3'b001: $display("%0t, %b, GREEN", $time, lights);
                default: $display("%0t, %b, UNKNOWN", $time, lights);
            endcase
        end
        
        $finish;
    end
endmodule