`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/02/2026 01:22:48 AM
// Design Name: 
// Class Name: stopwatch_seq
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

class stopwatch_seq extends uvm_sequence #(stopwatch_txn);
    
    
  `uvm_object_utils(stopwatch_seq)
  
	function new(string name = "stopwatch_basic_seq");
		super.new(name);
	endfunction
		
	task body();
		stopwatch_txn tx;
			
		tx = stopwatch_txn::type_id::create("tx");
		tx.action = RESET;
		tx.duration = 2;
		tx.expect_max = 0;
		start_item(tx);
		finish_item(tx);
		
			
		tx = stopwatch_txn::type_id::create("tx");
		tx.action = RUN;
		tx.duration = 1000;
		tx.expect_max = 0;
		start_item(tx);
		finish_item(tx);
			
		tx = stopwatch_txn::type_id::create("tx");
		tx.action     = IDLE;
		tx.duration   = 50;
		tx.expect_max = 0;
		start_item(tx);
		finish_item(tx);
		
		tx = stopwatch_txn::type_id::create("tx");
		tx.action = RUN;
		tx.duration = 1000;
		tx.expect_max = 0;
		start_item(tx);
		finish_item(tx);
			
		tx = stopwatch_txn::type_id::create("tx");
		tx.action = RESET;
		tx.duration = 2;
		tx.expect_max = 0;
		start_item(tx);
		finish_item(tx);	
		
		tx = stopwatch_txn::type_id::create("tx");
		tx.action = RUN;
		tx.duration = 6000;
		tx.expect_max = 1;	
		start_item(tx);
		finish_item(tx);
		
		tx = stopwatch_txn::type_id::create("tx");
		tx.action = IDLE;
		tx.duration = 50;
		tx.expect_max = 1;	
		start_item(tx);
		finish_item(tx);
		
	endtask
		
endclass
	