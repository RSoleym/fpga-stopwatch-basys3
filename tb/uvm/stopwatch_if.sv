`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/02/2026 01:22:48 AM
// Design Name: 
// Interface Name: stopwatch_if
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


interface stopwatch_if(input logic clk);
	
	logic rst_n;
	logic enable;

	logic [5:0] seconds;
	logic [6:0] minutes;
	logic max_reached;
    
	clocking drv_clk_blk @ (posedge clk);
		output rst_n;
		output enable;
		input seconds;
		input minutes;
		input max_reached;
	endclocking 

	clocking mon_clk_blk @ (posedge clk);
		input rst_n;
		input enable;
		input seconds;
		input minutes;
		input max_reached;
	endclocking 

	modport DRV (clocking drv_clk_blk);
	modport MON (clocking mon_clk_blk);

endinterface 
