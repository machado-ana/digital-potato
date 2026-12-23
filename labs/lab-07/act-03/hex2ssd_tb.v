/* Lab 07: act03 - hex2ssd */

module hex2ssd_tb;
  reg  [3:0] in_tb;
  wire [6:0] ssd_tb;

  // waveform file
  initial begin
    $dumpfile("sim/hex2ssd_tb.vcd");
    $dumpvars(0, hex2ssd_tb);
  end

  // module instance
  hex2ssd dut (
    .data (in_tb),
    .ssd  (ssd_tb)
  );

  // monitor
  initial begin
    $monitor(
      "    [%03t] | %4b | %2h ",
      $time, in_tb, ssd_tb
    );
  end

  // input stimuli
  integer i;
  initial begin
    $display(" > Act. 03 (hex2ssd): starting simulation...");
    $display("    time  | data | ssd");
    for (i=0; i<16; i++) begin
      in_tb = i[3:0]; #10;
    end
    $display(" > Simulation finished!");
    $finish;
  end

endmodule
