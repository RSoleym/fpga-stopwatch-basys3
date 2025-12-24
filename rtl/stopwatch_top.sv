`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Ramtin Soleymani
// 
// Create Date: 12/17/2025 09:16:36 PM
// Design Name: 
// Module Name: stopwatch_top
// Project Name: FPGA Stopwatch (Basys 3)
// Target Devices: 
// Tool Versions: 
// Description: 
// Core stopwatch control module.
// nose-filters and edge-detects the start/stop button,
// controls stopwatch enable using an FSM, and coordinates
// time counting for seconds and minutes.
// Sends out a max_reached condition when the max time is reached.
//
// Dependencies: 
// 
// Revision:
// 1.0 - Initial control and datapath integration
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module stopwatch_top
    # (parameter TICKS_PER_MILLI = 100_000)
    (
    input logic clk,
    input logic rst_n,
    input logic noisy_button,
    output logic enable,
    output logic [5:0] seconds,
    output logic [6:0] minutes
    );
    
    logic clean_button;
    logic button_control;
    logic max_reached;
        
    localparam int unsigned  TICKS_PER_SEC = TICKS_PER_MILLI * 1000;
    localparam int unsigned PRESS_DURATION = TICKS_PER_MILLI * 10;
    
    noise_rmv
    #(.PRESS_DURATION(PRESS_DURATION))
    NOISE_FILTER(
    .clk(clk),
    .rst_n(rst_n),
    .noisy_button(noisy_button),
    .clean_button(clean_button)
    );
    
    edge_detect
    EDGE_DETECTION(
    .clk(clk),
    .rst_n(rst_n),
    .clean_button(clean_button),
    .button_control(button_control)
    );
    
    fsm_ctrl
    FSM_CONTROL(
    .clk(clk),
    .rst_n(rst_n),
    .button_control(button_control),
    .max_reached(max_reached),
    .enable(enable)
    );
    
    time_count 
    #(.TICKS_PER_SEC(TICKS_PER_SEC))
    TIME_COUNTER (
    .clk(clk),
    .rst_n(rst_n),
    .enable(enable),
    .seconds(seconds),
    .minutes(minutes),
    .max_reached(max_reached)
    );
    
endmodule
