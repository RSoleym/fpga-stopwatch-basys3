`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/02/2026 01:22:48 AM
// Design Name: 
// Class Name: stopwatch_driver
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

class stopwatch_driver extends uvm_driver #(stopwatch_txn);

    `uvm_component_utils(stopwatch_driver)

    virtual stopwatch_if vif;

    function new(string name = "stopwatch_driver", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db#(virtual stopwatch_if)::get(this, "", "vif", vif)) begin
            `uvm_fatal("NOVIF", "Driver: virtual interface not set")
        end
    endfunction

    task run_phase(uvm_phase phase);
        stopwatch_txn tx;

        vif.drv_clk_blk.rst_n  <= 1;
        vif.drv_clk_blk.enable <= 0;

        forever begin
            seq_item_port.get_next_item(tx);
            drive_tx(tx);
            seq_item_port.item_done();
        end
    endtask

    task drive_tx(stopwatch_txn tx);

        case (tx.action)

        RESET: begin
            vif.drv_clk_blk.rst_n <= 0;
            repeat (tx.duration) @(vif.drv_clk_blk);
            vif.drv_clk_blk.rst_n <= 1;
        end

        RUN: begin
            vif.drv_clk_blk.enable <= 1;
            repeat (tx.duration) @(vif.drv_clk_blk);
            vif.drv_clk_blk.enable <= 0;
        end

        IDLE: begin
            vif.drv_clk_blk.enable <= 0;
            repeat (tx.duration) @(vif.drv_clk_blk);
        end
    
        endcase
        
    endtask
    
endclass