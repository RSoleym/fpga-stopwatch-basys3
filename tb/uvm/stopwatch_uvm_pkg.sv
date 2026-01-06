//This is for compiling order only

package stopwatch_uvm_pkg;
	import uvm_pkg::*;
	`include "uvm_macros.svh"

	`include "stopwatch_types_pkg.sv"
	`include "stopwatch_agent.sv"
	`include "stopwatch_driver.sv"
	`include "stopwatch_monitor.sv"
	`include "stopwatch_scoreboard.sv"
	`include "stopwatch_env.sv"
	`include "stopwatch_seq.sv"
	`include "stopwatch_seqr.sv"
	`include "stopwatch_test.sv"
endpackage