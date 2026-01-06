`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/02/2026 01:22:48 AM
// Design Name: 
// Class Name: stopwatch_seqr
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

class stopwatch_seqr extends uvm_sequencer #(stopwatch_txn);

  `uvm_component_utils(stopwatch_seqr)

  function new(string name = "stopwatch_seqr", uvm_component parent);
    super.new(name, parent);
  endfunction

endclass