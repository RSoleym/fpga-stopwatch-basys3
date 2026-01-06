`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/02/2026 01:22:48 AM
// Design Name: 
// Class Name: stopwatch_agent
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

class stopwatch_agent extends uvm_agent;

	`uvm_component_utils(stopwatch_agent)	
	stopwatch_driver drv;
	stopwatch_monitor mon;
	stopwatch_seqr seqr;
	
	function new(string name = "stopwatch_agent", uvm_component parent);
		super.new(name, parent);
	endfunction
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		drv = stopwatch_driver::type_id::create("drv", this);
		mon = stopwatch_monitor::type_id::create("mon", this);
		seqr = stopwatch_seqr::type_id::create("seqr", this);
		
	endfunction
	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		drv.seq_item_port.connect(seqr.seq_item_export);
	endfunction
	
endclass
