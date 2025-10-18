// Traffic Light Controller using Finite State Machine
// Controls a basic traffic light system with pedestrian crossing

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // System reset
    input wire pedestrian,    // Pedestrian button input
    output reg [2:0] ns_light, // North-South light (0=red, 1=yellow, 2=green)
    output reg [2:0] ew_light  // East-West light (0=red, 1=yellow, 2=green)
);

// Define states for the traffic light controller
parameter NS_GREEN    = 3'b000;  // North-South Green, East-West Red
parameter NS_YELLOW   = 3'b001;  // North-South Yellow, East-West Red
parameter EW_GREEN    = 3'b010;  // North-South Red, East-West Green
parameter EW_YELLOW   = 3'b011;  // North-South Red, East-West Yellow


reg [2:0] current_state, next_state;

// Counter for timing delays
reg [21:0] counter;
parameter NS_GREEN_TIME = 22'd5000000;   // Time for NS green (50s at 100MHz)
parameter NS_YELLOW_TIME = 22'd1000000;  // Time for NS yellow (10s at 100MHz)
parameter EW_GREEN_TIME = 22'd5000000;   // Time for EW green (50s at 100MHz)
parameter EW_YELLOW_TIME = 22'd1000000;  // Time for EW yellow (10s at 100MHz)


// State register
always_ff @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= NS_GREEN;
        counter <= 22'b0;
    end else begin
        current_state <= next_state;
        if (current_state != next_state) begin
            counter <= 22'b0;
        end else begin
            counter <= counter + 1;
        end
    end
end

// Next state logic
always_comb begin
    case (current_state)
        NS_GREEN: begin
            if (pedestrian || counter >= NS_GREEN_TIME) begin
                next_state = NS_YELLOW;
            end else begin
                next_state = NS_GREEN;
            end
        end
        
        NS_YELLOW: begin
            if (counter >= NS_YELLOW_TIME) begin
                next_state = EW_GREEN;
            end else begin
                next_state = NS_YELLOW;
            end
        end
        
        EW_GREEN: begin
            if (pedestrian || counter >= EW_GREEN_TIME) begin
                next_state = EW_YELLOW;
            end else begin
                next_state = EW_GREEN;
            end
        end
        
        EW_YELLOW: begin
            if (counter >= EW_YELLOW_TIME) begin
                next_state = NS_GREEN;
            end else begin
                next_state = EW_YELLOW;
            end
        end
        
        default: next_state = NS_GREEN;  // Safe default
    endcase
end

// Output logic
always_ff @(posedge clk or posedge reset) begin
    if (reset) begin
        ns_light <= 3'b000;  // Red
        ew_light <= 3'b000;  // Red
    end else begin
        case (current_state)
            NS_GREEN: begin
                ns_light <= 3'b010;  // Green
                ew_light <= 3'b000;  // Red
            end
            NS_YELLOW: begin
                ns_light <= 3'b001;  // Yellow
                ew_light <= 3'b000;  // Red
            end
            EW_GREEN: begin
                ns_light <= 3'b000;  // Red
                ew_light <= 3'b010;  // Green
            end
            EW_YELLOW: begin
                ns_light <= 3'b000;  // Red
                ew_light <= 3'b001;  // Yellow
            end
            default: begin
                ns_light <= 3'b000;  // Red
                ew_light <= 3'b000;  // Red
            end
        endcase
    end
end

endmodule