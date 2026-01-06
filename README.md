Project: FPGA-Stopwatch

Author: Ramtin Soleymani


Project Description:
This project applies a digital stopwatch coded in System Verilog, on the Vivado software, onto the BASYS 3 FPGA Board. The stopwatch increments time in seconds and minutes and shows them on to the 7-segment displays.

The stopwatch counts seconds from 00 to 59. Once the seconds reach 59, the seconds counter resets to 0, and the minutes counter increments. When the stopwatch reaches the maximum time of 99 minutes and 59 seconds, it enters something called an IDLE state, where the displayed time is frozen at 9959 and can only be changed by clicking either the FPGA Boards reset button, or the built-in stopwatch reset button.

This project also implements a block-level UVM verification environment for time_count.sv.

The UVM environment verifies, if the rtl level design has correct counter behaviour, including:
- Proper seconds and minutes incrementation under RUN and IDLE conditions
- Correct handling of reset
- Detection of the maximum allowed time (99:59) using a max_reached flag

The scoreboard reports information based on the results of the DUT using the monitor. If the DUT (time_counter) did not give the desired results, we will see an error, however if it did execute correctly we'll see a notification stating the process was correct for that certain behaviour. 

LED Indicators:

There are two on-board LEDs, that are used to show us the systems status:

LED15 (Heartbeat LED):
This LED toggles every 0.5 seconds while the stopwatch is running, acting like a visual heartbeat for our system. This shows us if the design is active and the clock logic is working correctly or there is a flaw somewhere. When the reset button is held, the LED remains off, representing the system is inactive.

LED14 (State LED):
Shows the current state of the stopwatch:

ON -> IDLE state (time frozen)

OFF -> RESUME state (time incrementing)


Control Buttons:

There are two buttons on the BASYS 3 board that control the stopwatch:

Reset Button (BTCN - U18):
Resets the stopwatch, sets the state to IDLE, and clears the 7-segment display to 0000.

Start/Stop Button (BTNU - T18):
Toggles the stopwatch states from the following states:

IDLE -> RESUME

RESUME -> IDLE

This specific button has been designed in a way that holding the button down will not cause repeated switches between states, if the user wishes to change the states they must release the button and press it down again.


