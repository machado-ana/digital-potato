/* Lab 07: act01 - mux21 */

module mux21_tb;
  reg  [2:0] in;
  wire out;

  // waveform file
  initial begin
    $dumpfile("sim/mux21_tb.vcd");
    $dumpvars(0, mux21_tb);
  end

  // module instance
  mux21 dut (
    in[2],
    in[1],
    in[0],
    out
  );

  // monitor
  initial begin
    $monitor(
      "   [%02t] | %b %b %b | %b",
      $time, in[2], in[1], in[0], out
    );
  end

  // input stimuli
  integer i;
  initial begin
    $display(" > Act. 01 (mux21): starting simulation...");
    $display("   time | s a b | y");
    for (i=0; i<8; i++) begin
      in = i[2:0];
      #10;
    end
    $finish;
  end

endmodule
