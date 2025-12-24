`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Ramtin Soleymani
// 
// Create Date: 12/22/2025 12:03:23 AM
// Design Name: 
// Module Name: sev_seg_dec
// Project Name: FPGA Stopwatch (Basys 3)
// Target Devices: 
// Tool Versions: 
// Description: 
// Converts a single decimal digit (0–9) into its corresponding
// 7-segment display pattern.
//
// Dependencies: 
// 
// Revision:
// 1.0 - Initial 7-segment decode
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module sev_seg_dec(
    input logic [3:0] dec_value,
    output logic [6:0] seg_value
    );
    
    localparam logic [6:0] SEG_NUM [0:9] = '{
        7'b1000000, // 0
        7'b1111001, // 1
        7'b0100100, // 2
        7'b0110000, // 3
        7'b0011001, // 4
        7'b0010010, // 5
        7'b0000010, // 6
        7'b1111000, // 7
        7'b0000000, // 8
        7'b0010000  // 9
     };
     
     assign seg_value = SEG_NUM[dec_value];
    
endmodule
