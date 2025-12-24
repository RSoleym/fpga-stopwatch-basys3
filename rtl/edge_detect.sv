`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Ramtin Soleymani
// 
// Create Date: 12/19/2025 05:45:12 PM
// Design Name: 
// Module Name: edge_detect
// Project Name: FPGA Stopwatch (Basys 3)
// Target Devices: 
// Tool Versions: 
// Description: 
// Detects a rising edge on the noise removed button signal.
// Creates a single-cycle pulse when the button is pressed.
//
// Dependencies: 
// 
// Revision:
// 1.0 - Initial edge detection logic
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module edge_detect(
    input logic clk,
    input logic rst_n,
    input logic clean_button,
    output logic button_control
    );
    
    logic prev_button;
    
    always_ff @ (posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            button_control <= 0;
            prev_button <= 0;
        end else begin
            if (prev_button != clean_button) begin
                prev_button <= clean_button;
                if (clean_button == 1)
                    button_control <= 1;
                else
                    button_control <= 0;                    
            end else 
                button_control <= 0;           
        end
        
    end
    
endmodule
