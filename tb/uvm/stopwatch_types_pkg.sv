`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/02/2026 01:22:48 AM
// Design Name: 
// Package Name: stopwatch_types_pkg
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

package stopwatch_types_pkg;
    import uvm_pkg::*;

	typedef enum  {
    RESET,
    RUN,
    IDLE
	}state_condition_e;

	class stopwatch_txn extends uvm_sequence_item;
		state_condition_e action;
		int unsigned duration;
		int unsigned seconds;
		int unsigned minutes;
		bit expect_max;
		bit max_reached;
	
		`uvm_object_utils(stopwatch_txn)

		function new(string name = "stopwatch_txn");
			super.new(name);
		endfunction

	endclass

endpackage
