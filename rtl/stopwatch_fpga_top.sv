`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Ramtin Soleymani
// 
// Create Date: 12/20/2025 04:00:40 PM
// Design Name: 
// Module Name: stopwatch_fpga_top
// Project Name: FPGA Stowatch (Basys3)
// Target Devices: 
// Tool Versions: 
// Description:
// Top-level FPGA module integrating the stopwatch control logic,
// time counters, and 7-segment display interface.
// Generates an active-low reset from the center button, drives
// a heartbeat LED toggling every 0.5 seconds, and exposes an
// IDLE state indicator LED based on the stopwatch enable state.
//
// Dependencies: 
// 
// Revision:
// 1.0 - Initial top-level integration
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module stopwatch_fpga_top(
    input logic clk,
    input logic center_button,
    input logic up_button,
    output logic [3:0] an,
    output logic [6:0] seg,
    output logic dp,
    output logic syst_LED,
    output logic idle_LED
    );
    
    parameter TICKS_PER_MILLI = 100_000;// 1 ms @ 100 MHz
    localparam int unsigned TICKS_PER_HALF_SEC = TICKS_PER_MILLI * 500;
    
    logic enabled_state;
    logic [$clog2(TICKS_PER_HALF_SEC) - 1:0] half_sec_counter;
    
    logic [5:0] seconds;
    logic [6:0] minutes;
    
    assign rst_n = ~center_button;
    assign idle_LED = ~enabled_state;
    assign dp = 1;
    
    stopwatch_top
    #(.TICKS_PER_MILLI(TICKS_PER_MILLI))
    STOPWATCH_TOP(
        .clk(clk),
        .rst_n(rst_n),
        .noisy_button(up_button),
        .enable(enabled_state),
        .seconds(seconds),
        .minutes(minutes)
    );
    
    sev_seg_ctrl SEVEN_SEGMENT (
        .clk(clk),
        .rst_n(rst_n),
        .seconds(seconds),
        .minutes(minutes),
        .seg_active(an),
        .seg_lit(seg)
        );
    
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            syst_LED <= 0;
            half_sec_counter <= 0;
        end else begin
            if (half_sec_counter < (TICKS_PER_HALF_SEC - 1))
                half_sec_counter <= half_sec_counter + 1;
            else begin
                half_sec_counter <= 0;
                syst_LED <= ~syst_LED;
            end
        end
    end

endmodule
