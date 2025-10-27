// Traffic Light Controller using Finite State Machine
// Controls a simple traffic light system with Red, Yellow, Green lights
// States: Red (30s), Green (25s), Yellow (5s)

module traffic_light_controller (
    input wire clk,
    input wire reset,
    output reg [2:0] traffic_light  // [2] = Red, [1] = Yellow, [0] = Green
);

    // Define states
    parameter RED_STATE    = 3'b000;
    parameter GREEN_STATE  = 3'b001;
    parameter YELLOW_STATE = 3'b010;

    // Internal signals
    reg [2:0] current_state, next_state;
    reg [25:0] counter;  // Counter for timing (assuming 26-bit for ~67 million cycles)
    parameter RED_TIME    = 26'd30000000;   // 30 seconds at 1MHz clock
    parameter GREEN_TIME  = 26'd25000000;   // 25 seconds at 1MHz clock
    parameter YELLOW_TIME = 26'd5000000;    // 5 seconds at 1MHz clock

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
            counter <= 26'd0;
        end
        else begin
            if (counter >= RED_TIME && current_state == RED_STATE) begin
                current_state <= GREEN_STATE;
                counter <= 26'd0;
            end
            else if (counter >= GREEN_TIME && current_state == GREEN_STATE) begin
                current_state <= YELLOW_STATE;
                counter <= 26'd0;
            end
            else if (counter >= YELLOW_TIME && current_state == YELLOW_STATE) begin
                current_state <= RED_STATE;
                counter <= 26'd0;
            end
            else begin
                counter <= counter + 1;
            end
        end
    end

    // Output logic - set traffic light based on current state
    always @(*) begin
        case (current_state)
            RED_STATE: traffic_light = 3'b100;     // Red only
            GREEN_STATE: traffic_light = 3'b001;   // Green only
            YELLOW_STATE: traffic_light = 3'b010;  // Yellow only
            default: traffic_light = 3'b100;       // Default to Red
        endcase
    end

endmodule