`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Ramtin Soleymani
// 
// Create Date: 12/17/2025 09:16:36 PM
// Design Name: 
// Module Name: fsm_ctrl
// Project Name: FPGA Stopwatch (Basys 3)
// Target Devices: 
// Tool Versions: 
// Description: 
// Finite state machine that controls when the stopwatch runs.
// Toggles between PAUSE and RESUME on each button press and
// disables counting when the maximum time is reached.
//
// Dependencies: 
// 
// Revision:
// 1.0 - Initial FSM implementation
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module fsm_ctrl(
    input logic clk,
    input logic rst_n,
    input logic button_control,
    input logic max_reached,
    output logic enable
    );
    
   typedef enum logic[1:0]  {
        RESUME,
        PAUSE,
        MAX
   } status_t;
   
   status_t status;
   
   always_ff @(posedge clk or negedge rst_n) begin
         if (!rst_n) begin
            status <= PAUSE;
         end else begin
            if (max_reached)
                status <= MAX;
            else if (button_control) begin
                if (status == PAUSE)
                    status <= RESUME;
                else if (status == RESUME)
                    status <= PAUSE;
                //else do nothing
            end
            //else do nothing
        end
   end 
   
   always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            enable <= 0;
        end else begin
             if (status == MAX)
                 enable <= 0;
             else if (status == PAUSE)
                 enable <= 0;
             else if (status == RESUME)
                enable <= 1;
        end
   end
    
endmodule
