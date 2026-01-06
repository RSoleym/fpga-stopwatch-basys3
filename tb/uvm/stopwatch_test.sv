`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/02/2026 01:22:48 AM
// Design Name: 
// Class Name: stopwatch_test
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

class stopwatch_test extends uvm_test;
	
	stopwatch_env env;
	stopwatch_seq seq;
	
	`uvm_component_utils(stopwatch_test)
	
	function new (string name = "stopwatch_test", uvm_component parent);
		super.new(name, parent);
	endfunction
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		env = stopwatch_env::type_id::create("env", this);
	endfunction
	
	task run_phase(uvm_phase phase);
		super.run_phase(phase);
		
		phase.raise_objection(this);
		
		seq = stopwatch_seq::type_id::create("seq");
		seq.start(env.ag.seqr);
		
		phase.drop_objection(this);
	endtask
	
endclass
