`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/02/2026 01:22:48 AM
// Design Name: 
// Module Name: tb_top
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

module tb_top;
	logic clk;
	
	initial clk = 0;
	always #5 clk = ~clk;
	
	
	stopwatch_if INTF(clk);
	
	time_count 
	#(.TICKS_PER_SEC(1))
	DUT(
	.clk(clk),
	.rst_n(INTF.rst_n),
	.enable(INTF.enable),
	.seconds(INTF.seconds),
	.minutes(INTF.minutes),
	.max_reached(INTF.max_reached)
	);
	
	
	initial begin

        uvm_config_db#(virtual stopwatch_if)::set(
        null,
        "*",
        "vif",
        INTF
        );

        run_test("stopwatch_test");
    end
endmodule
