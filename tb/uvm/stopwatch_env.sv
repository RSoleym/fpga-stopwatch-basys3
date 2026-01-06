`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/02/2026 01:22:48 AM
// Design Name: 
// Class Name: stopwatch_env_pkg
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

class stopwatch_env extends uvm_env;
	
	stopwatch_agent ag;
	stopwatch_scoreboard sb;
	
	`uvm_component_utils(stopwatch_env)
	
	function new(string name = "stopwatch_env", uvm_component parent);
		super.new(name, parent);
	endfunction
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		ag = stopwatch_agent::type_id::create("ag", this);
		sb = stopwatch_scoreboard::type_id::create("sb", this);
		
	endfunction
	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		ag.mon.ap.connect(sb.analysis_export);
	endfunction
endclass