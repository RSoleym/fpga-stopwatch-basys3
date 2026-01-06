`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/02/2026 01:22:48 AM
// Design Name: 
// Class Name: stopwatch_scoreboard
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
`include "uvm_macros.svh"
import uvm_pkg::*;
import stopwatch_types_pkg::*;

class stopwatch_scoreboard extends uvm_scoreboard;

    `uvm_component_utils(stopwatch_scoreboard)
    uvm_analysis_imp #(stopwatch_txn, stopwatch_scoreboard) analysis_export;

    bit saw_max;
    bit prev_max;
    int unsigned prev_sec;
    int unsigned prev_min;

    function new(string name = "stopwatch_scoreboard", uvm_component parent);
        super.new(name, parent);
        analysis_export = new("analysis_export", this);
        saw_max  = 0;
        prev_max = 0;
        prev_sec = 0;
        prev_min = 0;
    endfunction

    function void write(stopwatch_txn tx);

        //Reset Check
        if (tx.action == RESET) begin
            saw_max  = 0;
            prev_max = 0;
            prev_sec = tx.seconds;
            prev_min = tx.minutes;

            if (tx.seconds == 0 && tx.minutes == 0)
                `uvm_info("Scoreboard", "Reset is working properly", UVM_LOW)
            else
                `uvm_error("Scoreboard", "Reset failed");

            return;
        end

        //Max Check
        if (tx.max_reached && !saw_max) begin
            saw_max = 1;

            if (tx.minutes == 99 && tx.seconds == 59)
                `uvm_info("Scoreboard", "Max reached correctly at 99:59", UVM_LOW)
            else
                `uvm_error("Scoreboard", "Max reached at wrong time");
        end


        if (tx.seconds == prev_sec && tx.minutes == prev_min && tx.max_reached == prev_max )
            return;

        if (saw_max) begin
            prev_sec = tx.seconds;
            prev_min = tx.minutes;
            prev_max = tx.max_reached;
            return;
        end

        //Time Check
        if (tx.action != IDLE) begin
            if (prev_sec < 59) begin
                if (tx.seconds != prev_sec + 1)
                    `uvm_error("Scoreboard", "Seconds did not increment right");

                if (tx.minutes != prev_min)
                    `uvm_error("Scoreboard", "Minutes changed without seconds reaching 60");
            end else begin
                if (tx.seconds != 0)
                    `uvm_error("Scoreboard", "Seconds did not change to zero after 59");

                if (tx.minutes != prev_min + 1)
                    `uvm_error("Scoreboard", "Minutes did not increment when seconds reached 60");
            end
        end
        
        prev_sec = tx.seconds;
        prev_min = tx.minutes;
        prev_max = tx.max_reached;

    endfunction

endclass