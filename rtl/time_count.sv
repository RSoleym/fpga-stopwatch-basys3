`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Ramtin Soleymani
// 
// Create Date: 12/17/2025 09:16:36 PM
// Design Name: 
// Module Name: time_count
// Project Name: FPGA Stopwatch (Basys 3)
// Target Devices: 
// Tool Versions: 
// Description: 
// Counts seconds and minutes when enabled.
// Increments time once per second and asserts a flag
// when the maximum time (99:59) is reached.
//
// Dependencies: 
// 
// Revision:
// 1.0 - Initial time counting logic
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module time_count
    #(parameter TICKS_PER_SEC = 10**8)
    (
    input logic clk,
    input logic rst_n,
    input logic enable,
    output logic [5:0] seconds,
    output logic [6:0] minutes,
    output logic max_reached
    );
   
    logic [$clog2(TICKS_PER_SEC > 1 ? TICKS_PER_SEC : 2) - 1:0] clk_counter;
    
always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        max_reached <= 0;
    else
        max_reached <= (minutes == 99 && seconds == 59);
end

    always_ff @ (posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            seconds <= 0;
            minutes <= 0;
            clk_counter <= 0;
        end else begin
            if (enable) begin          
                if (clk_counter < TICKS_PER_SEC - 1)
                    clk_counter <= clk_counter + 1;
                else begin
                    clk_counter <= 0;
                    if (minutes == 99 && seconds == 59) begin
                        seconds <= 59;
                        minutes <= 99;
                    end else if (seconds < 59)
                        seconds <= seconds + 1;
                    else begin
                        minutes <= minutes + 1;
                        seconds <= 0;
                    end 
                end
            end//else IDLE state
     
        end
    end
endmodule
