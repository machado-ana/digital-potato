/* Lab 03: ex01 testbench */

`timescale 1ns/1ps
module ex01_tb;
  // inputs and outputs
  reg  a, b, c, d;
  wire out;

  // simulation file
  initial begin
    $dumpfile("sim/ex01_tb.vcd");
    $dumpvars(0, ex01_tb);
  end

  // circuit instance
  ex01 dut (out, a, b, c, d);

  // input stimuli
  initial begin
    $display(" > Ex. 01: starting simulation...");
    {a, b, c, d} = 4'b1100; #10;
    {a, b, c, d} = 4'b0011; #10;
    {a, b, c, d} = 4'b0101; #10;
    {a, b, c, d} = 4'b0110; #10;
    {a, b, c, d} = 4'b1000; #10;
    {a, b, c, d} = 4'b1011; #10;
    $display(" > Simulation finished!");
    $finish;
  end

  // monitor
  initial begin
    $monitor(
      "   [%05tns] Input: %b%b%b%b | Output: %b",
      $time, a, b, c, d, out
    );
  end

endmodule
