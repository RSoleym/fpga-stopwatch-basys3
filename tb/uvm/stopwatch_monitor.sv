`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/02/2026 01:22:48 AM
// Design Name: 
// Class Name: stopwatch_monitor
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

class stopwatch_monitor extends uvm_monitor;

    `uvm_component_utils(stopwatch_monitor)

    virtual stopwatch_if.MON vif; 
    uvm_analysis_port #(stopwatch_txn) ap;

    function new(string name = "stopwatch_monitor", uvm_component parent);
        super.new(name, parent);
        ap = new("ap", this);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db#(virtual stopwatch_if)::get(this, "", "vif", vif)) begin
            `uvm_fatal("NOVIF", "Monitor: virtual interface not set")
        end
    endfunction

    task run_phase(uvm_phase phase);
        stopwatch_txn tx;

        forever begin
            @(vif.mon_clk_blk);
            tx = stopwatch_txn::type_id::create("tx");
        
            if (!vif.mon_clk_blk.enable) begin
                if (!vif.mon_clk_blk.rst_n)
                    tx.action = RESET;
                else
                    tx.action = IDLE;
            end else
                tx.action = RUN;
        
            tx.seconds = vif.mon_clk_blk.seconds;
            tx.minutes = vif.mon_clk_blk.minutes;
            tx.max_reached = vif.mon_clk_blk.max_reached;
      
            ap.write(tx);
        end
    endtask
endclass