/* Lab 00: testbench */

module inverter_tb;
  reg a_test;
  wire y_test;

  // module instance
  inverter dut (
    .a(a_test),
    .y(y_test)
  );

  initial begin
    // waveform file
    $dumpfile("sim/simulation.vcd");
    $dumpvars(0, inverter_tb);

    // input stimuli
    a_test = 0; #10;
    a_test = 1; #10;
    a_test = 0; #10;

    $display("Simulation finished!");
    $finish;
  end

endmodule
