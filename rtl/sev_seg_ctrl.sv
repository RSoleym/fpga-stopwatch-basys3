`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Ramtin Soleymani
// 
// Create Date: 12/20/2025 04:00:40 PM
// Design Name: 
// Module Name: sev_seg_ctrl
// Project Name: FPGA Stopwatch (Basys 3)
// Target Devices: 
// Tool Versions: 
// Description: 
// Seven-segment display controller for the stopwatch.
// Converts minutes and seconds into individual decimal digits
// and time-multiplexes the four 7-segment displays at a 1 ms rate.
// Cycles through digit positions and drives the segment decoder
// and active-anode control signals.
//
// Dependencies: 
// 
// Revision:
// 1.0 - Initial seven-segment display controller
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module sev_seg_ctrl
    # (parameter TICKS_PER_MILLI = 100_000)
    (
    input logic clk,
    input logic rst_n,
    input logic [5:0] seconds,
    input logic [6:0] minutes,
    output logic [3:0] seg_active,
    output logic [6:0] seg_lit
    );
    
    localparam logic [3:0] an_values [0:3] = '{
    4'b1110, //Most Right
    4'b1101, //Middle Right
    4'b1011, //Middle Left
    4'b0111  //Most Left
    };
    
    logic [3:0] seconds_left;
    logic [3:0] seconds_right;
    logic [3:0] minutes_left;
    logic [3:0] minutes_right;
    logic [3:0] current_num;
    
    assign seconds_right = seconds % 10;
    assign seconds_left = (seconds - seconds_right) / 10;
    assign minutes_right = minutes % 10;
    assign minutes_left = (minutes - minutes_right) / 10;

    logic [$clog2(TICKS_PER_MILLI) - 1:0] milli_counter;
    
    typedef enum logic [1:0] {
    SEC_R,
    SEC_L,
    MIN_R,
    MIN_L
    } position; 
    
    position seg_position;
    
    sev_seg_dec SEGMENT_DECODER (
    .dec_value(current_num),
    .seg_value(seg_lit)
    );
    
    always_comb begin
        seg_active = an_values[0];
        current_num = seconds_right;
        
        case (seg_position)
           SEC_R: begin current_num = seconds_right; seg_active = an_values[0]; end
           SEC_L: begin current_num = seconds_left; seg_active = an_values[1]; end 
           MIN_R: begin current_num = minutes_right; seg_active = an_values[2]; end
           MIN_L: begin current_num = minutes_left; seg_active = an_values[3]; end
           default: begin current_num = seconds_right; seg_active = an_values[0]; end
        endcase   
    end
    
    
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            seg_position <= SEC_R;
            milli_counter <= 0;
        end else begin
            if (milli_counter < TICKS_PER_MILLI - 1)
                milli_counter <= milli_counter + 1;
            else begin
                milli_counter <= 0;
                case (seg_position)
                    SEC_R: seg_position <= SEC_L; 
                    SEC_L: seg_position <= MIN_R; 
                    MIN_R: seg_position <= MIN_L;
                    MIN_L: seg_position <= SEC_R; 
                    default: seg_position <= SEC_R;
                endcase
            end
        end     
    end
endmodule
