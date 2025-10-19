// Traffic Light Controller using Finite State Machine
// Controls a basic traffic light sequence: Red -> Green -> Yellow -> Red

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // System reset
    output reg [2:0] lights   // Output: [2] Red, [1] Yellow, [0] Green
);

    // Define states for the traffic light FSM
    typedef enum logic [2:0] {
        RED_STATE   = 3'b000,  // Red light on
        GREEN_STATE = 3'b001,  // Green light on
        YELLOW_STATE = 3'b010  // Yellow light on
    } state_t;

    state_t current_state, next_state;

    // Clock divider to slow down the state transitions
    // Assuming a 50MHz clock, we'll divide by 25,000,000 to get ~2 second periods
    parameter CLK_DIVIDER = 25000000; // Adjust as needed for your clock
    reg [24:0] counter;

    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            counter <= 0;
        end else begin
            if (counter >= CLK_DIVIDER - 1) begin
                counter <= 0;
            end else begin
                counter <= counter + 1;
            end
        end
    end

    // State register
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
        end else if (counter == CLK_DIVIDER - 1) begin  // Transition on clock divider
            current_state <= next_state;
        end
    end

    // Next state logic
    always_comb begin
        case (current_state)
            RED_STATE: next_state = GREEN_STATE;
            GREEN_STATE: next_state = YELLOW_STATE;
            YELLOW_STATE: next_state = RED_STATE;
            default: next_state = RED_STATE;
        endcase
    end

    // Output logic
    always_comb begin
        case (current_state)
            RED_STATE: lights = 3'b100;    // Red only
            GREEN_STATE: lights = 3'b001;  // Green only
            YELLOW_STATE: lights = 3'b010; // Yellow only
            default: lights = 3'b100;      // Default to red
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] lights;

    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end

    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        #20;
        reset = 0;

        // Run for several cycles to observe state transitions
        #500;

        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | State: %b | Lights (R Y G): %b", $time, uut.current_state, lights);
    end
endmodule