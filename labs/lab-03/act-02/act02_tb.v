/* Act. 03: testbench module */

// `timescale 1ns/1ps
module act02_tb;
  // inputs
  reg  [3:0] in_tb;
  wire out_tb;
  wire pt1_tb, pt2_tb, pt3_tb;

  // waveform file
  initial begin
    $dumpfile("sim/act02_tb.vcd");
    $dumpvars(0, act02_tb);
  end

  // circuit instance
  act02 dut (
    out_tb,
    in_tb,
    pt1_tb,
    pt2_tb,
    pt3_tb
  );

  // input stimuli
  initial begin
    $display(" > Act. 02: starting simulation...");
    in_tb = 4'b0001; #10;
    // $display(
    //   " > [DEBUG] in_tb=%4b, in[3]=%b, in[2]=%b, in[1]=%b, in[0]=%b",
    //   in_tb, in_tb[3], in_tb[2], in_tb[1], in_tb[0]
    // );
    in_tb = 4'b1100; #10;
    in_tb = 4'b1010; #10;
    in_tb = 4'b1111; #10;
    $display(" > Simulation finished!");
    $finish;
  end

  // monitor
  initial
  begin
    $monitor(
      "   [%02t] Input: %4b | Output: %b\n",
      $time, in_tb, out_tb,
      "        [debug] pts={%b, %b, %b}",
      pt1_tb, pt2_tb, pt3_tb
    );
  end

endmodule
