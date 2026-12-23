/* Lab 02: act01 testbench */

`timescale 1ns/1ps
module act01_tb;
  // the input is declared as a register
  reg  [3:0] a_tb;
  wire [1:0] s_tb;

  // waveform file
  initial begin
      $dumpfile("sim/act01_tb.vcd");
      $dumpvars(0, act01_tb);
  end

  // circuit instance
  act01 dut (
    .a (a_tb),
    .s (s_tb)
  );

  // the monitor runs on every change
  initial begin
    $monitor(
      "[MONITOR]=%0t | Inputs: %b | Outputs: %b",
      $time, a_tb, s_tb
    );
  end

  // input stimuli
  integer i;
  initial begin
    for (i=0; i<16; i++) begin
      #10; a_tb = i[3:0];

      // display called inside the for loop
      $display(
        "[DISPLAY]=%0t | Inputs: %b | Outputs: %b",
        $time, a_tb, s_tb
      );
    end

    // end of the simulation
    $display("Simulation finished!");
    $finish;
  end

endmodule
