/* Lab 07: act04 - top */

module top_tb;
  reg  [0:0] s_tb;
  reg  [3:0] a_tb;
  reg  [3:0] b_tb;
  wire [6:0] hex;      // ssd decoder output
  wire [3:0] led_tb;    // mux24 output

  // waveform file
  initial begin
    $dumpfile("sim/top_tb.vcd");
    $dumpvars(0, top_tb);
  end

  // module instance
  top dut (
    .s (s_tb),
    .a (a_tb),
    .b (b_tb),
    .led  (led_tb),
    .hex0 (hex)
  );

  // monitor
  initial begin
    $display(" > Lab 07 (top): starting simulation...");
    $display("   time | s | a_tb | b_tb | led_tb | ssd");
    $monitor(
      "    %03t | %b | %4b | %4b |  %4b  | %2h",
      $time, s_tb, a_tb, b_tb, led_tb, hex
    );
  end

  initial begin
    s_tb = 1'b0;
    a_tb = 4'b0100;
    b_tb = 4'b1001;
  end

  always #45 s_tb = ~s_tb;

  initial begin
    #30; a_tb = 4'b0011;
    #60; b_tb = 4'b0110;
  end

  initial #200 $finish;

endmodule
