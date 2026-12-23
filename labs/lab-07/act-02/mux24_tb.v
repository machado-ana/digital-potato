/* Lab 07: act02 - mux24 */

module mux24_tb;
  reg  [3:0] a_tb;
  reg  [3:0] b_tb;
  reg  [0:0] s_tb;
  wire [3:0] out;

  // expected
  wire [3:0] expected;
  assign expected = s_tb ? b_tb : a_tb;

  // waveform file
  initial begin
    $dumpfile("sim/mux24_tb.vcd");
    $dumpvars(0, mux24_tb);
  end

  // module instance
  mux24 dut (
    .s (s_tb),
    .a (a_tb),
    .b (b_tb),
    .y (out)
  );

  integer i, errors;

  // display
  initial begin
    $display(" > Act. 02 (mux24): starting simulation...");
    $display("    time  | s | a_tb | b_tb | out");
  end

  // input stimuli
  initial begin
    errors = 0;
    for (i=0; i<512; i++) begin
      {s_tb, a_tb, b_tb} = i[8:0]; #10;

      // display some examples
      if (i%64 == 0) begin
        $display(
          "   [%04t] | %b | %4b | %4b | %b",
          $time, s_tb, a_tb, b_tb, out
        );
      end

      // catch errors
      if (out !== expected) begin
        errors++;
        $display(
          "[%04t] ERROR: a=%04b, b=%04b, s=%b, y=%b; expected=%b",
          $time, a_tb, b_tb, s_tb, out, expected
        );
      end
    end

    $display(" > Simulation finished! (errors=%0d)", errors);
    $finish;
  end

endmodule
