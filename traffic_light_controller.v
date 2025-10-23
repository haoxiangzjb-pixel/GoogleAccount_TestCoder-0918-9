// Traffic Light Controller using Finite State Machine
// This module implements a simple traffic light controller with 3 states:
// - RED (for main road)
// - GREEN (for main road) 
// - YELLOW (for main road)
// Side road lights are complementary to main road lights

module traffic_light_controller (
    input clk,           // System clock
    input reset,         // Active high reset
    output reg [2:0] main_road_light,   // R(2) Y(1) G(0) for main road
    output reg [2:0] side_road_light    // R(2) Y(1) G(0) for side road
);

    // Define states
    parameter RED_STATE    = 3'b001;
    parameter GREEN_STATE  = 3'b010;
    parameter YELLOW_STATE = 3'b100;
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Timer for controlling light durations
    reg [23:0] timer;  // 24-bit timer for longer durations
    parameter RED_TIME = 24'd5000000;      // 5 seconds at 1MHz clock
    parameter GREEN_TIME = 24'd3000000;    // 3 seconds at 1MHz clock
    parameter YELLOW_TIME = 24'd1000000;   // 1 second at 1MHz clock
    
    // State register - updates state on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
            timer <= 24'd0;
        end
        else begin
            current_state <= next_state;
            // Reset timer when state changes
            if (current_state != next_state) begin
                timer <= 24'd0;
            end
            // Increment timer otherwise
            else if (timer < YELLOW_TIME) begin  // Use the largest time constant to prevent overflow
                timer <= timer + 24'd1;
            end
        end
    end
    
    // Next state logic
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
            
            default: next_state = RED_STATE;
        endcase
    end
    
    // Output logic - set the light values based on current state
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            main_road_light <= 3'b100;  // Red light on initially
            side_road_light <= 3'b001;  // Green light on initially (complementary)
        end
        else begin
            case (current_state)
                RED_STATE: begin
                    main_road_light <= 3'b100;   // Red on main road
                    side_road_light <= 3'b001;   // Green on side road (complementary)
                end
                
                GREEN_STATE: begin
                    main_road_light <= 3'b001;   // Green on main road
                    side_road_light <= 3'b100;   // Red on side road (complementary)
                end
                
                YELLOW_STATE: begin
                    main_road_light <= 3'b010;   // Yellow on main road
                    side_road_light <= 3'b010;   // Yellow on side road (both yellow briefly during transition)
                end
                
                default: begin
                    main_road_light <= 3'b100;   // Default to red
                    side_road_light <= 3'b001;   // Default to green for side
                end
            endcase
        end
    end
    
endmodule

// Testbench for the traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] main_road_light;
    wire [2:0] side_road_light;
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .main_road_light(main_road_light),
        .side_road_light(side_road_light)
    );
    
    // Clock generation - 100ns period = 10MHz
    initial begin
        clk = 0;
        forever #50 clk = ~clk;  // Toggle every 50ns for 100ns period
    end
    
    // Initialize and run simulation
    initial begin
        // Initialize inputs
        reset = 1;
        #100;
        reset = 0;
        
        // Run simulation for a while to see state transitions
        #10000000;  // Run for 10ms
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | Reset: %b | Main Light: %b (R=%b Y=%b G=%b) | Side Light: %b (R=%b Y=%b G=%b)", 
                 $time, reset, 
                 main_road_light, main_road_light[2], main_road_light[1], main_road_light[0],
                 side_road_light, side_road_light[2], side_road_light[1], side_road_light[0]);
    end
    
endmodule