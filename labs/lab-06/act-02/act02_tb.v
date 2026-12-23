/* Lab 06: act02 - converter */

module act02_tb;
  reg  [3:0] in;
  wire [3:0] out;

  // module instance
  act02 dut (
    in[3],
    in[2],
    in[1],
    in[0],
    out[3],
    out[2],
    out[1],
    out[0]
  );

  // waveform file
  initial begin
    $dumpfile("sim/act02_tb.vcd");
    $dumpvars(0, act02_tb);
  end

  // monitor
  initial begin
    $monitor(
      "    [%02t] | %4b | %4b",
      $time, in, out
    );
  end

  // input stimuli
  initial begin
    $display(" > Act. 02: starting simulation...");
    $display("   time  | hgfe | dcba ");
    in = 4'b0000; #10;
    in = 4'b0001; #10;
    in = 4'b0011; #10;
    in = 4'b0100; #10;
    in = 4'b0101; #10;
    in = 4'b0111; #10;
    in = 4'b1001; #10;
    in = 4'b1011; #10;
    in = 4'b1100; #10;
    in = 4'b1101; #10;
    $display(" > Simulation finished!");
    $finish;
  end

endmodule
