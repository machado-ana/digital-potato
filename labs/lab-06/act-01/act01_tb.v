/* Lab 06: act01 - priority encoder */

module act01_tb;
  reg  [3:0] in_tb;
  wire [1:0] out_tb;

  // waveform file
  initial begin
    $dumpfile("sim/act01_tb.vcd");
    $dumpvars(0, act01_tb);
  end

  // module instance
  act01 dut (
    in_tb,
    out_tb
  );

  // monitor
  initial begin
    $monitor(
      "   [%03t] |  %04b  |  %02b",
      $time, in_tb, out_tb
    );
  end

  // input stimuli
  integer i;
  initial begin
    $display(" > Act. 01: starting simulation...");
    $display("   time  | inputs | outputs");
    for (i=0; i<16; i++) begin
      in_tb = i[3:0];
      #10;
    end
    $display(" > Simulation finished!");
  end

  initial #160 $finish;

endmodule
