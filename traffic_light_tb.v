// Testbench for Traffic Light Controller
module traffic_light_tb();

reg clk;
reg reset;
reg pedestrian;
wire [2:0] ns_light;
wire [2:0] ew_light;

// Instantiate the traffic light controller
traffic_light_fsm uut (
    .clk(clk),
    .reset(reset),
    .pedestrian(pedestrian),
    .ns_light(ns_light),
    .ew_light(ew_light)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10ns period, 100MHz clock
end

// Test sequence
initial begin
    // Initialize
    reset = 1;
    pedestrian = 0;
    #25;
    
    // Release reset and start normal operation
    reset = 0;
    #100;  // Stay in NS_GREEN for a while
    
    // Wait for automatic transition to NS_YELLOW
    #10000000;  // Wait for NS_GREEN_TIME to pass (about 0.1s in simulation)
    
    // Wait for transition to EW_GREEN
    #2000000;  // Wait for NS_YELLOW_TIME to pass
    
    // Wait for transition to EW_YELLOW
    #10000000;  // Wait for EW_GREEN_TIME to pass
    
    // Wait for transition back to NS_GREEN
    #2000000;  // Wait for EW_YELLOW_TIME to pass
    
    // Test pedestrian button press during NS_GREEN
    #1000000;
    pedestrian = 1;  // Press pedestrian button
    #10000;  // Hold for a bit
    pedestrian = 0;  // Release button
    
    // Wait for transition due to pedestrian request
    #2000000;  // Should transition to yellow
    
    #10000000;  // Then to EW
    
    #2000000;   // Then to yellow
    
    #10000000;  // Then back to NS
    
    // End simulation
    #100000;
    $finish;
end

// Monitor outputs
initial begin
    $monitor("Time: %0t | NS Light: %0d | EW Light: %0d | Ped: %0b", 
             $time, ns_light, ew_light, pedestrian);
    $dumpfile("traffic_light.vcd");
    $dumpvars(0, traffic_light_tb);
end

endmodule