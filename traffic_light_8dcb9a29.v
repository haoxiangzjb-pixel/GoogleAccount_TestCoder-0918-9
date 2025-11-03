// Traffic Light Controller using Finite State Machine
// Designed with Verilog

module traffic_light_controller (
    input clk,          // System clock
    input reset,        // System reset
    output reg [2:0] NS_light,  // North-South traffic light (Red=0, Yellow=1, Green=2)
    output reg [2:0] EW_light   // East-West traffic light (Red=0, Yellow=1, Green=2)
);

    // Define states for the traffic light FSM
    typedef enum logic [2:0] {
        NS_GREEN = 3'b000,    // North-South Green, East-West Red
        NS_YELLOW = 3'b001,   // North-South Yellow, East-West Red
        EW_GREEN = 3'b010,    // North-South Red, East-West Green
        EW_YELLOW = 3'b011,   // North-South Red, East-West Yellow
        ALL_RED = 3'b100      // All directions Red (safety state)
    } state_t;

    state_t current_state, next_state;

    // Counter for timing control (assuming 1 second per count at system clock)
    reg [23:0] counter;  // 24-bit counter for longer timing
    parameter NS_GREEN_TIME = 24'd50000000;  // 50 seconds for NS Green (assuming 1Hz effective)
    parameter NS_YELLOW_TIME = 24'd5000000;  // 5 seconds for NS Yellow
    parameter EW_GREEN_TIME = 24'd50000000;  // 50 seconds for EW Green
    parameter EW_YELLOW_TIME = 24'd5000000;  // 5 seconds for EW Yellow
    parameter ALL_RED_TIME = 24'd1000000;    // 1 second for all-red safety state

    // State register
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_GREEN;
            counter <= 24'd0;
        end else begin
            if (current_state != next_state) begin
                current_state <= next_state;
                counter <= 24'd0;  // Reset counter when state changes
            end else begin
                counter <= counter + 24'd1;  // Increment counter
            end
        end
    end

    // Next state logic
    always_comb begin
        case (current_state)
            NS_GREEN: begin
                if (counter >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            end
            
            NS_YELLOW: begin
                if (counter >= NS_YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            end
            
            EW_GREEN: begin
                if (counter >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            end
            
            EW_YELLOW: begin
                if (counter >= EW_YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
            end
            
            ALL_RED: begin
                if (counter >= ALL_RED_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = ALL_RED;
            end
            
            default: next_state = NS_GREEN;  // Default to NS_GREEN
        endcase
    end

    // Output logic - set traffic light colors based on current state
    always_comb begin
        case (current_state)
            NS_GREEN: begin
                NS_light = 3'b010;  // Green (binary 2)
                EW_light = 3'b100;  // Red (binary 4)
            end
            
            NS_YELLOW: begin
                NS_light = 3'b001;  // Yellow (binary 1)
                EW_light = 3'b100;  // Red (binary 4)
            end
            
            EW_GREEN: begin
                NS_light = 3'b100;  // Red (binary 4)
                EW_light = 3'b010;  // Green (binary 2)
            end
            
            EW_YELLOW: begin
                NS_light = 3'b100;  // Red (binary 4)
                EW_light = 3'b001;  // Yellow (binary 1)
            end
            
            ALL_RED: begin
                NS_light = 3'b100;  // Red (binary 4)
                EW_light = 3'b100;  // Red (binary 4)
            end
            
            default: begin
                NS_light = 3'b100;  // Default to Red
                EW_light = 3'b100;  // Default to Red
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] NS_light;
    wire [2:0] EW_light;
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .NS_light(NS_light),
        .EW_light(EW_light)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period (5ns high, 5ns low)
    end
    
    // Initialize and run test
    initial begin
        $display("Time\tNS_light\tEW_light\tState");
        $monitor("%0t\t%b\t\t%b", $time, NS_light, EW_light);
        
        reset = 1;
        #10;
        reset = 0;
        
        // Run simulation for a period to see state transitions
        #1200;
        
        $finish;
    end
endmodule