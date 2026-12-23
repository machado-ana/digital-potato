/* Lab 01: act01 */

`timescale 1ns / 100ps
module act01_tb;
  reg a, b, cin;
  wire s, co;

  // waveform file
  initial begin
    $dumpfile("sim/act01_tb.vcd");
    $dumpvars(0, act01_tb);
  end

  // circuit instance
  act01 dut (
    .a(a),
    .b(b),
    .cin(cin),
    .s(s),
    .co(co)
  );

  // input stimuli
  initial begin
    a = 0;
    b = 0;
    cin = 0;
  end

  // always block
  always begin
    #10 b = ~b;
  end

  // sequential changes
  initial begin
    #20 a = 1;
    #20 a = 0;
    #20 a = 1;
    #20 a = 0;
  end

  always begin
    #40 cin = 1;
    #40 cin = 0;
  end

  // end of the simulation
  initial #70 $finish;
endmodule
