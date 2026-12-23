/* Lab02: act01 testbench */

`timescale 1ns/1ps
module act01_tb;
  reg  [2:0] in_tb;
  wire [1:0] out_tb;

  // waveform file
  initial begin
    $dumpfile("sim/act01_tb.vcd");
    $dumpvars(0, act01_tb);
  end

  // circuit instance
  act01 dut (
    .in  (in_tb),
    .out (out_tb)
  );

  // input stimuli
  integer i;
  initial begin
    $display(" > Act. 01: starting simulation...");
    for (i=0; i<8; i++) begin
      in_tb = i[2:0];
      #10;
      $display(
        "   [%0t] | Input: %3b | Output: %2b",
        $time, in_tb, out_tb
      );
    end
    $display(" > Simulation finished!");
    $finish;
  end

endmodule
