 `timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/20/2025 01:34:24 AM
// Design Name: 
// Module Name: stopwatch_tb
// Project Name: FPGA Stowatch (Basys3)
// Target Devices: 
// Tool Versions: 
// Description: 
// Testbench for the FPGA stopwatch design.
// Verifies reset behavior, state transitions (IDLE / RESUME),
// and correct time incrementing.
// 
// Dependencies: 
// 
// Revision:
// 1.0 - Initial testbench
// Additional Comments: 
// The Ticks_Per_Micro is set to 1 to reach the max faster
// and see the results of enable
//////////////////////////////////////////////////////////////////////////////////


module stopwatch_tb();
    
    parameter TICKS_PER_MICRO = 1;
    logic clk;
    logic rst_n;
    logic noisy_button;
    logic enable;
    logic [5:0] seconds;
    logic [6:0] minutes;
    
    
    localparam CLK_PERIOD = 10;     //100 MHz
   
    initial clk = 0;
    
    always #(CLK_PERIOD/2) clk = ~clk;
    
    stopwatch_top
    #(.TICKS_PER_MILLI(TICKS_PER_MICRO))
    STOPWATCH_CORE
    (.clk(clk),
    .rst_n(rst_n),
    .noisy_button(noisy_button),
    .enable(enable),
    .seconds(seconds),
    .minutes(minutes)
    );
    
    initial begin
        rst_n = 0;
        noisy_button = 0;
        
        repeat (5) @(posedge clk);
        
        rst_n = 1;
    end
    
    initial begin
        $monitor ($time, " Seconds: %d, Minutes: %d", seconds, minutes);
    end
    
    initial begin
        @(posedge rst_n);
        
        noisy_button = 1;
        repeat (5000) @(posedge clk);
        noisy_button = 0;
        
        repeat (500_000) @(posedge clk);
        noisy_button = 1;
        repeat (10_000) @(posedge clk);
        noisy_button = 0;
        
        
        repeat (5000) @(posedge clk);
        noisy_button = 1;
        repeat (5000) @(posedge clk);
        noisy_button = 0;
        
        
    end
    
endmodule
